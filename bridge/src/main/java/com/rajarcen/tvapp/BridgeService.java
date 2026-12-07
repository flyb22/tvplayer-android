package com.rajarcen.tvapp;

import android.app.Service;
import android.content.Intent;
import android.os.Bundle;
import android.os.IBinder;
import android.util.Log;

/**
 * 夏杰语音的接住口。
 *
 * 盒子上的夏杰语音识别完会 startService 一个 action=com.peasun.aispeech.ACTION_VOICE_SERVICE
 * 的 Intent，但它的目标包名被固定成 com.rajarcen.tvapp（该包原本不存在，日志里一直是 not found）。
 * 本包就是占住这个包名，接住 Intent，把 extras 原样转给电视直播（com.iptv.tvplayer）。
 */
public class BridgeService extends Service {

    private static final String TAG = "BRIDGE";
    private static final String MAIN_PKG = "com.iptv.tvplayer";
    private static final String MAIN_SVC = "com.iptv.tvplayer.LiveVoiceService";

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        if (intent == null) {
            Log.i(TAG, "onStartCommand intent=null");
            return START_NOT_STICKY;
        }
        Bundle b = intent.getExtras();
        StringBuilder sb = new StringBuilder();
        sb.append("action=").append(intent.getAction());
        if (b != null) {
            for (String k : b.keySet()) {
                Object v = b.get(k);
                sb.append(" | ").append(k).append("=").append(v);
            }
        } else {
            sb.append(" | extras=null");
        }
        Log.i(TAG, "收到：" + sb);

        try {
            Intent fwd = new Intent();
            fwd.setClassName(MAIN_PKG, MAIN_SVC);
            fwd.setAction("com.peasun.aispeech.action.live");
            if (b != null) {
                fwd.putExtras(b);
            }
            if (!fwd.hasExtra("common")) {
                fwd.putExtra("common", "search");
            }
            if (android.os.Build.VERSION.SDK_INT >= 26) {
                // 主 App 的服务是前台服务，后台直接 startService 会被系统拦（BackgroundServiceStartNotAllowed）
                startForegroundService(fwd);
            } else {
                startService(fwd);
            }
            Log.i(TAG, "已转发给主 App：" + fwd.getExtras());
        } catch (Throwable t) {
            Log.i(TAG, "转发失败：" + t);
        }
        return START_NOT_STICKY;
    }

    @Override
    public IBinder onBind(Intent intent) {
        Log.i(TAG, "onBind action=" + (intent == null ? null : intent.getAction()));
        return null;
    }
}
