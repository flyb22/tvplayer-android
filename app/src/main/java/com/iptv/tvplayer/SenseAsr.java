package com.iptv.tvplayer;

import android.content.Context;
import android.media.AudioFormat;
import android.media.AudioRecord;
import android.media.MediaCodec;
import android.media.MediaExtractor;
import android.media.MediaFormat;
import android.media.MediaRecorder;
import android.util.Log;

import com.k2fsa.sherpa.onnx.OfflineModelConfig;
import com.k2fsa.sherpa.onnx.OfflineParaformerModelConfig;
import com.k2fsa.sherpa.onnx.OfflineRecognizer;
import com.k2fsa.sherpa.onnx.OfflineRecognizerConfig;
import com.k2fsa.sherpa.onnx.OfflineSenseVoiceModelConfig;
import com.k2fsa.sherpa.onnx.OfflineStream;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayList;
import java.util.List;

/**
 * 本地整句语音识别（SenseVoice）。
 *
 * 和之前的关键词检测（KWS）不同：KWS 只在听到"磁贴关键词"时才有反应，
 * 短词、小音量下几乎不命中；这里是先把整句录下来，再用离线声学模型转成文字，
 * 对"天津体育""湖南卫视"这种三五字短词反而更稳，也不需要联网。
 *
 * 模型放：外部私有目录 /Android/data/com.iptv.tvplayer/files/asr/
 *   model.int8.onnx  +  tokens.txt
 */
public class SenseAsr {

    public static final String TAG = "SENSE";

    private static final int SR = 16000;
    private static final int MAX_MS = 5000;      // 最长录 5 秒，说个台名足够
    private static final int BUILTIN_MIC_MS = 2000; // 板载麦只有启动后约 1 秒有效，别录太长
    private static final int SIL_MS = 1200;      // 说完静音 1.2 秒就收

    public interface Callback {
        /** text 为 null：没装模型 / 没听清 */
        void onText(String text);
    }

    private static OfflineRecognizer rec;
    private static volatile boolean running;

    /** 模型目录 */
    public static File modelDir(Context c) {
        return new File(c.getExternalFilesDir(null), "asr");
    }

    public static boolean installed(Context c) {
        File d = modelDir(c);
        return (new File(d, "paraformer.int8.onnx").exists()
                && new File(d, "paraformer.tokens.txt").exists())
                || (new File(d, "model.int8.onnx").exists()
                && new File(d, "tokens.txt").exists());
    }

    /**
     * 高精度模式：优先用 SenseVoice 大模型（约 228MB）。
     * 它识别更准，代价是加载慢（盒子约 19 秒、模拟器 8 秒）、每句多几秒。
     * 关掉就走 paraformer-small（约 78MB），快但容易多字少字。
     */
    public static volatile boolean highAccuracy = false;

    private static synchronized boolean ensure(Context c) {
        if (rec != null) {
            return true;
        }
        if (!installed(c)) {
            Log.i(TAG, "模型未安装，目录=" + modelDir(c).getAbsolutePath());
            return false;
        }
        long t0 = System.currentTimeMillis();
        try {
            File d = modelDir(c);
            File pf = new File(d, "paraformer.int8.onnx");
            File sv = new File(d, "model.int8.onnx");
            boolean usePara = pf.exists() && !(highAccuracy && sv.exists());
            OfflineModelConfig.Builder mb = OfflineModelConfig.builder()
                    .setNumThreads(2)
                    .setDebug(false);
            String tokens;
            if (usePara) {
                // 小模型优先：这颗芯片跑 SenseVoice 要 5 秒，paraformer-small 只需一两秒
                tokens = new File(d, "paraformer.tokens.txt").getAbsolutePath();
                mb.setParaformer(OfflineParaformerModelConfig.builder()
                        .setModel(pf.getAbsolutePath())
                        .build());
                Log.i(TAG, "使用 paraformer-small");
            } else {
                tokens = new File(d, "tokens.txt").getAbsolutePath();
                mb.setSenseVoice(OfflineSenseVoiceModelConfig.builder()
                        .setModel(new File(d, "model.int8.onnx").getAbsolutePath())
                        .setLanguage("zh")
                        .setInverseTextNormalization(true)
                        .build());
                Log.i(TAG, "使用 sensevoice");
            }
            OfflineModelConfig mc = mb.setTokens(tokens).build();
            OfflineRecognizerConfig cfg = OfflineRecognizerConfig.builder()
                    .setOfflineModelConfig(mc)
                    .setDecodingMethod("greedy_search")
                    .build();
            rec = new OfflineRecognizer(cfg);
            Log.i(TAG, "模型加载完成，用时 " + (System.currentTimeMillis() - t0) + "ms");
            return true;
        } catch (Throwable t) {
            Log.i(TAG, "模型加载失败：" + t);
            rec = null;
            return false;
        }
    }

    public static boolean isRunning() {
        return running;
    }

    public static void start(final Context ctx, final Callback cb) {
        if (running) {
            Log.i(TAG, "已在录音，忽略这次");
            return;
        }
        running = true;
        new Thread(new Runnable() {
            @Override
            public void run() {
                String text = null;
                try {
                    // 模型加载要十几秒，绝不能放在 UI 线程上
                    if (!ensure(ctx)) {
                        cb.onText(null);
                        return;
                    }
                    text = listenAndRecognize(ctx);
                } catch (Throwable t) {
                    Log.i(TAG, "识别异常：" + t);
                } finally {
                    running = false;
                }
                cb.onText(text);
            }
        }, "sense-asr").start();
    }

    /** 切换模型精度时把已加载的识别器丢掉，下次预热会按新设置重新加载 */
    public static synchronized void reset() {
        try {
            if (rec != null) {
                rec.release();
            }
        } catch (Throwable ignored) {
        }
        rec = null;
    }

    /** App 启动时在后台先把模型读进内存、把麦克风探测一遍，等用户按语音键时就不用现等 */
    public static void warmup(final Context ctx) {
        if (rec != null || running) {
            return;
        }
        new Thread(new Runnable() {
            @Override
            public void run() {
                long t0 = System.currentTimeMillis();
                boolean ok = ensure(ctx);
                // 顺手把麦探一遍：探测本身要约 1 秒，不预热的话按下语音键
                // 前 1 秒的话会被吞掉
                try {
                    android.media.AudioDeviceInfo d = MicRoute.best(ctx);
                    Log.i(TAG, "预热完成 模型=" + ok + " 麦="
                            + (d == null ? "默认" : d.getAddress() + "/" + d.getType())
                            + " 用时 " + (System.currentTimeMillis() - t0) + "ms");
                } catch (Throwable t) {
                    Log.i(TAG, "预热完成 模型=" + ok + " 探麦失败 " + t);
                }
            }
        }, "sense-warmup").start();
    }

    /**
     * 调试用：直接识别一个 16k/16bit/单声道 WAV 文件，不走麦克风。
     * 用来核对模型对「天津体育」这类短词到底听成什么。
     */
    public static String recognizeWav(Context ctx, File wav) {
        if (!ensure(ctx)) {
            return null;
        }
        try {
            byte[] all = new byte[(int) wav.length()];
            java.io.FileInputStream in = new java.io.FileInputStream(wav);
            int off = 0;
            while (off < all.length) {
                int r = in.read(all, off, all.length - off);
                if (r <= 0) {
                    break;
                }
                off += r;
            }
            in.close();
            // 找 "data" 块
            int start = 44;
            for (int i = 0; i + 8 < all.length; i++) {
                if (all[i] == 'd' && all[i + 1] == 'a' && all[i + 2] == 't'
                        && all[i + 3] == 'a') {
                    start = i + 8;
                    break;
                }
            }
            int n = (all.length - start) / 2;
            float[] samples = new float[n];
            for (int i = 0; i < n; i++) {
                int lo = all[start + i * 2] & 0xff;
                int hi = all[start + i * 2 + 1];
                short s = (short) ((hi << 8) | lo);
                samples[i] = s / 32768.0f;
            }
            OfflineStream st = rec.createStream();
            st.acceptWaveform(samples, SR);
            rec.decode(st);
            String text = rec.getResult(st).getText();
            st.release();
            Log.i(TAG, "文件识别(" + n + " 点) = " + text);
            return text;
        } catch (Throwable t) {
            Log.i(TAG, "文件识别失败：" + t);
            return null;
        }
    }

    private static String listenAndRecognize(Context appCtx) {
        // 之前这里优先走 MediaRecorder，结果它录到的是"有长度但全静音"的数据，
        // 于是永远走不到下面带设备选择的 AudioRecord，看起来像是"麦克风坏了"。
        // 现在 AudioRecord 优先，MediaRecorder 只留作最后兜底。
        int min = AudioRecord.getMinBufferSize(SR,
                AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT);
        int buf = Math.max(min, SR); // 0.5 秒一块
        AudioRecord ar;
        try {
            // 用 VOICE_COMMUNICATION 而不是 MIC：
            // 这一档在 Android 上会打开硬件回声消除和降噪，看电视时按语音键，
            // 电视自己出的声音会被 AEC 压掉，只留近场人声。
            // 之前用 MIC 时录到的是「你的话 + 电视台词」混在一起，
            // 模型会把台词识别出来，台名反而听不清。
            ar = new AudioRecord(MediaRecorder.AudioSource.VOICE_COMMUNICATION, SR,
                    AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT, buf * 2);
        } catch (Throwable t) {
            Log.i(TAG, "AudioRecord 创建失败：" + t);
            return null;
        }
        if (ar.getState() != AudioRecord.STATE_INITIALIZED) {
            Log.i(TAG, "AudioRecord 未就绪");
            ar.release();
            return null;
        }

        // 关键：显式绑定到试录探测出来的那个活麦。
        // 盒子默认路由会落到 REMOTE_SUBMIX（虚拟混音，永远静音）
        // 或几乎没信号的 back 麦上，不绑设备录出来就只是一片底噪。
        boolean bound = MicRoute.apply(ar, appCtx);
        int maxMs = bound ? MAX_MS : BUILTIN_MIC_MS;
        if (!bound) {
            Log.i(TAG, "没探到活麦，按板载麦短录，尽量贴近说");
        }

        List<short[]> chunks = new ArrayList<short[]>();
        short[] tmp = new short[buf];
        int silenceMs = 0;
        int totalMs = 0;
        boolean hadVoice = false;
        int peak = 0;
        int maxAbs = 0;              // 录到的最大绝对值，用作自适应增益
        int lastLogMs = 0;           // 实时电平日志节奏控制

        ar.startRecording();
        while (totalMs < maxMs) {
            int n = ar.read(tmp, 0, tmp.length);
            if (n <= 0) {
                break;
            }
            short[] copy = new short[n];
            System.arraycopy(tmp, 0, copy, 0, n);
            chunks.add(copy);

            double sum = 0;
            for (int i = 0; i < n; i++) {
                sum += (double) tmp[i] * tmp[i];
                int a = tmp[i] < 0 ? -tmp[i] : tmp[i];
                if (a > maxAbs) {
                    maxAbs = a;
                }
            }
            double rms = Math.sqrt(sum / n) / 32768.0;
            if (rms > peak) {
                peak = (int) (rms * 10000);
            }
            int ms = n * 1000 / SR;
            totalMs += ms;
            // 每 400ms 打一次实时电平，用来判断人声到底有没有进麦
            if (totalMs - lastLogMs >= 400) {
                lastLogMs = totalMs;
                Log.i(TAG, "  +" + totalMs + "ms 电平=" + (int) (rms * 10000)
                        + " 最大=" + maxAbs);
            }
            if (rms > 0.006) {
                hadVoice = true;
                silenceMs = 0;
            } else if (hadVoice) {
                silenceMs += ms;
                if (silenceMs >= SIL_MS) {
                    break;
                }
            }
        }
        try {
            ar.stop();
        } catch (Throwable ignored) {
        }
        ar.release();

        // 自适应增益：把录到的最强点顶到 0.65 满幅，最多放 32 倍。
        // 板载麦灵敏度很低，固定增益要么不够、要么把底噪放大成噪声。
        float gain = 1.0f;
        if (maxAbs > 60) {
            gain = (0.65f * 32768.0f) / maxAbs;
            if (gain < 1.0f) {
                gain = 1.0f;
            } else if (gain > 32.0f) {
                gain = 32.0f;
            }
        }
        Log.i(TAG, "自适应增益 x" + String.format("%.1f", gain) + "（最大幅值=" + maxAbs + "）");

        int totalSamples = 0;
        for (short[] c : chunks) {
            totalSamples += c.length;
        }
        Log.i(TAG, "录到 " + totalMs + "ms / " + totalSamples + " 点，峰值(rms*10000)=" + peak
                + "，有声音=" + hadVoice);
        if (totalSamples < SR / 5) {
            // AudioRecord 一条都没收到，才轮到 MediaRecorder 兜底
            Log.i(TAG, "AudioRecord 无数据，MediaRecorder 兜底");
            short[] mr = recordByMediaRecorder(appCtx, MAX_MS);
            if (mr != null && mr.length > SR / 5) {
                return recognizeSamples(mr);
            }
            Log.i(TAG, "太短，放弃");
            return null;
        }

        float[] samples = new float[totalSamples];
        int p = 0;
        for (short[] c : chunks) {
            for (short s : c) {
                float v = s * gain / 32768.0f;
                if (v > 1f) {
                    v = 1f;
                } else if (v < -1f) {
                    v = -1f;
                }
                samples[p++] = v;
            }
        }

        long t0 = System.currentTimeMillis();
        OfflineStream st = rec.createStream();
        st.acceptWaveform(samples, SR);
        rec.decode(st);
        String text = rec.getResult(st).getText();
        st.release();
        Log.i(TAG, "识别(" + (System.currentTimeMillis() - t0) + "ms) = " + text);
        if (text == null) {
            return null;
        }
        text = text.replaceAll("[，。！？、,.!?\\s]", "").trim();
        return text.isEmpty() ? null : text;
    }

    private static String recognizeSamples(short[] pcm) {
        int maxAbs = 0;
        for (short s : pcm) {
            int a = s < 0 ? -s : s;
            if (a > maxAbs) {
                maxAbs = a;
            }
        }
        float gain = 1.0f;
        if (maxAbs > 60) {
            gain = (0.65f * 32768.0f) / maxAbs;
            if (gain < 1.0f) {
                gain = 1.0f;
            } else if (gain > 32.0f) {
                gain = 32.0f;
            }
        }
        float[] samples = new float[pcm.length];
        for (int i = 0; i < pcm.length; i++) {
            float v = pcm[i] * gain / 32768.0f;
            if (v > 1f) {
                v = 1f;
            } else if (v < -1f) {
                v = -1f;
            }
            samples[i] = v;
        }
        Log.i(TAG, "送识别 " + samples.length + " 点，最大幅值=" + maxAbs
                + "，增益 x" + String.format("%.1f", gain));
        long t0 = System.currentTimeMillis();
        OfflineStream st = rec.createStream();
        st.acceptWaveform(samples, SR);
        rec.decode(st);
        String text = rec.getResult(st).getText();
        st.release();
        Log.i(TAG, "识别(" + (System.currentTimeMillis() - t0) + "ms) = " + text);
        if (text == null) {
            return null;
        }
        text = text.replaceAll("[，。！？、,.!?\\s]", "").trim();
        return text.isEmpty() ? null : text;
    }

    /** 用 MediaRecorder 录 AAC，再用 MediaCodec 解回 16k 单声道 PCM */
    private static short[] recordByMediaRecorder(Context c, int maxMs) {
        File out = new File(c.getCacheDir(), "voice.m4a");
        if (out.exists()) {
            out.delete();
        }
        MediaRecorder mr = new MediaRecorder();
        try {
            mr.setAudioSource(MediaRecorder.AudioSource.MIC);
            mr.setOutputFormat(MediaRecorder.OutputFormat.MPEG_4);
            mr.setAudioEncoder(MediaRecorder.AudioEncoder.AAC);
            mr.setAudioSamplingRate(SR);
            mr.setAudioChannels(1);
            mr.setAudioEncodingBitRate(32000);
            mr.setOutputFile(out.getAbsolutePath());
            mr.prepare();
            mr.start();

            int totalMs = 0;
            int peak = 0;
            boolean hadVoice = false;
            int silenceMs = 0;
            int lastLog = 0;
            while (totalMs < maxMs) {
                Thread.sleep(80);
                totalMs += 80;
                int amp = mr.getMaxAmplitude();
                if (amp > peak) {
                    peak = amp;
                }
                if (totalMs - lastLog >= 400) {
                    lastLog = totalMs;
                    Log.i(TAG, "  +" + totalMs + "ms 幅度=" + amp);
                }
                if (amp > 300) {
                    hadVoice = true;
                    silenceMs = 0;
                } else if (hadVoice) {
                    silenceMs += 80;
                    if (silenceMs >= SIL_MS) {
                        break;
                    }
                }
            }
            mr.stop();
            mr.release();
            mr = null;
            Log.i(TAG, "MediaRecorder 录完 " + totalMs + "ms 峰值幅度=" + peak
                    + " 有声音=" + hadVoice + " 文件=" + out.length() + "字节");
            if (out.length() < 500) {
                return null;
            }
            return decodeAac(out);
        } catch (Throwable t) {
            Log.i(TAG, "MediaRecorder 录音失败 " + t);
            if (mr != null) {
                try {
                    mr.release();
                } catch (Throwable ignored) {
                }
            }
            return null;
        }
    }

    /** AAC → PCM16，必要时重采样到 16k */
    private static short[] decodeAac(File f) {
        MediaExtractor ex = new MediaExtractor();
        MediaCodec dec = null;
        try {
            ex.setDataSource(f.getAbsolutePath());
            int track = -1;
            for (int i = 0; i < ex.getTrackCount(); i++) {
                String mime = ex.getTrackFormat(i).getString(MediaFormat.KEY_MIME);
                if (mime != null && mime.startsWith("audio/")) {
                    track = i;
                    break;
                }
            }
            if (track < 0) {
                ex.release();
                return null;
            }
            MediaFormat fmt = ex.getTrackFormat(track);
            ex.selectTrack(track);
            int rate = fmt.containsKey(MediaFormat.KEY_SAMPLE_RATE)
                    ? fmt.getInteger(MediaFormat.KEY_SAMPLE_RATE) : SR;

            dec = MediaCodec.createDecoderByType(fmt.getString(MediaFormat.KEY_MIME));
            dec.configure(fmt, null, null, 0);
            dec.start();

            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            MediaCodec.BufferInfo info = new MediaCodec.BufferInfo();
            boolean inputDone = false;
            boolean outputDone = false;
            while (!outputDone) {
                if (!inputDone) {
                    int inIdx = dec.dequeueInputBuffer(10000);
                    if (inIdx >= 0) {
                        ByteBuffer ib = dec.getInputBuffer(inIdx);
                        if (ib != null) {
                            ib.clear();
                        }
                        int sz = ex.readSampleData(ib, 0);
                        if (sz < 0) {
                            dec.queueInputBuffer(inIdx, 0, 0, 0,
                                    MediaCodec.BUFFER_FLAG_END_OF_STREAM);
                            inputDone = true;
                        } else {
                            dec.queueInputBuffer(inIdx, 0, sz, ex.getSampleTime(), 0);
                            ex.advance();
                        }
                    }
                }
                int outIdx = dec.dequeueOutputBuffer(info, 10000);
                if (outIdx >= 0) {
                    ByteBuffer ob = dec.getOutputBuffer(outIdx);
                    if (ob != null && info.size > 0) {
                        byte[] chunk = new byte[info.size];
                        ob.position(info.offset);
                        ob.limit(info.offset + info.size);
                        ob.get(chunk);
                        bos.write(chunk);
                    }
                    dec.releaseOutputBuffer(outIdx, false);
                    if ((info.flags & MediaCodec.BUFFER_FLAG_END_OF_STREAM) != 0) {
                        outputDone = true;
                    }
                } else if (outIdx == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED) {
                    MediaFormat of = dec.getOutputFormat();
                    if (of.containsKey(MediaFormat.KEY_SAMPLE_RATE)) {
                        rate = of.getInteger(MediaFormat.KEY_SAMPLE_RATE);
                    }
                } else if (outIdx == MediaCodec.INFO_TRY_AGAIN_LATER) {
                    if (inputDone) {
                        outputDone = true;
                    }
                }
            }
            dec.stop();
            dec.release();
            dec = null;
            ex.release();

            byte[] all = bos.toByteArray();
            short[] pcm = new short[all.length / 2];
            ByteBuffer.wrap(all).order(ByteOrder.LITTLE_ENDIAN).asShortBuffer().get(pcm);
            Log.i(TAG, "解码得到 " + pcm.length + " 点 @" + rate + "Hz");
            if (rate != SR && pcm.length > 0) {
                pcm = resample(pcm, rate, SR);
            }
            return pcm;
        } catch (Throwable t) {
            Log.i(TAG, "AAC 解码失败 " + t);
            if (dec != null) {
                try {
                    dec.stop();
                } catch (Throwable ignored) {
                }
                try {
                    dec.release();
                } catch (Throwable ignored) {
                }
            }
            try {
                ex.release();
            } catch (Throwable ignored) {
            }
            return null;
        }
    }

    /** 线性插值重采样 */
    private static short[] resample(short[] in, int from, int to) {
        int n = (int) ((long) in.length * to / from);
        short[] out = new short[n];
        double step = (double) from / to;
        for (int i = 0; i < n; i++) {
            double pos = i * step;
            int i0 = (int) pos;
            int i1 = i0 + 1 < in.length ? i0 + 1 : in.length - 1;
            double frac = pos - i0;
            out[i] = (short) (in[i0] * (1 - frac) + in[i1] * frac);
        }
        return out;
    }

    public static synchronized void release() {
        if (rec != null) {
            try {
                rec.release();
            } catch (Throwable ignored) {
            }
            rec = null;
        }
    }
}
