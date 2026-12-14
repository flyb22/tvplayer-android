package com.doubao.usbprobe;

import android.app.Notification;
import android.app.Service;
import android.content.Intent;
import android.os.IBinder;

/** Minimal foreground service whose only job is to keep the process alive while
 *  MainActivity sits in the background holding the USB voice-key connection. */
public class KeepService extends Service {

    @Override
    public IBinder onBind(Intent intent) { return null; }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        Notification.Builder b = new Notification.Builder(this)
                .setContentTitle("语音遥控")
                .setContentText("按键监听运行中")
                .setSmallIcon(android.R.drawable.ic_btn_speak_now)
                .setOngoing(true);
        startForeground(1001, b.build());
        return START_STICKY;
    }
}
