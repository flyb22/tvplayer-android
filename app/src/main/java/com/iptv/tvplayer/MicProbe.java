package com.iptv.tvplayer;

import android.content.Context;
import android.media.AudioDeviceInfo;
import android.media.AudioFormat;
import android.media.AudioManager;
import android.media.AudioRecord;
import android.media.MediaRecorder;
import android.util.Log;

/**
 * 麦克风通路自检：把各种 AudioSource 挨个录一遍，打印电平峰值，
 * 用来判断这台盒子上到底哪条采集通路是真的有信号。
 */
public class MicProbe {
    private static final String TAG = "MICPROBE";
    private static final int SR = 16000;
    private static final int BUF = 1600;   // 100ms @16k

    public static void run(final Context ctx) {
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    AudioManager am = (AudioManager) ctx.getSystemService(Context.AUDIO_SERVICE);
                    AudioDeviceInfo[] devs = am.getDevices(AudioManager.GET_DEVICES_INPUTS);
                    Log.i(TAG, "输入设备共 " + devs.length + " 个");
                    for (AudioDeviceInfo di : devs) {
                        Log.i(TAG, "  type=" + di.getType() + " id=" + di.getId()
                                + " name=" + di.getProductName());
                    }
                    Log.i(TAG, "当前 mode=" + am.getMode()
                            + " 麦克风静音=" + am.isMicrophoneMute()
                            + " scoOn=" + am.isBluetoothScoOn());
                } catch (Throwable t) {
                    Log.i(TAG, "设备枚举失败 " + t);
                }

                // 0=DEFAULT 1=MIC 5=CAMCORDER 6=VOICE_RECOGNITION
                // 7=VOICE_COMMUNICATION 9=UNPROCESSED 10=VOICE_PERFORMANCE
                // 先用普通模式录 8 秒看断流点
                Log.i(TAG, "---- 普通模式 8 秒 ----");
                probe(1, 8000);

                // 切通话模式：多数电视盒子只在通话态才让麦克风常开
                try {
                    AudioManager am2 = (AudioManager) ctx.getSystemService(Context.AUDIO_SERVICE);
                    am2.setMode(AudioManager.MODE_IN_COMMUNICATION);
                    Log.i(TAG, "已切 MODE_IN_COMMUNICATION，当前 mode=" + am2.getMode());
                } catch (Throwable t) {
                    Log.i(TAG, "切通话模式失败 " + t);
                }
                Log.i(TAG, "---- 通话模式 MIC 源 12 秒 ----");
                probe(1, 12000);
                Log.i(TAG, "---- 通话模式 VOICE_COMMUNICATION 源 12 秒 ----");
                probe(7, 12000);

                try {
                    AudioManager am3 = (AudioManager) ctx.getSystemService(Context.AUDIO_SERVICE);
                    am3.setMode(AudioManager.MODE_NORMAL);
                } catch (Throwable ignored) {
                }
                Log.i(TAG, "==== probe 结束 ====");
            }
        }, "micprobe").start();
    }

    /** 边用扬声器最大音量播一段人声，边录音：连自己的喇叭都收不到，就是麦克风废了 */
    public static void runWithPlayback(final Context ctx, final java.io.File wav, final int ms) {
        new Thread(new Runnable() {
            @Override
            public void run() {
                android.media.MediaPlayer mp = null;
                try {
                    AudioManager am = (AudioManager) ctx.getSystemService(Context.AUDIO_SERVICE);
                    am.setStreamMute(AudioManager.STREAM_MUSIC, false);
                    int max = am.getStreamMaxVolume(AudioManager.STREAM_MUSIC);
                    am.setStreamVolume(AudioManager.STREAM_MUSIC, max, 0);
                    Log.i(TAG, "扬声器音量已设为 " + max + "/" + max
                            + " 文件=" + wav.getName() + " 存在=" + wav.exists());

                    mp = new android.media.MediaPlayer();
                    mp.setAudioStreamType(AudioManager.STREAM_MUSIC);
                    mp.setDataSource(wav.getAbsolutePath());
                    mp.prepare();
                    mp.setVolume(1f, 1f);
                    mp.setLooping(true);
                    mp.start();
                    Thread.sleep(400);
                    Log.i(TAG, "开始播放+录音（" + (ms / 1000) + " 秒）");
                    probe(MediaRecorder.AudioSource.MIC, ms);
                    Log.i(TAG, "播放+录音结束");
                } catch (Throwable t) {
                    Log.i(TAG, "播放测试异常 " + t);
                } finally {
                    if (mp != null) {
                        try {
                            mp.stop();
                        } catch (Throwable ignored) {
                        }
                        try {
                            mp.release();
                        } catch (Throwable ignored) {
                        }
                    }
                }
            }
        }, "playtest").start();
    }

    /** 绕行方案四：两个 AudioRecord 错开 1 秒启动，看能否互补接上 */
    public static void runDual(final Context ctx) {
        final long base = System.currentTimeMillis();
        for (int i = 0; i < 2; i++) {
            final int idx = i;
            new Thread(new Runnable() {
                @Override
                public void run() {
                    try {
                        Thread.sleep(idx * 1000L);
                        AudioRecord r = new AudioRecord(MediaRecorder.AudioSource.MIC, SR,
                                AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT, BUF * 4);
                        if (r.getState() != AudioRecord.STATE_INITIALIZED) {
                            Log.i(TAG, "实例" + idx + " 初始化失败");
                            r.release();
                            return;
                        }
                        r.startRecording();
                        Log.i(TAG, "实例" + idx + " 启动于 " + (System.currentTimeMillis() - base) + "ms");
                        short[] b = new short[BUF];
                        long t0 = System.currentTimeMillis();
                        int secPeak = 0;
                        long secT0 = t0;
                        while (System.currentTimeMillis() - t0 < 5000) {
                            int n = r.read(b, 0, b.length);
                            if (n <= 0) {
                                break;
                            }
                            long s = 0;
                            for (int j = 0; j < n; j++) {
                                s += (long) b[j] * b[j];
                            }
                            int p = (int) (Math.sqrt(s / (double) n) / 32768.0 * 10000);
                            if (p > secPeak) {
                                secPeak = p;
                            }
                            long now = System.currentTimeMillis();
                            if (now - secT0 >= 1000) {
                                Log.i(TAG, "实例" + idx + " @" + (now - base) + "ms 峰值=" + secPeak);
                                secPeak = 0;
                                secT0 = now;
                            }
                        }
                        r.stop();
                        r.release();
                    } catch (Throwable t) {
                        Log.i(TAG, "实例" + idx + " 异常 " + t);
                    }
                }
            }, "dual" + i).start();
        }
    }

    /** 绕行方案三：边录边写一路静音，吊住音频会话，看麦克风会不会一直供数 */
    public static void runKeepAlive(final Context ctx) {
        android.media.AudioTrack at = null;
        try {
            int minBuf = android.media.AudioTrack.getMinBufferSize(16000,
                    AudioFormat.CHANNEL_OUT_MONO, AudioFormat.ENCODING_PCM_16BIT);
            at = new android.media.AudioTrack(AudioManager.STREAM_MUSIC, 16000,
                    AudioFormat.CHANNEL_OUT_MONO, AudioFormat.ENCODING_PCM_16BIT,
                    Math.max(minBuf, 6400), android.media.AudioTrack.MODE_STREAM);
            at.play();
            Log.i(TAG, "静音 AudioTrack 已启动，吊住会话");
            final android.media.AudioTrack feeder = at;
            Thread t = new Thread(new Runnable() {
                @Override
                public void run() {
                    short[] zeros = new short[1600];
                    while (!Thread.currentThread().isInterrupted()) {
                        try {
                            feeder.write(zeros, 0, zeros.length);
                        } catch (Throwable e) {
                            break;
                        }
                    }
                }
            }, "keepalive");
            t.setDaemon(true);
            t.start();
            probe(MediaRecorder.AudioSource.MIC, 10000);
            t.interrupt();
        } catch (Throwable e) {
            Log.i(TAG, "静音吊住异常 " + e);
        } finally {
            if (at != null) {
                try {
                    at.stop();
                    at.release();
                } catch (Throwable ignored) {
                }
            }
            Log.i(TAG, "==== 吊住测试结束 ====");
        }
    }

    /** 绕行方案一：每 2 秒重建一次 AudioRecord，看能不能持续拿到数据（同步阻塞） */
    public static void runRestart(final Context ctx) {
        for (int round = 1; round <= 5; round++) {
            Log.i(TAG, "---- 第 " + round + " 次重建，录 2 秒 ----");
            probe(MediaRecorder.AudioSource.MIC, 2000);
        }
        Log.i(TAG, "==== 重建测试结束 ====");
    }

    /** 绕行方案二：用 MediaRecorder 走另一条 HAL 通路，每秒读一次最大幅度（同步阻塞） */
    public static void runMediaRecorder(final Context ctx, final int seconds) {
        android.media.MediaRecorder mr = null;
        try {
            java.io.File out = new java.io.File(ctx.getCacheDir(), "probe.amr");
            if (out.exists()) {
                out.delete();
            }
            mr = new android.media.MediaRecorder();
            mr.setAudioSource(MediaRecorder.AudioSource.MIC);
            mr.setOutputFormat(android.media.MediaRecorder.OutputFormat.THREE_GPP);
            mr.setAudioEncoder(android.media.MediaRecorder.AudioEncoder.AMR_NB);
            mr.setOutputFile(out.getAbsolutePath());
            mr.prepare();
            mr.start();
            Log.i(TAG, "MediaRecorder 开始，共 " + seconds + " 秒");
            for (int i = 0; i < seconds; i++) {
                Thread.sleep(1000);
                int amp = mr.getMaxAmplitude();
                Log.i(TAG, "  " + (i + 1) + "s 幅度=" + amp + (amp > 200 ? "  <有声音>" : ""));
            }
            mr.stop();
            mr.release();
            mr = null;
            Log.i(TAG, "MediaRecorder 结束，文件=" + out.length() + " 字节");
        } catch (Throwable t) {
            Log.i(TAG, "MediaRecorder 异常 " + t);
            if (mr != null) {
                try {
                    mr.release();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    private static void probe(int src, int ms) {        AudioRecord ar = null;
        try {
            ar = new AudioRecord(src, SR, AudioFormat.CHANNEL_IN_MONO,
                    AudioFormat.ENCODING_PCM_16BIT, BUF * 4);
            if (ar.getState() != AudioRecord.STATE_INITIALIZED) {
                Log.i(TAG, "src=" + src + " 初始化失败");
                ar.release();
                return;
            }
            short[] b = new short[BUF];
            ar.startRecording();
            long t0 = System.currentTimeMillis();
            int peak = 0;
            long sumSq = 0;
            long cnt = 0;
            int secPeak = 0;
            long secT0 = t0;
            while (System.currentTimeMillis() - t0 < ms) {
                int n = ar.read(b, 0, b.length);
                if (n <= 0) {
                    Log.i(TAG, "src=" + src + " read 返回 " + n + "，采集中断");
                    break;
                }
                long s = 0;
                for (int i = 0; i < n; i++) {
                    s += (long) b[i] * b[i];
                }
                sumSq += s;
                cnt += n;
                double rms = Math.sqrt(s / (double) n) / 32768.0;
                int p = (int) (rms * 10000);
                if (p > peak) {
                    peak = p;
                }
                if (p > secPeak) {
                    secPeak = p;
                }
                long now = System.currentTimeMillis();
                if (now - secT0 >= 1000) {
                    Log.i(TAG, "  " + ((now - t0) / 1000) + "s 该秒峰值=" + secPeak);
                    secPeak = 0;
                    secT0 = now;
                }
            }
            try {
                ar.stop();
            } catch (Throwable ignored) {
            }
            ar.release();
            double avg = cnt > 0 ? Math.sqrt(sumSq / (double) cnt) / 32768.0 : 0;
            Log.i(TAG, "src=" + src + " 峰值=" + peak + " 均值=" + (int) (avg * 10000)
                    + (peak < 20 ? "  <无信号>" : "  <有信号>"));
        } catch (Throwable t) {
            Log.i(TAG, "src=" + src + " 异常 " + t);
            if (ar != null) {
                try {
                    ar.release();
                } catch (Throwable ignored) {
                }
            }
        }
    }
}
