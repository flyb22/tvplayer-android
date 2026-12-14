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
import android.util.Log;

import java.util.UUID;

/**
 * 遥控器 BLE 语音通道。
 * <p>
 * 遥控器（CMCC_Voice_Remote）在私有服务 0000fd10 下暴露两条特征：
 * fd11 = WRITE_NR，下行命令；fd12 = NOTIFY，上行音频（PCM 16k 16bit）。
 * 夏杰的 voiceble 就是订阅 fd12 拿到麦克风数据的，这是唯一能收到人声的通道，
 * 因为遥控器麦克风根本不走 Android 音频系统。
 * <p>
 * 本探针只做一件事：订阅 fd12、发一次开始命令、静默统计 6 秒，然后停并断开。
 * 目的是验证「不按实体键能不能让遥控器推流」，以及包大小/速率够不够 32KB/s。
 */
public class BleVoice {

    private static final String TAG = "BLEVOICE";
    private static final String MAC = "0C:F5:33:40:0E:0E";

    private static final UUID SVC_VOICE = UUID.fromString("0000fd10-0000-1000-8000-00805f9b34fb");
    private static final UUID CH_CMD = UUID.fromString("0000fd11-0000-1000-8000-00805f9b34fb");
    private static final UUID CH_AUD = UUID.fromString("0000fd12-0000-1000-8000-00805f9b34fb");
    private static final UUID CCCD = UUID.fromString("00002902-0000-1000-8000-00805f9b34fb");

    private static volatile BluetoothGatt sGatt;
    private static volatile boolean sRunning;

    // 统计
    private static int sPackets;
    private static long sBytes;
    private static int sPeak;
    private static long sStartMs;
    private static int sFirstLen = -1;
    private static String sFirstHex = "";

    public static void run(Context ctx) {
        if (sRunning) {
            Log.i(TAG, "已经在跑，忽略");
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
        reset();

        BluetoothGattCallback cb = new BluetoothGattCallback() {
            @Override
            public void onConnectionStateChange(BluetoothGatt g, int status, int newState) {
                Log.i(TAG, "连接 status=" + status + " state=" + newState);
                if (newState == BluetoothProfile.STATE_CONNECTED) {
                    // 音频吞吐要 32KB/s，先把 MTU 撑大
                    g.requestConnectionPriority(BluetoothGatt.CONNECTION_PRIORITY_HIGH);
                    boolean ok = g.requestMtu(517);
                    Log.i(TAG, "requestMtu(517)=" + ok);
                    // 等 MTU 回调里再发现服务
                }
            }

            @Override
            public void onMtuChanged(BluetoothGatt g, int mtu, int status) {
                Log.i(TAG, "MTU=" + mtu + " status=" + status);
                boolean ok = g.discoverServices();
                Log.i(TAG, "discoverServices=" + ok);
            }

            @Override
            public void onServicesDiscovered(BluetoothGatt g, int status) {
                if (status != BluetoothGatt.GATT_SUCCESS) {
                    Log.e(TAG, "服务发现失败 " + status);
                    finish(g);
                    return;
                }
                BluetoothGattService svc = g.getService(SVC_VOICE);
                if (svc == null) {
                    Log.e(TAG, "没有 fd10 服务");
                    finish(g);
                    return;
                }
                BluetoothGattCharacteristic aud = svc.getCharacteristic(CH_AUD);
                if (aud == null) {
                    Log.e(TAG, "没有 fd12 特征");
                    finish(g);
                    return;
                }
                boolean en = g.setCharacteristicNotification(aud, true);
                Log.i(TAG, "打开通知=" + en);
                BluetoothGattDescriptor d = aud.getDescriptor(CCCD);
                if (d == null) {
                    Log.e(TAG, "fd12 没有 CCCD 描述符");
                } else {
                    byte[] v = Build.VERSION.SDK_INT >= 33
                            ? BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE
                            : BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE;
                    if (Build.VERSION.SDK_INT >= 33) {
                        g.writeDescriptor(d, v);
                    } else {
                        d.setValue(v);
                        boolean ok = g.writeDescriptor(d);
                        Log.i(TAG, "写 CCCD=" + ok);
                    }
                }
                // 开始命令改到 onDescriptorWrite 里发，避免和 CCCD 写冲突
            }

            @Override
            public void onDescriptorWrite(BluetoothGatt g, BluetoothGattDescriptor d, int status) {
                Log.i(TAG, "描述符写好 status=" + status);
                if (status != 0) return;
                android.os.Handler h = new android.os.Handler(android.os.Looper.getMainLooper());
                h.postDelayed(() -> sendStart(g), 200);
                h.postDelayed(() -> Log.i(TAG, "窗口 30s 提醒"), 30000);
                // 10 秒后收工
                h.postDelayed(() -> sendStop(g), 90000);
            }

            @Override
            public void onCharacteristicChanged(BluetoothGatt g, BluetoothGattCharacteristic c) {
                byte[] v = c.getValue();
                onData(v);
            }

            @Override
            public void onCharacteristicWrite(BluetoothGatt g, BluetoothGattCharacteristic c, int status) {
                Log.i(TAG, "写命令完成 " + c.getUuid() + " status=" + status);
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

    private static void sendStart(BluetoothGatt g) {
        BluetoothGattService svc = g.getService(SVC_VOICE);
        if (svc == null) return;
        BluetoothGattCharacteristic cmd = svc.getCharacteristic(CH_CMD);
        if (cmd == null) {
            Log.e(TAG, "没有 fd11");
            return;
        }
        // 试：0x01 作为开始录音命令
        byte[] payload = new byte[]{0x01};
        boolean ok;
        if (Build.VERSION.SDK_INT >= 33) {
            ok = g.writeCharacteristic(cmd, payload,
                    BluetoothGattCharacteristic.WRITE_TYPE_NO_RESPONSE) == BluetoothGatt.GATT_SUCCESS;
        } else {
            cmd.setWriteType(BluetoothGattCharacteristic.WRITE_TYPE_NO_RESPONSE);
            cmd.setValue(payload);
            ok = g.writeCharacteristic(cmd);
        }
        sStartMs = System.currentTimeMillis();
        Log.i(TAG, "发开始命令 0x01 = " + ok);
    }

    private static void sendStop(BluetoothGatt g) {
        BluetoothGattService svc = g.getService(SVC_VOICE);
        if (svc != null) {
            BluetoothGattCharacteristic cmd = svc.getCharacteristic(CH_CMD);
            if (cmd != null) {
                byte[] payload = new byte[]{0x00};
                if (Build.VERSION.SDK_INT >= 33) {
                    g.writeCharacteristic(cmd, payload,
                            BluetoothGattCharacteristic.WRITE_TYPE_NO_RESPONSE);
                } else {
                    cmd.setWriteType(BluetoothGattCharacteristic.WRITE_TYPE_NO_RESPONSE);
                    cmd.setValue(payload);
                    g.writeCharacteristic(cmd);
                }
                Log.i(TAG, "发停止命令 0x00");
            }
        }
        dump();
        new android.os.Handler(android.os.Looper.getMainLooper()).postDelayed(
                () -> finish(g), 400);
    }

    private static void onData(byte[] v) {
        if (v == null || v.length == 0) return;
        sPackets++;
        sBytes += v.length;
        if (sPackets % 40 == 0) { Log.i(TAG, "收包进度 " + sPackets + " 字节=" + sBytes); }
        if (sFirstLen < 0) {
            sFirstLen = v.length;
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < Math.min(v.length, 24); i++) {
                sb.append(String.format("%02X ", v[i]));
            }
            sFirstHex = sb.toString().trim();
            Log.i(TAG, "首包 len=" + v.length + " hex=" + sFirstHex);
        }
        // 按 16bit 小端算幅度
        for (int i = 0; i + 1 < v.length; i += 2) {
            int s = (short) ((v[i] & 0xFF) | ((v[i + 1] & 0xFF) << 8));
            int a = Math.abs(s);
            if (a > sPeak) sPeak = a;
        }
    }

    private static void dump() {
        long ms = sStartMs == 0 ? 0 : System.currentTimeMillis() - sStartMs;
        Log.i(TAG, "==== 汇总 包数=" + sPackets + " 总字节=" + sBytes
                + " 耗时=" + ms + "ms 速率=" + (ms > 0 ? (sBytes * 1000 / ms) : 0) + "B/s"
                + " 峰值幅度=" + sPeak + " 首包长=" + sFirstLen);
    }

    private static void finish(BluetoothGatt g) {
        dump();
        try {
            g.disconnect();
            g.close();
        } catch (Throwable ignored) {
        }
        sRunning = false;
        Log.i(TAG, "已断开");
    }

    private static void reset() {
        sPackets = 0;
        sBytes = 0;
        sPeak = 0;
        sStartMs = 0;
        sFirstLen = -1;
        sFirstHex = "";
    }
}
