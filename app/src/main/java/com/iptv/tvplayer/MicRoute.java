package com.iptv.tvplayer;

import android.content.Context;
import android.media.AudioDeviceInfo;
import android.media.AudioFormat;
import android.media.AudioManager;
import android.media.AudioRecord;
import android.media.MediaRecorder;
import android.util.Log;

/**
 * 麦克风自动选路。
 * <p>
 * 这台盒子（W152D）暴露 5 个输入设备，默认路由经常落到
 * TYPE_REMOTE_SUBMIX（虚拟混音，录的是"正在播放的声音"，永远静音）
 * 或者那个几乎没信号的 back 麦上，于是表现为"能录但全是底噪"。
 * <p>
 * 实测唯一能出声的是 type=17 那个（峰值 14000+），而它并不是"USB 麦"，
 * 所以不能用类型硬编码，得靠「挨个试录 200ms 比电平」来挑。
 * 结果缓存 60 秒，避免每次说话都重新探测。
 */
public class MicRoute {

    private static final String TAG = "MICROUTE";

    private static AudioDeviceInfo sBest;
    private static String sBestKey;
    private static long sStamp;
    private static final long TTL_MS = 600_000L;
    /** 总开关，对应界面上的「自动选麦」 */
    private static boolean sEnabled = true;

    public static void setEnabled(boolean on) {
        sEnabled = on;
        if (!on) {
            sBest = null;
            sStamp = 0;
        }
    }

    public static boolean isEnabled() {
        return sEnabled;
    }

    public static synchronized void reset() {
        sBest = null;
        sStamp = 0;
    }

    /** 取当前最佳输入设备（可能为 null，表示没得选，用系统默认） */
    public static synchronized AudioDeviceInfo best(Context ctx) {
        if (!sEnabled) {
            return null;
        }
        if (sBest != null && System.currentTimeMillis() - sStamp < TTL_MS) {
            return sBest;
        }
        AudioManager am = (AudioManager) ctx.getSystemService(Context.AUDIO_SERVICE);
        if (am == null) {
            return null;
        }
        AudioDeviceInfo best = null;
        int bestRms = -1;
        StringBuilder sb = new StringBuilder();
        for (AudioDeviceInfo di : am.getDevices(AudioManager.GET_DEVICES_INPUTS)) {
            int t = di.getType();
            // 虚拟混音设备只能录"播放声"，排除
            if (t == AudioDeviceInfo.TYPE_REMOTE_SUBMIX) {
                continue;
            }
            if (!di.isSource()) {
                continue;
            }
            int rms = probe(di, 200);
            sb.append("[").append(di.getId()).append(" t=").append(t)
                    .append(" ").append(di.getAddress()).append("=").append(rms).append("] ");
            if (rms > bestRms) {
                bestRms = rms;
                best = di;
            }
        }
        Log.i(TAG, "选麦探测 " + sb);
        if (best != null && bestRms > 0) {
            Log.i(TAG, "选中 id=" + best.getId() + " type=" + best.getType()
                    + " addr=" + best.getAddress() + " 电平=" + bestRms);
            sBest = best;
            sBestKey = best.getType() + "/" + best.getAddress();
            sStamp = System.currentTimeMillis();
            return best;
        }
        Log.i(TAG, "没有可用麦，回落系统默认");
        sBest = null;
        return null;
    }

    /** 把选好的设备绑到已经建好的 AudioRecord 上 */
    public static boolean apply(AudioRecord ar, Context ctx) {
        AudioDeviceInfo d = best(ctx);
        if (d == null) {
            return false;
        }
        try {
            boolean ok = ar.setPreferredDevice(d);
            Log.i(TAG, "绑定 " + d.getAddress() + " = " + ok);
            return ok;
        } catch (Throwable t) {
            Log.i(TAG, "绑定失败 " + t);
            return false;
        }
    }

    /** 顺带判断一下当前是不是"有活麦"，用来决定能不能长时间录 */
    public static boolean hasLiveMic(Context ctx) {
        return best(ctx) != null;
    }

    private static int probe(AudioDeviceInfo di, int ms) {
        int sr = 16000;
        int min = AudioRecord.getMinBufferSize(sr,
                AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT);
        int buf = Math.max(min, sr / 4);
        AudioRecord ar = null;
        try {
            ar = new AudioRecord(MediaRecorder.AudioSource.MIC, sr,
                    AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT, buf);
            if (ar.getState() != AudioRecord.STATE_INITIALIZED) {
                return -1;
            }
            if (!ar.setPreferredDevice(di)) {
                return -1;
            }
            ar.startRecording();
            short[] b = new short[sr / 20];
            long end = System.currentTimeMillis() + ms;
            int peak = 0;
            while (System.currentTimeMillis() < end) {
                int n = ar.read(b, 0, b.length);
                if (n > 0) {
                    for (int i = 0; i < n; i++) {
                        int a = b[i] < 0 ? -b[i] : b[i];
                        if (a > peak) {
                            peak = a;
                        }
                    }
                }
            }
            return peak;
        } catch (Throwable t) {
            return -1;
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
}
