package com.iptv.tvplayer;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothGatt;
import android.bluetooth.BluetoothGattCallback;
import android.bluetooth.BluetoothGattCharacteristic;
import android.bluetooth.BluetoothGattDescriptor;
import android.bluetooth.BluetoothGattService;
import android.bluetooth.BluetoothManager;
import android.bluetooth.BluetoothProfile;
import android.content.Context;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;

/**
 * 蓝牙语音抓包（被动监听版）。
 * <p>
 * 上一版是「主动写 fd11 命令让遥控器开始录音」，结果一个包都没收到，
 * 说明触发方式错了。这一版完全不写业务命令，只做一件事：
 * 把遥控器所有带 NOTIFY 属性的特征全部订阅上，然后等。
 * <p>
 * 遥控器按下语音键时，哪个特征开始吐数据、吐多长、是不是 16k PCM，
 * 一次就能看清。同时订阅 HID 服务的 REPORT 特征，用来对照
 * 「按键事件」和「音频流」是不是走了不同通道。
 */
public class BleSniff {

    private static final String TAG = "BLESNIFF";
    private static final String MAC = "0C:F5:33:40:0E:0E";
    private static final UUID CCCD = UUID.fromString("00002902-0000-1000-8000-00805f9b34fb");

    private static volatile BluetoothGatt sGatt;
    private static volatile boolean sRunning;
    private static final Map<String, Stat> STATS = new ConcurrentHashMap<String, Stat>();
    private static Handler sUi;

    private static class Stat {
        int packets;
        long bytes;
        int peak;
        int lastLen = -1;
        long firstMs;
        long lastMs;
        String firstHex = "";
    }

    public static void run(Context ctx) {
        if (sRunning) {
            Log.i(TAG, "已经在监听");
            dumpStats();
            return;
        }
        BluetoothManager bm = (BluetoothManager) ctx.getSystemService(Context.BLUETOOTH_SERVICE);
        BluetoothAdapter ad = bm == null ? null : bm.getAdapter();
        if (ad == null || !ad.isEnabled()) {
            Log.e(TAG, "蓝牙不可用");
            return;
        }
        BluetoothDevice dev = ad.getRemoteDevice(MAC);
        sRunning = true;
        STATS.clear();
        sUi = new Handler(Looper.getMainLooper());

        BluetoothGattCallback cb = new BluetoothGattCallback() {
            @Override
            public void onConnectionStateChange(BluetoothGatt g, int status, int newState) {
                Log.i(TAG, "连接 status=" + status + " state=" + newState);
                if (newState == BluetoothProfile.STATE_CONNECTED) {
                    g.requestConnectionPriority(BluetoothGatt.CONNECTION_PRIORITY_HIGH);
                    g.requestMtu(517);
                    Log.i(TAG, "开始发现服务");
                } else if (newState == BluetoothProfile.STATE_DISCONNECTED) {
                    Log.i(TAG, "断开了");
                    sRunning = false;
                }
            }

            @Override
            public void onMtuChanged(BluetoothGatt g, int mtu, int status) {
                Log.i(TAG, "MTU=" + mtu);
                g.discoverServices();
            }

            @Override
            public void onServicesDiscovered(BluetoothGatt g, int status) {
                if (status != BluetoothGatt.GATT_SUCCESS) {
                    Log.e(TAG, "服务发现失败 " + status);
                    return;
                }
                int sub = 0;
                for (BluetoothGattService s : g.getServices()) {
                    for (BluetoothGattCharacteristic c : s.getCharacteristics()) {
                        int p = c.getProperties();
                        boolean notify = (p & BluetoothGattCharacteristic.PROPERTY_NOTIFY) != 0;
                        if (!notify) {
                            continue;
                        }
                        boolean ok = g.setCharacteristicNotification(c, true);
                        BluetoothGattDescriptor d = c.getDescriptor(CCCD);
                        if (d != null) {
                            if (Build.VERSION.SDK_INT >= 33) {
                                g.writeDescriptor(d, BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE);
                            } else {
                                d.setValue(BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE);
                                g.writeDescriptor(d);
                            }
                        }
                        Log.i(TAG, "订阅 " + shortUuid(c.getUuid()) + " notify=" + ok
                                + (d != null ? "" : " (无CCCD)"));
                        if (ok) {
                            sub++;
                        }
                    }
                }
                Log.i(TAG, "共订阅 " + sub + " 个通知特征，现在请按遥控器语音键说话");
                // 每秒打一次统计，方便边按边看
                sUi.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        if (sRunning) {
                            dumpStats();
                            sUi.postDelayed(this, 2000);
                        }
                    }
                }, 2000);
            }

            @Override
            public void onCharacteristicChanged(BluetoothGatt g, BluetoothGattCharacteristic c) {
                byte[] v = c.getValue();
                if (v == null) {
                    return;
                }
                String k = shortUuid(c.getUuid());
                Stat st = STATS.get(k);
                if (st == null) {
                    st = new Stat();
                    st.firstMs = System.currentTimeMillis();
                    STATS.put(k, st);
                }
                st.packets++;
                st.bytes += v.length;
                st.lastLen = v.length;
                st.lastMs = System.currentTimeMillis();
                if (st.firstHex.isEmpty()) {
                    StringBuilder sb = new StringBuilder();
                    for (int i = 0; i < Math.min(v.length, 32); i++) {
                        sb.append(String.format("%02X ", v[i]));
                    }
                    st.firstHex = sb.toString().trim();
                }
                for (int i = 0; i + 1 < v.length; i += 2) {
                    int s = (short) ((v[i] & 0xFF) | ((v[i + 1] & 0xFF) << 8));
                    int a = Math.abs(s);
                    if (a > st.peak) {
                        st.peak = a;
                    }
                }
            }
        };

        try {
            sGatt = dev.connectGatt(ctx, false, cb);
            Log.i(TAG, "connectGatt " + (sGatt == null ? "null" : "ok"));
        } catch (Throwable t) {
            Log.e(TAG, "connectGatt 异常 " + t);
            sRunning = false;
        }
    }

    private static void dumpStats() {
        if (STATS.isEmpty()) {
            Log.i(TAG, "（暂无任何通知数据）");
            return;
        }
        for (Map.Entry<String, Stat> e : STATS.entrySet()) {
            Stat s = e.getValue();
            long ms = Math.max(1, s.lastMs - s.firstMs);
            Log.i(TAG, e.getKey() + " 包=" + s.packets + " 字节=" + s.bytes
                    + " 末包长=" + s.lastLen + " 峰值=" + s.peak
                    + " 速率=" + (s.bytes * 1000 / ms) + "B/s"
                    + " 首包=" + s.firstHex);
        }
    }

    public static void stop() {
        sRunning = false;
        BluetoothGatt g = sGatt;
        sGatt = null;
        if (g != null) {
            try {
                g.disconnect();
                g.close();
            } catch (Throwable ignored) {
            }
        }
        dumpStats();
        Log.i(TAG, "已停止监听");
    }

    private static String shortUuid(UUID u) {
        String s = u.toString().toUpperCase(Locale.US);
        // 标准基址就缩成 4 位，看着清爽
        if (s.endsWith("-0000-1000-8000-00805F9B34FB")) {
            return s.substring(4, 8);
        }
        return s;
    }
}
