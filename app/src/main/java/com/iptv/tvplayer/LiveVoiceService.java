package com.iptv.tvplayer;

import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.os.IBinder;
import android.util.Log;

/**
 * 和盒子上的「夏杰语音」（com.peasun.aispeech）对接的桥。
 *
 * 这台盒子的遥控器语音键由夏杰语音接管：按键 → 夏杰录音识别 → 把识别结果
 * 通过 startService 发给已经登记过的应用。它的约定是：
 *
 * 1) 应用启动时发一个 action=com.peasun.aispeech.action.app.register 的意图，
 *    带上 package_name / api_package / category，告诉它“我能处理哪类指令”；
 * 2) 应用自己声明一个 Service，intent-filter 里写上要接的类别 action
 *    （直播换台就是 com.peasun.aispeech.action.live），夏杰识别完就来 startService，
 *    extras 里 common=search/keyword=频道名 或 common=control/action=next 之类。
 *
 * 于是 App 自己不用录音、也不依赖盒子麦克风，语音换台就能落地。
 */
public class LiveVoiceService extends Service {

    public static final String TAG = "SHARJECK";

    public static final String ACTION_REGISTER = "com.peasun.aispeech.action.app.register";
    public static final String ACTION_REGISTER_REQUIRE = "com.peasun.aispeech.action.app.register.require";
    public static final String ACTION_LIVE = "com.peasun.aispeech.action.live";
    public static final String ACTION_VIDEO = "com.peasun.aispeech.action.video";
    public static final String PKG_SHARJECK = "com.peasun.aispeech";
    /** 夏杰收登记的那个服务，必须显式点名；隐式在 Android 11 上会被包可见性拦掉 */
    public static final String CLS_SHARJECK_OPEN_SERVICE = "com.peasun.aispeech.aiopen.AIOpenService";

    /**
     * 官方文档《夏杰语音接口对接文档(直播)》定义：
     *   SEMANTIC_LIVE = 0x1 << 2  =  0x4
     * 注册时 category 只传这一个值，一次即可。
     *
     * 之前逐位登记 34 个类别是错的：夏杰侧按包名保存类别，后一次登记会覆盖前一次，
     * 最终这个包在「直播」槽位上是空的，所以说话换台时它找不到我们，
     * 转而走搜索技能或打开它自己的界面。
     */
    private static final long SEMANTIC_LIVE = 0x1L << 2; // 0x4

    /** 登记别打太频，30 秒内只发一次 */
    private static long lastRegisterAt = 0L;

    /** 启动时向夏杰语音登记一下，失败也不影响 App 正常用 */
    public static void registerToSharjeck(Context ctx) {
        long now = System.currentTimeMillis();
        if (now - lastRegisterAt < 30000L) {
            return;
        }
        lastRegisterAt = now;
        boolean ok = registerOne(ctx, SEMANTIC_LIVE);
        Log.i(TAG, "向夏杰登记 直播类别(0x" + Long.toHexString(SEMANTIC_LIVE) + ") "
                + (ok ? "已发出" : "失败") + "，pkg=" + ctx.getPackageName());
    }

    private static boolean registerOne(Context ctx, long category) {
        try {
            Intent i = new Intent(ACTION_REGISTER);
            // 关键：显式指定组件。隐式 action 在 Android 11 的包可见性下会 "not found"
            i.setClassName(PKG_SHARJECK, CLS_SHARJECK_OPEN_SERVICE);
            i.putExtra("package_name", ctx.getPackageName());
            i.putExtra("category", category);
            try {
                ctx.startService(i);
            } catch (Throwable t1) {
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    ctx.startForegroundService(i);
                } else {
                    throw t1;
                }
            }
            return true;
        } catch (Throwable t) {
            Log.i(TAG, "类别 " + category + " 登记失败：" + t);
            return false;
        }
    }

    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        // 夏杰是用 startForegroundService 叫我们的，这里必须先挂个前台通知，
        // 否则 5 秒后系统判定「启动前台服务却没 startForeground」，直接干掉整个进程。
        ensureForeground();
        try {
            handle(intent);
        } catch (Throwable t) {
            Log.i(TAG, "处理语音指令出错：" + t);
        }
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                stopForeground(true);
            } else {
                stopForeground(true);
            }
        } catch (Throwable ignored) {
        }
        stopSelf();
        return START_NOT_STICKY;
    }

    /** 挂一个不打扰人的前台通知，纯粹为了满足系统对 startForegroundService 的要求 */
    private void ensureForeground() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) {
            return;
        }
        String id = "live_voice";
        try {
            android.app.NotificationManager nm =
                    (android.app.NotificationManager) getSystemService(NOTIFICATION_SERVICE);
            if (nm != null) {
                android.app.NotificationChannel ch = nm.getNotificationChannel(id);
                if (ch == null) {
                    ch = new android.app.NotificationChannel(id, "语音指令",
                            android.app.NotificationManager.IMPORTANCE_MIN);
                    ch.setShowBadge(false);
                    nm.createNotificationChannel(ch);
                }
            }
            android.app.Notification n = new android.app.Notification.Builder(this, id)
                    .setContentTitle("电视直播")
                    .setContentText("语音指令")
                    .setSmallIcon(android.R.drawable.ic_btn_speak_now)
                    .setPriority(android.app.Notification.PRIORITY_MIN)
                    .build();
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                // targetSdk 34 上必须带 type，否则 startForeground 直接抛异常
                startForeground(1001, n, android.content.pm.ServiceInfo.FOREGROUND_SERVICE_TYPE_SHORT_SERVICE);
            } else {
                startForeground(1001, n);
            }
        } catch (Throwable t) {
            Log.i(TAG, "挂前台通知失败：" + t);
        }
    }

    private void handle(Intent intent) {
        if (intent == null) {
            return;
        }
        // 夏杰会反问「这个类别有没有 app 能处理」，带 category 位，是直播位才应答。
        // 官方 demo 就是按这个判断回答的。
        if (ACTION_REGISTER_REQUIRE.equals(intent.getAction())) {
            Bundle rb = intent.getExtras();
            long cat = rb != null ? rb.getLong("category", -1L) : -1L;
            Log.i(TAG, "夏杰 register.require category=0x" + Long.toHexString(cat));
            if (cat == SEMANTIC_LIVE || (cat & SEMANTIC_LIVE) != 0) {
                lastRegisterAt = 0L; // 这是夏杰主动来问，不算频繁，强制应答一次
                registerToSharjeck(this);
            }
            return;
        }
        Bundle b = intent.getExtras();
        StringBuilder sb = new StringBuilder();
        sb.append("收到指令 action=").append(intent.getAction());
        if (b != null) {
            for (String k : b.keySet()) {
                sb.append(" | ").append(k).append('=').append(b.get(k));
            }
        }
        Log.i(TAG, sb.toString());

        // 不管它给的是哪种写法，把可能是频道名的都捞一遍
        String name = firstNonEmpty(b, "keyword", "name", "channel", "channel_name", "text");
        String cmd = firstNonEmpty(b, "action", "cmd", "control", "command");

        Intent toMain = new Intent(this, MainActivity.class);
        toMain.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_SINGLE_TOP);
        if (name != null) {
            toMain.putExtra("channel", name);
        } else if (cmd != null) {
            toMain.putExtra("cmd", cmd);
        } else {
            return;
        }
        startActivity(toMain);
    }

    private static String firstNonEmpty(Bundle b, String... keys) {
        if (b == null) {
            return null;
        }
        for (String k : keys) {
            String v = b.getString(k);
            if (v != null && !v.trim().isEmpty()) {
                return v.trim();
            }
        }
        return null;
    }
}
