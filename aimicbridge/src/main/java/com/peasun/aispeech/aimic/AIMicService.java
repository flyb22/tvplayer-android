package com.peasun.aispeech.aimic;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.Service;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.ServiceInfo;
import android.media.AudioManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;

/**
 * 包名占位 + 语音按键桥。
 *
 * 一、为什么要占这个包名
 * 盒子的 Cmremote（系统预装的「语音遥控器助手」）按语音键时，会显式拉起
 *   com.peasun.aispeechgl/com.peasun.aispeech.aimic.AIMicService
 * 盒子上没有国际版（aispeechgl），只有大陆版（com.peasun.aispeech），
 * 因此系统一直报 "not found"，按键事件没有接收方。本服务用同名包名 + 同名组件占住这个坑，
 * 再把 asr.aimic.voice.keydown / keyup 原样转给大陆版夏杰。
 *
 * 二、为什么要压音量
 * 这颗遥控器只上报「按下 / 抬起」两个字符串，不含任何音频；真正收音的是盒子内置麦。
 * 盒子通常就摆在电视旁边，电视伴音会被一起录进去，识别结果经常变成电视里正在播的台词。
 * 所以在按下语音键期间把媒体音量临时压低、钥匙抬起后恢复，能让收音里只剩人声。
 * 这个行为可以通过广播 com.peasun.aispeechgl.action.SET_DUCK 开关。
 */
public class AIMicService extends Service {

    private static final String TAG = "AIMICBRIDGE";
    private static final String TARGET_PKG = "com.peasun.aispeech";
    private static final String TARGET_CLS = "com.peasun.aispeech.aimic.AIMicService";

    private static final String ACT_KEYDOWN = "asr.aimic.voice.keydown";
    private static final String ACT_KEYUP = "asr.aimic.voice.keyup";

    /** 外部开关：广播 action，extra "on" = boolean */
    public static final String ACTION_SET_DUCK = "com.peasun.aispeechgl.action.SET_DUCK";
    /** 桥总开关：关掉后不再转发按键，等于让语音键回到「没人接」的状态 */
    public static final String ACTION_SET_ENABLED = "com.peasun.aispeechgl.action.SET_ENABLED";

    private AudioManager am;
    private final Handler main = new Handler(Looper.getMainLooper());
    private int savedMusicVol = -1;
    private boolean ducking = false;
    private long lastKeyAt = 0L;

    /** 压低到原音量的百分比，1 = 1%，太低会听不见反馈音，这里取 12% */
    private static final int DUCK_PERCENT = 45;
    /** 钥匙抬起后延迟恢复，给夏杰留一点尾巴 */
    private static final long RESTORE_DELAY_MS = 1500L;

    private boolean duckEnabled = true;
    private boolean bridgeEnabled = true;

    private final BroadcastReceiver prefsReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            if (intent == null) {
                return;
            }
            if (ACTION_SET_DUCK.equals(intent.getAction())) {
                duckEnabled = intent.getBooleanExtra("on", true);
                Log.i(TAG, "压低电视声开关 -> " + duckEnabled);
                if (!duckEnabled) {
                    restoreVolume();
                }
                return;
            }
            if (ACTION_SET_ENABLED.equals(intent.getAction())) {
                bridgeEnabled = intent.getBooleanExtra("on", true);
                getSharedPreferences(PREF, MODE_PRIVATE).edit()
                        .putBoolean("bridgeEnabled", bridgeEnabled).apply();
                Log.i(TAG, "桥总开关 -> " + bridgeEnabled);
                if (!bridgeEnabled) {
                    restoreVolume();
                }
            }
        }
    };

    private static final String PREF = "aimic_bridge";

    @Override
    public void onCreate() {
        super.onCreate();
        am = (AudioManager) getSystemService(Context.AUDIO_SERVICE);
        bridgeEnabled = getSharedPreferences(PREF, MODE_PRIVATE).getBoolean("bridgeEnabled", true);
        try {
            IntentFilter f = new IntentFilter();
            f.addAction(ACTION_SET_DUCK);
            f.addAction(ACTION_SET_ENABLED);
            registerReceiver(prefsReceiver, f);
        } catch (Throwable t) {
            Log.i(TAG, "注册开关广播失败：" + t);
        }
        Log.i(TAG, "onCreate 由 Cmremote 拉起，准备接管，bridgeEnabled=" + bridgeEnabled);
        ensureForeground();
    }

    @Override
    public IBinder onBind(Intent intent) {
        dump("onBind", intent);
        return null;
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        ensureForeground();
        dump("onStartCommand", intent);
        // 主 App 会用显式 startService 的方式送开关状态过来，这条最可靠
        if (intent != null && intent.hasExtra("bridge_enabled")) {
            boolean on = intent.getBooleanExtra("bridge_enabled", true);
            if (on != bridgeEnabled) {
                bridgeEnabled = on;
                getSharedPreferences(PREF, MODE_PRIVATE).edit()
                        .putBoolean("bridgeEnabled", on).apply();
                Log.i(TAG, "主程序下发开关 -> " + on);
                if (!on) {
                    restoreVolume();
                }
            }
            return START_STICKY;
        }
        String cmd = actionOf(intent);
        if (!bridgeEnabled) {
            // 总开关关掉：按键原样吞掉，不压音量也不转发，相当于这个坑重新空着
            Log.i(TAG, "桥已停用，忽略 " + cmd);
            return START_STICKY;
        }
        if (ACT_KEYDOWN.equals(cmd)) {
            lastKeyAt = System.currentTimeMillis();
            duckVolume();
        }
        boolean ok = forward(intent);
        Log.i(TAG, "转发给大陆版夏杰：" + (ok ? "成功" : "失败"));
        if (ACT_KEYUP.equals(cmd)) {
            scheduleRestore();
        }
        return START_STICKY;
    }

    private String actionOf(Intent i) {
        if (i == null) {
            return null;
        }
        Bundle b = i.getExtras();
        if (b == null) {
            return null;
        }
        String v = b.getString("asr.aimic.action");
        return v != null ? v : b.getString("action");
    }

    private void dump(String where, Intent intent) {
        if (intent == null) {
            Log.i(TAG, where + " intent=null");
            return;
        }
        StringBuilder sb = new StringBuilder();
        sb.append(where).append(" action=").append(intent.getAction())
                .append(" flags=0x").append(Integer.toHexString(intent.getFlags()))
                .append(" extraKeys=");
        Bundle b = intent.getExtras();
        if (b == null) {
            sb.append("null");
        } else {
            for (String k : b.keySet()) {
                Object v;
                try {
                    v = b.get(k);
                } catch (Throwable t) {
                    v = "<读不出:" + t + ">";
                }
                sb.append("\n    ").append(k).append(" = ").append(v)
                        .append("  [").append(v == null ? "null" : v.getClass().getSimpleName()).append("]");
            }
        }
        Log.i(TAG, sb.toString());
    }

    // ---------------- 音量闪避 ----------------

    private void duckVolume() {
        if (!duckEnabled || am == null) {
            return;
        }
        try {
            // 系统里可能还留着「语音助手专用流」，统一压 STREAM_MUSIC
            int max = am.getStreamMaxVolume(AudioManager.STREAM_MUSIC);
            if (max <= 0) {
                return;
            }
            if (!ducking) {
                savedMusicVol = am.getStreamVolume(AudioManager.STREAM_MUSIC);
            }
            int target = Math.max(0, Math.round(max * DUCK_PERCENT / 100f));
            // 只在「压低」这个方向生效：原音量本来就比目标低时不要再抬上去
            target = Math.min(target, savedMusicVol);
            am.setStreamVolume(AudioManager.STREAM_MUSIC, target, 0);
            ducking = true;
            // 兜底：万一 keyup 事件丢了或被强杀，20 秒后也要把音量还回去
            main.removeCallbacks(restoreTask);
            main.postDelayed(restoreTask, 20000L);
            Log.i(TAG, "压低电视声: " + savedMusicVol + " -> " + target + " (max=" + max + ")");
            // 通知电视直播 App 把自己的播放器音量也降到 0，从声源上掐掉电视伴音
            sendDuckBroadcast(true);
        } catch (Throwable t) {
            Log.i(TAG, "压低音量失败：" + t);
        }
    }

    private void scheduleRestore() {
        main.removeCallbacks(restoreTask);
        main.postDelayed(restoreTask, RESTORE_DELAY_MS);
    }

    /** 告诉电视直播 App：现在要闪避电视声了 / 可以恢复了 */
    private void sendDuckBroadcast(boolean on) {
        try {
            Intent b = new Intent("com.iptv.tvplayer.action.DUCK");
            b.putExtra("on", on);
            sendBroadcast(b);
            Log.i(TAG, "发闪避广播 on=" + on);
        } catch (Throwable t) {
            Log.i(TAG, "发闪避广播失败：" + t);
        }
    }

    private final Runnable restoreTask = new Runnable() {
        @Override
        public void run() {
            restoreVolume();
        }
    };

    private void restoreVolume() {
        if (!ducking || am == null || savedMusicVol < 0) {
            return;
        }
        try {
            am.setStreamVolume(AudioManager.STREAM_MUSIC, savedMusicVol, 0);
            Log.i(TAG, "恢复电视声: " + savedMusicVol);
            sendDuckBroadcast(false);
        } catch (Throwable t) {
            Log.i(TAG, "恢复音量失败：" + t);
        }
        ducking = false;
        savedMusicVol = -1;
    }

    // ---------------- 转发 ----------------

    private boolean forward(Intent src) {
        if (src == null) {
            return false;
        }
        try {
            Intent fwd = new Intent();
            fwd.setClassName(TARGET_PKG, TARGET_CLS);
            if (src.getAction() != null) {
                fwd.setAction(src.getAction());
            }
            Bundle b = src.getExtras();
            if (b != null) {
                fwd.putExtras(b);
            }
            fwd.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                startForegroundService(fwd);
            } else {
                startService(fwd);
            }
            return true;
        } catch (Throwable t) {
            Log.i(TAG, "转发异常：" + t);
            return false;
        }
    }

    @Override
    public void onDestroy() {
        restoreVolume();
        try {
            unregisterReceiver(prefsReceiver);
        } catch (Throwable ignored) {
        }
        super.onDestroy();
    }

    private void ensureForeground() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) {
            return;
        }
        try {
            String id = "aimic_bridge";
            NotificationManager nm = (NotificationManager) getSystemService(NOTIFICATION_SERVICE);
            if (nm != null && nm.getNotificationChannel(id) == null) {
                NotificationChannel ch = new NotificationChannel(id, "语音麦克风桥",
                        NotificationManager.IMPORTANCE_MIN);
                ch.setShowBadge(false);
                nm.createNotificationChannel(ch);
            }
            Notification n = new Notification.Builder(this, id)
                    .setContentTitle("语音麦桥")
                    .setSmallIcon(android.R.drawable.ic_btn_speak_now)
                    .setPriority(Notification.PRIORITY_MIN)
                    .build();
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                startForeground(2001, n, ServiceInfo.FOREGROUND_SERVICE_TYPE_MICROPHONE);
            } else {
                startForeground(2001, n);
            }
        } catch (Throwable t) {
            Log.i(TAG, "挂前台失败：" + t);
        }
    }
}

