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
            Intent i = new Intent(context, MainActivity.class);
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            context.startActivity(i);
        } catch (Exception ignored) {
        }
    }
}
