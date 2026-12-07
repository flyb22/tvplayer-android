package com.iptv.tvplayer;

import android.content.Context;
import android.media.AudioFormat;
import android.media.AudioRecord;
import android.media.MediaRecorder;
import android.os.Handler;
import android.os.Looper;

import com.k2fsa.sherpa.onnx.FeatureConfig;
import com.k2fsa.sherpa.onnx.KeywordSpotter;
import com.k2fsa.sherpa.onnx.KeywordSpotterConfig;
import com.k2fsa.sherpa.onnx.KeywordSpotterResult;
import com.k2fsa.sherpa.onnx.OnlineModelConfig;
import com.k2fsa.sherpa.onnx.OnlineStream;
import com.k2fsa.sherpa.onnx.OnlineTransducerModelConfig;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * 离线语音换台 —— 用 sherpa-onnx 的关键词检测（KWS）。
 * <p>
 * 和之前的通用识别不同，这里不是"把整句话转成文字再猜是哪个台"，
 * 而是把台名做成关键词表，说出口的瞬间就能命中，不用等一句话说完，
 * 也不会出现同音字串台。模型只有 5MB，不联网、不上传音频。
 */
public class OfflineAsr {

    public interface Callback {
        void onReady();

        void onError(String msg);

        /** 状态提示，用于在界面上显示"正在听…" */
        void onTip(String tip);

        /** 命中了一个关键词 */
        void onText(String text);

        /** 什么都没听清 */
        void onNoSpeech();

        /** 实时音量电平 0-10，用来在屏幕上看出麦克风到底有没有进声音 */
        void onLevel(int level);
    }

    /** 一句说完还没命中就收手，省电也省得界面一直挂着 */
    private static final long LISTEN_MS = 6000;
    private static final int MAX_KEYWORDS = 900;

    private final Context app;
    private final Handler ui = new Handler(Looper.getMainLooper());

    private KeywordSpotter spotter;
    private KeywordGen gen;
    private boolean loading = false;
    private boolean ready = false;
    private volatile boolean listening = false;
    private volatile boolean capturing = false;
    private Callback cb;
    private String lastError = "";

    /** 待转换的中文词（口令 + 台名），setGrammar 传进来 */
    private List<String> words = new ArrayList<>();
    private String keywordsText = "";

    private final Runnable hardStop = new Runnable() {
        @Override
        public void run() {
            stopListening();
        }
    };

    public OfflineAsr(Context context) {
        app = context.getApplicationContext();
    }

    public boolean isReady() {
        return ready;
    }

    public boolean isLoading() {
        return loading;
    }

    public boolean isListening() {
        return listening;
    }

    /** 上次加载失败的原因，界面上要能看见，不然只会在设置页里查到 */
    public String getLastError() {
        return lastError == null ? "" : lastError;
    }

    public void load(final Callback callback) {
        this.cb = callback;
        if (ready) {
            callback.onReady();
            return;
        }
        if (loading) {
            return;
        }
        loading = true;
        callback.onTip("正在准备语音引擎…");
        // 模型 5MB，复制很快，但仍然放后台，别卡界面
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    File dir = ModelInstaller.install(app, "kws", "kws");
                    KeywordGen g = new KeywordGen(dir);
                    gen = g;
                    rebuildKeywords();
                    KeywordSpotter sp = buildSpotter(dir);
                    spotter = sp;
                    ready = true;
                    lastError = "";
                    loading = false;
                    ui.post(new Runnable() {
                        @Override
                        public void run() {
                            cb.onReady();
                        }
                    });
                } catch (final Throwable t) {
                    loading = false;
                    final String msg = describe(t);
                    lastError = msg;
                    ui.post(new Runnable() {
                        @Override
                        public void run() {
                            cb.onError(msg);
                        }
                    });
                }
            }
        }).start();
    }

    /**
     * 自检：把官方测试音频直接喂给引擎，绕开麦克风。
     * 官方 3.wav 说「文森特卡索」「法国」两句，正常应命中。
     * 这段代码只为定位链路问题，日志里能看到 KWS 自检=… 就说明引擎可用。
     */
    private void selfTest(File dir) {
        try {
            ensureAsset(dir, "test_kws.txt");
            ensureAsset(dir, "test3.wav");
            ensureAsset(dir, "test_cn.wav");
            // 这条音频说的是「广东少儿」，拆成不同长度分别试，看是词长问题还是音本身问题
            String[] variants = {
                    "g uǎng d ōng sh ào é r @广东少儿",
                    "g uǎng d ōng @广东",
                    "sh ào é r @少儿",
                    "g uǎng d ōng sh ào @广东少",
                    "d ōng sh ào é r @东少儿",
                    "sh ào é r g uǎng d ōng @少儿广东"
            };
            for (String v : variants) {
                runSelfTestLine(dir, v, "test_cn.wav");
            }
            runSelfTest(dir, "test_kws.txt", "test3.wav", "官方");
        } catch (Throwable t) {
            android.util.Log.i("KWS", "自检失败=" + t);
        }
    }

    private void runSelfTestLine(File dir, String kwLine, String wavName) {
        try {
            File wav = new File(dir, wavName);
            if (!wav.exists()) {
                return;
            }
            float[] pcm = readWavPcm16(wav);
            if (pcm == null || pcm.length < 16000) {
                return;
            }
            OnlineStream st = spotter.createStream(kwLine);
            StringBuilder hits = new StringBuilder();
            for (int i = 0; i < pcm.length; i += 1600) {
                int n = Math.min(1600, pcm.length - i);
                float[] part = new float[n];
                System.arraycopy(pcm, i, part, 0, n);
                st.acceptWaveform(part, 16000);
                while (spotter.isReady(st)) {
                    spotter.decode(st);
                    String k = keywordOf(st);
                    if (k != null && !k.isEmpty()) {
                        hits.append(k).append(' ');
                    }
                }
            }
            st.acceptWaveform(new float[16000], 16000);
            while (spotter.isReady(st)) {
                spotter.decode(st);
                String k = keywordOf(st);
                if (k != null && !k.isEmpty()) {
                    hits.append(k).append(' ');
                }
            }
            st.release();
            String label = kwLine.contains("@") ? kwLine.substring(kwLine.indexOf('@') + 1) : kwLine;
            android.util.Log.i("KWS", "自检词[" + label + "]=" + (hits.length() == 0 ? "未命中" : hits.toString()));
        } catch (Throwable t) {
            android.util.Log.i("KWS", "自检词失败=" + t);
        }
    }

    private void runSelfTest(File dir, String kwName, String wavName, String tag) {
        try {
            File kw = new File(dir, kwName);
            File wav = new File(dir, wavName);
            if (!kw.exists() || !wav.exists()) {
                return;
            }
            String kwText = readAll(kw);
            float[] pcm = readWavPcm16(wav);
            if (pcm == null || pcm.length < 16000) {
                return;
            }
            OnlineStream st = spotter.createStream(kwText);
            StringBuilder hits = new StringBuilder();
            int step = 1600;
            for (int i = 0; i < pcm.length; i += step) {
                int n = Math.min(step, pcm.length - i);
                float[] part = new float[n];
                System.arraycopy(pcm, i, part, 0, n);
                st.acceptWaveform(part, 16000);
                while (spotter.isReady(st)) {
                    spotter.decode(st);
                    String k = keywordOf(st);
                    if (k != null && !k.isEmpty()) {
                        hits.append(k).append(' ');
                    }
                }
            }
            float[] tail = new float[16000];
            st.acceptWaveform(tail, 16000);
            while (spotter.isReady(st)) {
                spotter.decode(st);
                String k = keywordOf(st);
                if (k != null && !k.isEmpty()) {
                    hits.append(k).append(' ');
                }
            }
            st.release();
            android.util.Log.i("KWS", "自检[" + tag + "]结果=" + (hits.length() == 0 ? "未命中" : hits.toString()));
        } catch (Throwable t) {
            android.util.Log.i("KWS", "自检失败=" + t);
        }
    }

    private String keywordOf(OnlineStream st) {
        try {
            KeywordSpotterResult r = spotter.getResult(st);
            return r == null ? null : clean(r.getKeyword());
        } catch (Throwable t) {
            return null;
        }
    }

    private static float[] readWavPcm16(File f) throws Exception {
        java.io.FileInputStream in = new java.io.FileInputStream(f);
        try {
            byte[] all = new byte[(int) f.length()];
            int off = 0;
            while (off < all.length) {
                int n = in.read(all, off, all.length - off);
                if (n <= 0) {
                    break;
                }
                off += n;
            }
            // 找 data 块
            int pos = 12;
            while (pos + 8 <= all.length) {
                String id = new String(all, pos, 4, "US-ASCII");
                int sz = (all[pos + 4] & 0xff) | ((all[pos + 5] & 0xff) << 8)
                        | ((all[pos + 6] & 0xff) << 16) | ((all[pos + 7] & 0xff) << 24);
                if ("data".equals(id)) {
                    int start = pos + 8;
                    int len = Math.min(sz, all.length - start) / 2;
                    float[] out = new float[len];
                    for (int i = 0; i < len; i++) {
                        short v = (short) ((all[start + i * 2] & 0xff) | (all[start + i * 2 + 1] << 8));
                        out[i] = v / 32768f;
                    }
                    return out;
                }
                pos += 8 + sz + (sz & 1);
            }
            return null;
        } finally {
            try {
                in.close();
            } catch (Throwable ignored) {
            }
        }
    }

    private static String readAll(File f) throws Exception {
        java.io.ByteArrayOutputStream bo = new java.io.ByteArrayOutputStream();
        java.io.FileInputStream in = new java.io.FileInputStream(f);
        try {
            byte[] b = new byte[8192];
            int n;
            while ((n = in.read(b)) > 0) {
                bo.write(b, 0, n);
            }
        } finally {
            try {
                in.close();
            } catch (Throwable ignored) {
            }
        }
        return bo.toString("UTF-8");
    }

    /** 老安装目录里可能缺新加的词典文件，缺了就补 */
    private void ensureAsset(File dir, String name) {
        File f = new File(dir, name);
        if (f.exists() && f.length() > 200) {
            return;
        }
        java.io.InputStream in = null;
        java.io.FileOutputStream out = null;
        try {
            in = app.getAssets().open("kws/" + name);
            out = new java.io.FileOutputStream(f);
            byte[] b = new byte[64 * 1024];
            int n;
            while ((n = in.read(b)) > 0) {
                out.write(b, 0, n);
            }
        } catch (Throwable ignored) {
        } finally {
            try {
                if (in != null) {
                    in.close();
                }
            } catch (Throwable ignored) {
            }
            try {
                if (out != null) {
                    out.close();
                }
            } catch (Throwable ignored) {
            }
        }
    }

    private KeywordSpotter buildSpotter(File dir) throws Exception {
        // 词级拼音表是后加的，老安装目录里没有，这里单独补一次
        ensureAsset(dir, "pinyin_words.txt");
        // sherpa 建 spotter 时必须有一个关键词文件，否则直接报
        // "Please provide either a keywords-file or the keywords-buf"。
        // 真正的词表在每次开口时用 createStream(词表内容) 传进去，这里只是让构造过关。
        File kwFile = new File(dir, "keywords.txt");
        String content = keywordsText.isEmpty()
                ? "zh ōng y āng y ī t ái @中央一台\n"
                : keywordsText;
        writeText(kwFile, content);
        FeatureConfig fc = FeatureConfig.builder()
                .setSampleRate(16000)
                .setFeatureDim(80)
                .build();
        OnlineTransducerModelConfig tm = OnlineTransducerModelConfig.builder()
                .setEncoder(new File(dir, "encoder.int8.onnx").getAbsolutePath())
                .setDecoder(new File(dir, "decoder.int8.onnx").getAbsolutePath())
                .setJoiner(new File(dir, "joiner.int8.onnx").getAbsolutePath())
                .build();
        OnlineModelConfig mc = OnlineModelConfig.builder()
                .setTransducer(tm)
                .setTokens(new File(dir, "tokens.txt").getAbsolutePath())
                .setNumThreads(2)
                .setProvider("cpu")
                .setDebug(false)
                .build();
        KeywordSpotterConfig cfg = KeywordSpotterConfig.builder()
                .setFeatureConfig(fc)
                .setOnlineModelConfig(mc)
                .setKeywordsFile(kwFile.getAbsolutePath())
                // 遥控器麦克风音量偏小（实测 rms 只有 0.02 上下），
                // 阈值给严了地方台这种短词根本过不了，这里放宽一档
                .setKeywordsScore(1.0f)
                .setKeywordsThreshold(0.05f)
                // 词表几百条，活跃路径必须给够，否则长尾词轮不上
                .setMaxActivePaths(32)
                .setNumTrailingBlanks(1)
                .build();
        return new KeywordSpotter(cfg);
    }

    private String describe(Throwable t) {
        String m = t == null ? "未知错误" : (t.getMessage() == null ? t.toString() : t.getMessage());
        long freeMb = 0;
        try {
            freeMb = app.getFilesDir().getUsableSpace() / 1024 / 1024;
        } catch (Throwable ignored) {
        }
        if (m != null && (m.contains("ENOSPC") || m.contains("No space") || m.contains("space"))) {
            return "存储空间不足（剩 " + freeMb + "MB，语音模型需要约 8MB）";
        }
        return m;
    }

    /** 词表变了（台名换了、源换了）就重新生成关键词串，下次开口生效 */
    public void setGrammar(List<String> list) {
        words = list == null ? new ArrayList<String>() : new ArrayList<>(list);
        rebuildKeywords();
    }

    private void rebuildKeywords() {
        if (gen == null) {
            return;
        }
        StringBuilder sb = new StringBuilder();
        Set<String> seen = new HashSet<>();
        int n = 0;
        for (String w : words) {
            if (n >= MAX_KEYWORDS) {
                break;
            }
            String line = gen.keyword(w);
            if (line == null || !seen.add(line)) {
                continue;
            }
            sb.append(line).append('\n');
            n++;
        }
        keywordsText = sb.toString();
        // 诊断：带少儿的词最容易出拼音问题，直接把生成结果打出来核对
        StringBuilder dbg = new StringBuilder("少儿类关键词：");
        int shown = 0;
        for (String line : keywordsText.split("\n")) {
            if (line.contains("少儿") && shown < 6) {
                dbg.append("\n  ").append(line);
                shown++;
            }
        }
        if (shown == 0) {
            dbg.append("（无）");
        }
        // 地方台短词也打几条，确认「天津体育」这类词确实在表里、拼音没写歪
        dbg.append("\n天津类关键词：");
        shown = 0;
        for (String line : keywordsText.split("\n")) {
            if (line.contains("天津") && shown < 8) {
                dbg.append("\n  ").append(line);
                shown++;
            }
        }
        if (shown == 0) {
            dbg.append("（无）");
        }
        android.util.Log.i("KWS", dbg.toString());
    }

    public void listen() {
        if (!ready) {
            if (cb != null) {
                cb.onTip(loading ? "语音引擎还在准备，请稍等" : "语音引擎未就绪");
            }
            return;
        }
        if (listening) {
            return;
        }
        if (keywordsText.isEmpty()) {
            if (cb != null) {
                cb.onTip("语音词表是空的，请先在设置里检查频道");
            }
            return;
        }
        final OnlineStream stream;
        try {
            stream = spotter.createStream(keywordsText);
        } catch (Throwable t) {
            if (cb != null) {
                cb.onError("语音启动失败：" + (t.getMessage() == null ? t.toString() : t.getMessage()));
            }
            return;
        }
        listening = true;
        capturing = true;
        android.util.Log.i("KWS", "开始监听，关键词行数="
                + (keywordsText.isEmpty() ? 0 : keywordsText.split("\n").length));
        if (cb != null) {
            cb.onTip("请说频道名…");
        }
        ui.removeCallbacks(hardStop);
        ui.postDelayed(hardStop, LISTEN_MS);
        new Thread(new Runnable() {
            @Override
            public void run() {
                capture(stream);
            }
        }, "kws-capture").start();
    }

    private float agc = 1f;

    /**
     * 语音换台是短句，音量差别很大。这里做一个温和的自动增益：
     * 只往上补、最多 6 倍，安静时慢慢退回 1 倍，避免把底噪一起放大。
     */
    private float[] autoGain(float[] in) {
        float peak = 0;
        for (float v : in) {
            float a = Math.abs(v);
            if (a > peak) {
                peak = a;
            }
        }
        if (peak > 0.0005f) {
            float want = Math.min(20f, 0.30f / peak);
            if (want < 1f) {
                want = 1f;
            }
            agc += (want - agc) * 0.06f;
        } else {
            agc += (1f - agc) * 0.05f;
        }
        if (Math.abs(agc - 1f) < 0.02f) {
            return in;
        }
        float[] out = new float[in.length];
        for (int i = 0; i < in.length; i++) {
            float v = in[i] * agc;
            out[i] = v > 1f ? 1f : (v < -1f ? -1f : v);
        }
        return out;
    }

    private void capture(OnlineStream stream) {
        AudioRecord ar = null;
        int rate = 16000;
        try {
            // 先用普通麦克风：VOICE_RECOGNITION 在部分设备（尤其模拟器）会把增益压得很低，
            // 结果就是"麦克风没进声音"，声音其实进了但幅度被削没了
            int src = MediaRecorder.AudioSource.MIC;
            int minBuf = AudioRecord.getMinBufferSize(rate, AudioFormat.CHANNEL_IN_MONO,
                    AudioFormat.ENCODING_PCM_16BIT);
            if (minBuf <= 0) {
                rate = 48000;
                minBuf = AudioRecord.getMinBufferSize(rate, AudioFormat.CHANNEL_IN_MONO,
                        AudioFormat.ENCODING_PCM_16BIT);
            }
            ar = new AudioRecord(src, rate,
                    AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT,
                    Math.max(minBuf * 2, rate / 5));
            if (ar.getState() != AudioRecord.STATE_INITIALIZED) {
                ar.release();
                ar = null;
                rate = 44100;
                minBuf = AudioRecord.getMinBufferSize(rate, AudioFormat.CHANNEL_IN_MONO,
                        AudioFormat.ENCODING_PCM_16BIT);
                ar = new AudioRecord(MediaRecorder.AudioSource.VOICE_RECOGNITION, rate,
                        AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT,
                        Math.max(minBuf * 2, rate / 5));
            }
            if (ar.getState() != AudioRecord.STATE_INITIALIZED) {
                throw new IllegalStateException("麦克风被占用或不可用");
            }
            ar.startRecording();
            agc = 1f;
            final int frame = Math.max(800, rate / 20);   // 50ms
            short[] buf = new short[frame];
            long lastLevel = 0;
            while (capturing && listening) {
                int n = ar.read(buf, 0, buf.length);
                if (n < 0) {
                    break;
                }
                if (n == 0) {
                    continue;
                }
                float[] pcm = toFloat(buf, n);
                if (rate != 16000) {
                    pcm = resample(pcm, rate, 16000);
                }
                pcm = autoGain(pcm);
                try {
                    // 第二个参数是采样率，不是样本个数！传错会被当成 800Hz 重采样
                    stream.acceptWaveform(pcm, 16000);
                    while (spotter.isReady(stream)) {
                        spotter.decode(stream);
                    }
                    KeywordSpotterResult r = spotter.getResult(stream);
                    String kw = r == null ? null : clean(r.getKeyword());
                    if (kw != null && !kw.isEmpty()) {
                        hit(kw);
                        break;
                    }
                } catch (Throwable ignored) {
                }
                long now = System.currentTimeMillis();
                if (now - lastLevel >= 200) {
                    lastLevel = now;
                    android.util.Log.i("KWS", "audio rate=" + rate + " src=" + src + " rms="
                            + String.format(java.util.Locale.US, "%.5f", rmsOf(pcm))
                            + " agc=" + String.format(java.util.Locale.US, "%.2f", agc));
                    final int level = levelOf(pcm);
                    ui.post(new Runnable() {
                        @Override
                        public void run() {
                            if (listening && cb != null) {
                                cb.onLevel(level);
                            }
                        }
                    });
                }
            }
        } catch (final Throwable t) {
            final String msg = t.getMessage() == null ? t.toString() : t.getMessage();
            ui.post(new Runnable() {
                @Override
                public void run() {
                    if (listening) {
                        listening = false;
                        ui.removeCallbacks(hardStop);
                        if (cb != null) {
                            cb.onError("录音失败：" + msg);
                        }
                    }
                }
            });
        } finally {
            capturing = false;
            if (ar != null) {
                try {
                    ar.stop();
                } catch (Throwable ignored) {
                }
                try {
                    ar.release();
                } catch (Throwable ignored) {
                }
            }
            try {
                stream.release();
            } catch (Throwable ignored) {
            }
        }
    }

    /** 去掉关键词里可能带的前缀 @，只留台名本身 */
    private static String clean(String s) {
        if (s == null) {
            return "";
        }
        String t = s.trim();
        while (t.startsWith("@")) {
            t = t.substring(1).trim();
        }
        return t;
    }

    private void hit(final String kw) {
        android.util.Log.i("KWS", "命中关键词: " + kw);
        ui.post(new Runnable() {
            @Override
            public void run() {
                if (!listening) {
                    return;
                }
                listening = false;
                capturing = false;
                ui.removeCallbacks(hardStop);
                if (cb != null) {
                    cb.onText(kw);
                }
            }
        });
    }

    private void stopListening() {
        if (!listening) {
            return;
        }
        // 让录音线程退出；1 秒内没出结果就判"没听清"
        capturing = false;
        ui.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (listening) {
                    listening = false;
                    if (cb != null) {
                        cb.onNoSpeech();
                    }
                }
            }
        }, 1000);
    }

    public void shutdown() {
        capturing = false;
        listening = false;
        ui.removeCallbacks(hardStop);
        if (spotter != null) {
            try {
                spotter.release();
            } catch (Throwable ignored) {
            }
            spotter = null;
        }
        ready = false;
    }

    private static float[] toFloat(short[] s, int n) {
        float[] f = new float[n];
        for (int i = 0; i < n; i++) {
            f[i] = s[i] / 32768.0f;
        }
        return f;
    }

    private static float[] resample(float[] in, int from, int to) {
        int outLen = (int) ((long) in.length * to / from);
        float[] out = new float[outLen];
        double step = (double) from / to;
        for (int i = 0; i < outLen; i++) {
            double pos = i * step;
            int i0 = (int) pos;
            int i1 = Math.min(i0 + 1, in.length - 1);
            double frac = pos - i0;
            out[i] = (float) (in[i0] * (1 - frac) + in[i1] * frac);
        }
        return out;
    }

    private static double rmsOf(float[] pcm) {
        double sum = 0;
        for (float v : pcm) {
            sum += (double) v * v;
        }
        return Math.sqrt(sum / Math.max(1, pcm.length));
    }

    /** 音量电平 0-10 */
    private static int levelOf(float[] pcm) {
        double rms = rmsOf(pcm);
        int lv = (int) Math.round(20 * Math.log10(Math.max(1e-5, rms)) + 60);
        return Math.max(0, Math.min(10, lv / 6));
    }

    /**
     * 中文词 → 关键词行。
     * <p>
     * sherpa 的关键词不是直接写汉字，而是"带调拼音的音素序列 @词"，
     * 所以这里用词典把每个字拆成声母 + 带调韵母，再用模型自带的 tokens 校验，
     * 拆不出来（生僻字、英文台名）就跳过，不会生成坏词。
     */
    private static class KeywordGen {
        /** 英文字母按中文口语念法转拼音：CCTV → 西 西 提 维 */
        private static final String[] LETTER_PY = {
                "ēi", "bī", "xī", "dī", "yī", "ài fú", "jī", "ài qí", "ài", "jié", "kēi",
                "ài ěr", "ài mǔ", "ēn", "ōu", "pī", "qiū", "ā ěr", "ài sī", "tī", "yōu",
                "wēi", "dā bù liū", "ài kè sī", "wài", "zéi"};
        private static final String[] NUM_PY = {
                "líng", "yī", "èr", "sān", "sì", "wǔ", "liù", "qī", "bā", "jiǔ"};

        private final Set<String> toks = new HashSet<>();
        private final Map<Character, String> py = new HashMap<>();
        /** 词级拼音：少儿 shào ér、成都 chéng dū、音乐 yīn yuè —— 单字表永远给不对 */
        private final Map<String, String> words = new HashMap<>();

        KeywordGen(File dir) throws Exception {
            readLines(new File(dir, "tokens.txt"), new LineSink() {
                @Override
                public void onLine(String line) {
                    String[] p = line.trim().split("\\s+");
                    if (p.length > 0 && !p[0].isEmpty()) {
                        toks.add(p[0]);
                    }
                }
            });
            readLines(new File(dir, "pinyin_tone.txt"), new LineSink() {
                @Override
                public void onLine(String line) {
                    if (line.length() > 2 && line.charAt(1) == ' ') {
                        py.put(line.charAt(0), line.substring(2).trim());
                    }
                }
            });
            File wf = new File(dir, "pinyin_words.txt");
            if (wf.exists()) {
                readLines(wf, new LineSink() {
                    @Override
                    public void onLine(String line) {
                        int sp = line.indexOf(' ');
                        if (sp > 0 && sp < line.length() - 1) {
                            words.put(line.substring(0, sp), line.substring(sp + 1).trim());
                        }
                    }
                });
            }
            if (toks.size() < 20 || py.size() < 1000) {
                throw new IllegalStateException("语音词典不完整");
            }
        }

        String keyword(String word) {
            if (word == null || word.isEmpty()) {
                return null;
            }
            List<String> syls = new ArrayList<>();
            int i = 0;
            while (i < word.length()) {
                // 先按词查（最长优先），"少儿"才不会读成 shǎo ér
                String hit = null;
                int hitLen = 0;
                for (int L = Math.min(6, word.length() - i); L >= 2; L--) {
                    String w = words.get(word.substring(i, i + L));
                    if (w != null) {
                        hit = w;
                        hitLen = L;
                        break;
                    }
                }
                if (hit != null) {
                    for (String s : hit.split(" ")) {
                        if (!s.isEmpty()) {
                            syls.add(s);
                        }
                    }
                    i += hitLen;
                    continue;
                }
                char c = word.charAt(i);
                i++;
                String p;
                if (c >= 0x4e00 && c <= 0x9fa5) {
                    p = py.get(c);
                } else if (c >= 'a' && c <= 'z') {
                    p = LETTER_PY[c - 'a'];
                } else if (c >= 'A' && c <= 'Z') {
                    p = LETTER_PY[c - 'A'];
                } else if (c >= '0' && c <= '9') {
                    p = NUM_PY[c - '0'];
                } else {
                    // 空格、括号之类的不进关键词，整条丢弃
                    return null;
                }
                if (p == null || p.isEmpty()) {
                    return null;
                }
                for (String s : p.split(" ")) {
                    if (!s.isEmpty()) {
                        syls.add(s);
                    }
                }
            }
            StringBuilder sb = new StringBuilder();
            int tokens = 0;
            for (String syl : syls) {
                List<String> parts = split(syl);
                if (parts == null) {
                    return null;
                }
                for (String t : parts) {
                    sb.append(t).append(' ');
                    tokens++;
                    // 太长的关键词（十几个音节）几乎不可能命中，还白占活跃路径
                    if (tokens > 14) {
                        return null;
                    }
                }
            }
            String body = sb.toString().trim();
            if (body.isEmpty()) {
                return null;
            }
            return body + " @" + word;
        }

        private List<String> split(String syl) {
            // 整体能对上就整体用：ér、ài、ǎn 这些零声母音节在 tokens 里是一个 token，
            // 硬拆成 é+r 模型就等不到这个音，含「儿」的词会全军覆没
            if (toks.contains(syl)) {
                List<String> r = new ArrayList<>(1);
                r.add(syl);
                return r;
            }
            for (int L = 3; L >= 1; L--) {
                if (syl.length() > L && toks.contains(syl.substring(0, L))
                        && toks.contains(syl.substring(L))) {
                    List<String> r = new ArrayList<>(2);
                    r.add(syl.substring(0, L));
                    r.add(syl.substring(L));
                    return r;
                }
            }
            return null;
        }
    }

    private interface LineSink {
        void onLine(String line);
    }

    private static void writeText(File f, String s) throws Exception {
        java.io.FileOutputStream out = new java.io.FileOutputStream(f);
        try {
            out.write(s.getBytes("UTF-8"));
        } finally {
            out.close();
        }
    }

    private static void readLines(File f, LineSink sink) throws Exception {
        BufferedReader r = new BufferedReader(new InputStreamReader(new FileInputStream(f), "UTF-8"));
        try {
            String line;
            while ((line = r.readLine()) != null) {
                if (!line.trim().isEmpty()) {
                    sink.onLine(line);
                }
            }
        } finally {
            r.close();
        }
    }
}
