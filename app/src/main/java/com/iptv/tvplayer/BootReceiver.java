package com.iptv.tvplayer;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

/** 开机自启，只在偏好设置里打开后才生效 */
public class BootReceiver extends BroadcastReceiver {

    @Override
    public void onReceive(Context context, Intent intent) {
        if (intent == null || intent.getAction() == null) {
            return;
        }
        if (!Intent.ACTION_BOOT_COMPLETED.equals(intent.getAction())) {
            return;
        }
        boolean auto = context.getSharedPreferences("iptv", Context.MODE_PRIVATE)
                .getBoolean("autoBoot", false);
        if (!auto) {
            return;
        }
        try {
            Intent i = new Intent(context, BootService.class);
            // 广播是后台身份，直接起服务在 O 以上会被拒，必须走 startForegroundService
            if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.O) {
                context.startForegroundService(i);
            } else {
                context.startService(i);
            }
        } catch (Exception ignored) {
        }
    }
}
