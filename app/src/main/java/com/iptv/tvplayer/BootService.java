package com.iptv.tvplayer;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.Service;
import android.content.Intent;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;

/**
 * 开机自启真正干活的地方。
 *
 * Android 10 以后广播接收器不能直接 startActivity，
 * ActivityTaskManager 会打 "Abort background activity starts from <uid>" 把它掐掉。
 * 「应用有前台服务」属于系统的豁免情形，所以由广播拉起本服务，挂上前台通知再去拉界面。
 */
public class BootService extends Service {

    private static final String CH = "boot";

    private final Handler h = new Handler(Looper.getMainLooper());

    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        boolean auto = getSharedPreferences("iptv", MODE_PRIVATE)
                .getBoolean("autoBoot", false);
        if (!auto) {
            stopSelf();
            return START_NOT_STICKY;
        }
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                NotificationManager nm = getSystemService(NotificationManager.class);
                if (nm != null) {
                    NotificationChannel c = new NotificationChannel(CH, "开机启动",
                            NotificationManager.IMPORTANCE_MIN);
                    c.setShowBadge(false);
                    c.setSound(null, null);
                    nm.createNotificationChannel(c);
                }
            }
            Notification.Builder b = Build.VERSION.SDK_INT >= Build.VERSION_CODES.O
                    ? new Notification.Builder(this, CH) : new Notification.Builder(this);
            Notification n = b.setContentTitle("正在启动电视直播")
                    .setSmallIcon(android.R.drawable.ic_media_play)
                    .setOngoing(true)
                    .build();
            startForeground(1001, n);
        } catch (Throwable ignored) {
        }
        // 等桌面先铺好：太早拉会被当贝桌面盖回去，开机那几秒系统也在忙
        h.postDelayed(new Runnable() {
            @Override
            public void run() {
                try {
                    if (getSharedPreferences("iptv", MODE_PRIVATE)
                            .getBoolean("autoBoot", false)) {
                        // Android 11 只认「显示在其他应用上层」这条豁免；
                        // 没有这个权限时 startActivity 一定会被 ActivityTaskManager 掐掉，
                        // 与其白试不如把原因写进日志，界面上也会提示去开
                        if (!android.provider.Settings.canDrawOverlays(BootService.this)) {
                            android.util.Log.i("PLAY", "开机自启：缺「显示在其他应用上层」权限，跳过拉起界面");
                        } else {
                            Intent i = new Intent(BootService.this, MainActivity.class);
                            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                            startActivity(i);
                            android.util.Log.i("PLAY", "开机自启：已拉起界面");
                        }
                    }
                } catch (Throwable ignored) {
                }
                // 给界面几秒接管前台，再撤掉通知退出，别留个常驻通知碍眼
                h.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            stopForeground(true);
                        } catch (Throwable ignored) {
                        }
                        stopSelf();
                    }
                }, 8000);
            }
        }, 3000);
        return START_NOT_STICKY;
    }
}
