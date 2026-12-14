package com.doubao.usbprobe;

/**
 * G.722.1 (Siren) 16 kbit/s 16 kHz decoder, Java port of FFmpeg siren.c
 * (as adapted in the 10RemoteHub remotehub-codec-g7221 crate).
 * Accepts a 40-byte payload, outputs 640 bytes = 320 signed 16-bit LE samples.
 */
public class G7221Decoder {
    private static final int N = 320;
    private static final double[] TRANSFORM = new double[N * N];
    private static final double[] WINDOW = new double[N];

    static {
        double scale = Math.sqrt(512.0 * 2.0 / 320.0);
        for (int i = 0; i < N; i++) {
            double ki = i + 0.5;
            WINDOW[i] = Math.sin(ki * Math.PI / 640.0);
            int row = i * N;
            for (int j = 0; j < N; j++) {
                double kj = j + 0.5;
                TRANSFORM[row + j] = Math.cos(Math.PI / 320.0 * ki * kj) * scale;
            }
        }
    }

    private static final int[] EXPECTED_BITS = {52, 47, 43, 37, 29, 22, 16, 0};
    private static final int[] INDEX_TABLE = {4, 4, 3, 3, 2, 2, 1, 0};
    private static final int[] VECTOR_DIM = {2, 2, 2, 4, 4, 5, 5, 1};
    private static final int[] NUM_VECTORS = {10, 10, 10, 5, 5, 4, 4, 20};
    private static final int[] MAX_BINS = {13, 9, 6, 4, 3, 2, 1};
    private static final double[] NOISE_SCALES = {0.17678, 0.25, 0.70711};

    private final int[] seeds = {1, 1, 1, 1};
    private final double[] previous = new double[160];
    private final double[] backup = new double[N];

    public long frames;
    public long concealed;

    public void reset() {
        seeds[0] = seeds[1] = seeds[2] = seeds[3] = 1;
        for (int i = 0; i < 160; i++) previous[i] = 0.0;
        for (int i = 0; i < N; i++) backup[i] = 0.0;
        frames = 0;
        concealed = 0;
    }

    private int randomWord() {
        int value = (seeds[0] + seeds[3]) & 0xFFFF;
        if ((value & 0x8000) != 0) value = (value + 1) & 0xFFFF;
        seeds[3] = seeds[2];
        seeds[2] = seeds[1];
        seeds[1] = seeds[0];
        seeds[0] = value;
        return value;
    }

    /** Bit reader over the byte payload, MSB first. */
    static final class Bits {
        final byte[] data;
        int pos;
        final int total;

        Bits(byte[] d) {
            data = d;
            pos = 0;
            total = d.length * 8;
        }

        int left() {
            return total - pos;
        }

        /** Returns -1 when fewer than width bits remain. */
        int read(int width) {
            if (left() < width) return -1;
            int out = 0;
            for (int i = 0; i < width; i++) {
                int b = data[pos >> 3];
                int bit = (b >> (7 - (pos & 7))) & 1;
                out = (out << 1) | bit;
                pos++;
            }
            return out;
        }

        boolean allRemainingOnes() {
            while (pos < total) {
                int b = data[pos >> 3];
                int bit = (b >> (7 - (pos & 7))) & 1;
                pos++;
                if (bit == 0) return false;
            }
            return true;
        }
    }

    /** Returns {high[14], balance[15]}; high == null on error. */
    private static int[][] categorize(int[] powers, int available) {
        int offset = -32;
        int delta = 32;
        while (delta != 0) {
            int estimate = 0;
            for (int r = 0; r < 14; r++) {
                int idx = (delta + offset - powers[r]) >> 1;
                if (idx < 0) idx = 0;
                if (idx > 7) idx = 7;
                estimate += EXPECTED_BITS[idx];
            }
            if (estimate >= available - 32) offset += delta;
            delta /= 2;
        }

        int[] high = new int[14];
        for (int i = 0; i < 14; i++) {
            int v = (offset - powers[i]) >> 1;
            if (v < 0) v = 0;
            if (v > 7) v = 7;
            high[i] = v;
        }
        int[] low = high.clone();
        int minimum = 0;
        for (int i = 0; i < 14; i++) minimum += EXPECTED_BITS[high[i]];
        int maximum = minimum;
        int[] before = new int[15];
        int beforeN = 0;
        int[] after = new int[15];
        int afterN = 0;

        for (int iter = 0; iter < 15; iter++) {
            if (minimum + maximum > available * 2) {
                int bestR = -1;
                int bestScore = Integer.MIN_VALUE;
                for (int r = 13; r >= 0; r--) {
                    if (low[r] < 7) {
                        int score = offset - powers[r] - 2 * low[r];
                        if (bestR < 0 || score > bestScore) {
                            bestR = r;
                            bestScore = score;
                        }
                    }
                }
                if (bestR < 0) return null;
                after[afterN++] = bestR;
                minimum += EXPECTED_BITS[low[bestR] + 1] - EXPECTED_BITS[low[bestR]];
                low[bestR]++;
            } else {
                int bestR = -1;
                int bestScore = Integer.MAX_VALUE;
                for (int r = 0; r < 14; r++) {
                    if (high[r] > 0) {
                        int score = offset - powers[r] - 2 * high[r];
                        if (bestR < 0 || score < bestScore) {
                            bestR = r;
                            bestScore = score;
                        }
                    }
                }
                if (bestR < 0) return null;
                before[beforeN++] = bestR;
                maximum += EXPECTED_BITS[high[bestR] - 1] - EXPECTED_BITS[high[bestR]];
                high[bestR]--;
            }
        }

        int[] balance = new int[15];
        int idx = 0;
        for (int i = beforeN - 1; i >= 0; i--) balance[idx++] = before[i];
        for (int i = 0; i < afterN; i++) balance[idx++] = after[i];
        return new int[][]{high, balance};
    }

    /** Decode the 40 payload bytes into 320 coefficient values; null on frame error. */
    private double[] coefficients(byte[] data) {
        Bits bits = new Bits(data);
        int[] powers = new int[14];

        int v = bits.read(5);
        if (v < 0) return null;
        powers[0] = v - 7;

        for (int region = 1; region < 14; region++) {
            int[][] tree = G7221Tables.DIFF[region - 1];
            int index = 0;
            while (true) {
                if (bits.left() < 4 + 14 - region) return null;
                if (index < 0 || index >= tree.length) return null;
                int bit = bits.read(1);
                if (bit < 0) return null;
                index = tree[index][bit];
                if (index <= 0) break;
            }
            powers[region] = powers[region - 1] - index - 12;
        }

        int control = bits.read(4);
        if (control < 0) return null;

        int[][] cat = categorize(powers, bits.left());
        if (cat == null) return null;
        int[] categories = cat[0];
        int[] balance = cat[1];
        int balN = Math.min(control, 15);
        for (int i = 0; i < balN; i++) categories[balance[i]] += 1;

        double[] coefs = new double[N];
        boolean exhausted = false;

        for (int region = 0; region < 14; region++) {
            int category = categories[region];
            int base = region * 20;
            double clamped = powers[region];
            if (clamped < -24) clamped = -24;
            if (clamped > 39) clamped = 39;
            double stddev = Math.pow(2.0, clamped / 2.0);

            if (category < 7 && !exhausted) {
                int[] tree = G7221Tables.T(category);
                int dim = VECTOR_DIM[category];
                int shift = INDEX_TABLE[category];
                int mask = (1 << shift) - 1;
                int nvec = NUM_VECTORS[category];

                outer:
                for (int vector = 0; vector < nvec; vector++) {
                    int index = 0;
                    while ((index & 1) == 0) {
                        int bit = bits.read(1);
                        if (bit < 0) {
                            exhausted = true;
                            break outer;
                        }
                        int node = index + bit;
                        if (node >= tree.length) return null;
                        index = tree[node];
                    }
                    index >>= 1;
                    int[] bins = new int[5];
                    int nonzero = 0;
                    for (int j = 0; j < dim; j++) {
                        int b = (index >> (shift * j)) & mask;
                        bins[j] = b;
                        if (b != 0) nonzero++;
                    }
                    if (nonzero > bits.left()) {
                        exhausted = true;
                        break outer;
                    }
                    for (int j = 0; j < dim; j++) {
                        int binIndex = bins[j];
                        if (binIndex > MAX_BINS[category]) return null;
                        double value = G7221Tables.MLT_QUANT[category][binIndex] * stddev;
                        if (value != 0.0) {
                            int sign = bits.read(1);
                            if (sign < 0) {
                                exhausted = true;
                                break outer;
                            }
                            if (sign == 0) value = -value;
                        }
                        coefs[base + vector * dim + j] = value;
                    }
                }
            }

            if (exhausted) category = 7;
            if (category >= 5) {
                double noise = stddev * NOISE_SCALES[category - 5];
                for (int group = 0; group < 2; group++) {
                    int word = randomWord();
                    for (int j = 0; j < 10; j++) {
                        int position = base + group * 10 + j;
                        if (category == 7 || coefs[position] == 0.0) {
                            coefs[position] = ((word & 1) != 0) ? noise : -noise;
                            word >>= 1;
                        }
                    }
                }
            }
        }

        boolean error = exhausted && control != 15;
        if (!exhausted && bits.left() > 0) {
            error |= !bits.allRemainingOnes();
        }
        for (int i = 0; i < 14; i++) {
            if (powers[i] < -15 || powers[i] > 24) error = true;
        }

        if (error) {
            double[] out = backup.clone();
            for (int i = 0; i < N; i++) backup[i] = 0.0;
            concealed++;
            return out;
        }
        System.arraycopy(coefs, 0, backup, 0, N);
        return coefs;
    }

    /** Decode one 40-byte payload into 320 PCM samples. Returns null on frame error. */
    public short[] decodeSamples(byte[] payload) {
        if (payload == null || payload.length != 40) return null;

        int[] words = new int[20];
        for (int i = 0; i < 20; i++) {
            words[i] = (payload[2 * i] & 0xFF) | ((payload[2 * i + 1] & 0xFF) << 8);
        }
        int[] sw = {4, 16, 9, 8, 3, 11, 2, 6, 18, 7, 13, 17};
        for (int t = 0; t < 12; t += 3) {
            int a = sw[t], b = sw[t + 1], c = sw[t + 2];
            int wa = words[a], wb = words[b], wc = words[c];
            words[a] = wc;
            words[b] = wa;
            words[c] = wb;
        }
        byte[] data = new byte[40];
        for (int i = 0; i < 20; i++) {
            int w = words[i] ^ 0x0416;
            data[2 * i] = (byte) (w >> 8);
            data[2 * i + 1] = (byte) w;
        }

        double[] coefs = coefficients(data);
        if (coefs == null) return null;

        double[] current = new double[N];
        for (int i = 0; i < N; i++) {
            int row = i * N;
            double acc = 0.0;
            for (int j = 0; j < N; j++) {
                acc += TRANSFORM[row + j] * coefs[j];
            }
            current[i] = acc;
        }

        short[] samples = new short[N];
        for (int i = 0; i < 160; i++) {
            double v0 = WINDOW[i] * current[159 - i] + WINDOW[319 - i] * previous[i];
            samples[i] = (short) (clamp16(Math.rint(v0)) & ~3);

            double v1 = WINDOW[160 + i] * current[i] - WINDOW[159 - i] * previous[159 - i];
            samples[160 + i] = (short) (clamp16(Math.rint(v1)) & ~3);
        }
        System.arraycopy(current, 160, previous, 0, 160);
        frames++;
        return samples;
    }

    static int clamp16(double v) {
        if (v > 32767.0) return 32767;
        if (v < -32768.0) return -32768;
        return (int) v;
    }

    /** Decode one 40-byte payload into 640 little-endian PCM bytes; null on error. */
    public byte[] decode(byte[] payload) {
        short[] s = decodeSamples(payload);
        if (s == null) return null;
        byte[] out = new byte[640];
        for (int i = 0; i < 320; i++) {
            out[2 * i] = (byte) (s[i] & 0xFF);
            out[2 * i + 1] = (byte) ((s[i] >> 8) & 0xFF);
        }
        return out;
    }
}
