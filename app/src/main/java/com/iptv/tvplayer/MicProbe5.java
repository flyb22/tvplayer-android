package com.iptv.tvplayer;

import android.content.Context;
import android.media.AudioDeviceInfo;
import android.media.AudioFormat;
import android.media.AudioManager;
import android.media.AudioRecord;
import android.media.AudioTrack;
import android.media.MediaRecorder;
import android.util.Log;

/**
 * 录音路由对拍探针（第五版）。
 * <p>
 * 前四版都栽在「只有前 2 秒有数据、全程底噪 3~20」。
 * 这次怀疑根因是：盒子有 5 个输入设备，其中 type=25 是 REMOTE_SUBMIX（虚拟混音，
 * 录的是播放声而不是麦克风），默认路由很可能落在它身上；真麦克风是 type=15 的
 * BUILTIN_MIC（id 15 top / id 10 back）。
 * <p>
 * 做法：挨个输入设备 × (16000 / 48000)，显式 setPreferredDevice 后录 2 秒，
 * 打印峰值和 RMS；同时把音乐音量拉起来并播 2kHz 正弦做自激，看能不能拾到。
 * 有哪一个设备幅度明显高起来，就是正确的那一个。
 */
public class MicProbe5 {

    private static final String TAG = "MICPROBE5";
    private static final int MS = 2000;
    private static final StringBuilder SB = new StringBuilder();

    /** 同时写进文件，免得 logcat 缓冲被冲掉丢掉关键几行 */
    private static void out(String s) {
        Log.i(TAG, s);
        synchronized (SB) {
            SB.append(s).append('\n');
        }
    }

    private static void flush(Context ctx) {
        try {
            java.io.File f = new java.io.File(ctx.getExternalFilesDir(null), "micprobe5.txt");
            java.io.FileOutputStream fos = new java.io.FileOutputStream(f, false);
            fos.write(SB.toString().getBytes("UTF-8"));
            fos.close();
            Log.i(TAG, "结果已写 " + f.getAbsolutePath());
        } catch (Throwable t) {
            Log.e(TAG, "写文件失败 " + t);
        }
    }

    public static void run(final Context ctx) {
        new Thread(() -> {
            try {
                doRun(ctx);
            } catch (Throwable t) {
                Log.e(TAG, "崩了 " + t);
            }
        }, "micprobe5").start();
    }

    private static void doRun(Context ctx) {
        AudioManager am = (AudioManager) ctx.getSystemService(Context.AUDIO_SERVICE);
        // 音量全是 0，先拉起来
        try {
            int max = am.getStreamMaxVolume(3);
            am.setStreamVolume(3, Math.max(1, max * 2 / 3), 0);
            out("音乐音量拉到 " + am.getStreamVolume(3) + "/" + max);
        } catch (Throwable t) {
            Log.e(TAG, "调音量失败 " + t);
        }

        AudioDeviceInfo[] ins = am.getDevices(AudioManager.GET_DEVICES_INPUTS);
        out("开始对拍，输入设备 " + ins.length + " 个");
        for (AudioDeviceInfo d : ins) {
            out("设备 id=" + d.getId() + " type=" + d.getType() + " addr=" + d.getAddress()
                    + " name=" + d.getProductName());
        }

        // 先跑一遍纯底噪（不播声）
        for (AudioDeviceInfo d : ins) {
            for (int sr : new int[]{16000, 48000}) {
                probe(d, sr, false);
            }
        }

        // 再播 2kHz 单音自激，测能否拾到
        out("===== 开始自激（播 2kHz）=====");
        Thread t = new Thread(() -> beep(12000), "beep");
        t.start();
        try {
            Thread.sleep(400);
        } catch (InterruptedException ignored) {
        }
        for (AudioDeviceInfo d : ins) {
            // 自激只测可能是真麦的（内置麦 / usb 类 / 混音），两种采样率都测
            if (d.getType() == 15 || d.getType() == 17 || d.getType() == 25) {
                probe(d, 16000, true);
                probe(d, 48000, true);
            }
        }
        try {
            t.join();
        } catch (InterruptedException ignored) {
        }
        out("===== 对拍结束 =====");
        flush(ctx);
    }

    private static class AudioDeviceManagerType {
        static final int BUILTIN_MIC = 15;
    }

    private static void probe(AudioDeviceInfo d, int sr, boolean beeped) {
        int min = AudioRecord.getMinBufferSize(sr, AudioFormat.CHANNEL_IN_MONO,
                AudioFormat.ENCODING_PCM_16BIT);
        int buf = Math.max(min * 2, sr); // 半秒缓冲
        AudioRecord ar = null;
        try {
            ar = new AudioRecord(MediaRecorder.AudioSource.MIC, sr,
                    AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT, buf);
            if (ar.getState() != AudioRecord.STATE_INITIALIZED) {
                out("[" + d.getId() + "/" + sr + (beeped ? "/beep" : "") + "] 初始化失败");
                return;
            }
            boolean ok = ar.setPreferredDevice(d);
            ar.startRecording();
            short[] b = new short[sr / 10];
            long end = System.currentTimeMillis() + MS;
            int peak = 0;
            double sum = 0;
            long n = 0;
            int reads = 0;
            while (System.currentTimeMillis() < end) {
                int r = ar.read(b, 0, b.length);
                if (r > 0) {
                    reads++;
                    for (int i = 0; i < r; i++) {
                        int v = Math.abs(b[i]);
                        if (v > peak) peak = v;
                        sum += (double) b[i] * b[i];
                        n++;
                    }
                }
            }
            int rms = n == 0 ? 0 : (int) Math.sqrt(sum / n);
            out("[" + d.getId() + " type=" + d.getType() + " " + d.getAddress()
                    + " sr=" + sr + (beeped ? " 播声" : " 静默") + "]"
                    + " preferred=" + ok + " read次数=" + reads
                    + " 峰值=" + peak + " RMS=" + rms);
        } catch (Throwable t) {
            Log.e(TAG, "[" + d.getId() + "/" + sr + "] 异常 " + t);
        } finally {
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
        }
    }

    private static void beep(int ms) {
        AudioTrack t = null;
        try {
            int sr = 48000;
            int n = sr * ms / 1000;
            short[] pcm = new short[n];
            for (int i = 0; i < n; i++) {
                pcm[i] = (short) (Math.sin(2 * Math.PI * 2000.0 * i / sr) * 12000);
            }
            t = new AudioTrack.Builder()
                    .setAudioFormat(new AudioFormat.Builder()
                            .setSampleRate(sr)
                            .setChannelMask(AudioFormat.CHANNEL_OUT_STEREO)
                            .setEncoding(AudioFormat.ENCODING_PCM_16BIT)
                            .build())
                    .setBufferSizeInBytes(n * 4)
                    .setTransferMode(AudioTrack.MODE_STATIC)
                    .build();
            t.write(pcm, 0, n);
            t.play();
            Log.i(TAG, "自激播放中 " + ms + "ms");
            Thread.sleep(ms);
        } catch (Throwable e) {
            Log.e(TAG, "播放失败 " + e);
        } finally {
            if (t != null) {
                try {
                    t.stop();
                    t.release();
                } catch (Throwable ignored) {
                }
            }
        }
    }
}
