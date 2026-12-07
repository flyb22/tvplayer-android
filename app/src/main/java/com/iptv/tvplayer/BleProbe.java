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
import android.util.Log;

import java.util.List;

/**
 * 蓝牙语音探针。
 * <p>
 * 目的：查清 CMCC_Voice_Remote 这颗 BLE 遥控器到底暴露了哪些 GATT 服务/特征，
 * 里面有没有一条 NOTIFY 特征在推 PCM 音频（夏杰的 voiceble 包就是这么收的）。
 * 只打印，不改任何状态，跑完主动断开。
 */
public class BleProbe {

    private static final String TAG = "BLEPROBE";
    /** 盒子上那颗语音遥控器 */
    private static final String MAC = "0C:F5:33:40:0E:0E";

    public static void run(final Context ctx) {
        BluetoothManager bm = (BluetoothManager) ctx.getSystemService(Context.BLUETOOTH_SERVICE);
        if (bm == null) {
            Log.e(TAG, "没有 BluetoothManager");
            return;
        }
        BluetoothAdapter ad = bm.getAdapter();
        if (ad == null) {
            Log.e(TAG, "adapter = null");
            return;
        }
        Log.i(TAG, "adapter enabled=" + ad.isEnabled() + " state=" + ad.getState());

        BluetoothDevice dev;
        try {
            dev = ad.getRemoteDevice(MAC);
        } catch (Throwable t) {
            Log.e(TAG, "拿不到设备: " + t);
            return;
        }
        if (dev == null) {
            Log.e(TAG, "设备为空");
            return;
        }
        try {
            Log.i(TAG, "目标设备 name=" + dev.getName() + " bond=" + dev.getBondState());
        } catch (Throwable t) {
            Log.e(TAG, "读设备信息失败: " + t);
        }

        final BluetoothGattCallback cb = new BluetoothGattCallback() {
            @Override
            public void onConnectionStateChange(BluetoothGatt g, int status, int newState) {
                Log.i(TAG, "连接状态 status=" + status + " newState=" + newState
                        + (newState == BluetoothProfile.STATE_CONNECTED ? " (已连上)" : ""));
                if (newState == BluetoothProfile.STATE_CONNECTED) {
                    boolean ok = g.discoverServices();
                    Log.i(TAG, "discoverServices 发起=" + ok);
                }
            }

            @Override
            public void onServicesDiscovered(BluetoothGatt g, int status) {
                Log.i(TAG, "服务发现结束 status=" + status);
                if (status != BluetoothGatt.GATT_SUCCESS) {
                    return;
                }
                List<BluetoothGattService> svcs = g.getServices();
                Log.i(TAG, "共 " + svcs.size() + " 个服务");
                for (BluetoothGattService s : svcs) {
                    Log.i(TAG, "SERVICE " + s.getUuid());
                    for (BluetoothGattCharacteristic c : s.getCharacteristics()) {
                        Log.i(TAG, "    CHAR " + c.getUuid()
                                + "  props=" + props(c.getProperties()));
                        for (BluetoothGattDescriptor d : c.getDescriptors()) {
                            Log.i(TAG, "        DESC " + d.getUuid());
                        }
                    }
                }
                // 探完就断，别占着连接影响遥控器正常用
                try {
                    g.disconnect();
                    g.close();
                    Log.i(TAG, "已断开");
                } catch (Throwable ignored) {
                }
            }

            @Override
            public void onCharacteristicChanged(BluetoothGatt g, BluetoothGattCharacteristic c) {
                byte[] v = c.getValue();
                Log.i(TAG, "收到通知 char=" + c.getUuid() + " len=" + (v == null ? 0 : v.length));
            }
        };

        try {
            BluetoothGatt gatt = dev.connectGatt(ctx, false, cb);
            Log.i(TAG, "connectGatt 返回 " + (gatt == null ? "null" : "ok"));
        } catch (Throwable t) {
            Log.e(TAG, "connectGatt 异常: " + t);
        }
    }

    private static String props(int p) {
        StringBuilder sb = new StringBuilder();
        if ((p & BluetoothGattCharacteristic.PROPERTY_READ) != 0) sb.append("READ ");
        if ((p & BluetoothGattCharacteristic.PROPERTY_WRITE) != 0) sb.append("WRITE ");
        if ((p & BluetoothGattCharacteristic.PROPERTY_WRITE_NO_RESPONSE) != 0) sb.append("WRITE_NR ");
        if ((p & BluetoothGattCharacteristic.PROPERTY_NOTIFY) != 0) sb.append("NOTIFY ");
        if ((p & BluetoothGattCharacteristic.PROPERTY_INDICATE) != 0) sb.append("INDICATE ");
        if ((p & BluetoothGattCharacteristic.PROPERTY_BROADCAST) != 0) sb.append("BROADCAST ");
        if ((p & BluetoothGattCharacteristic.PROPERTY_SIGNED_WRITE) != 0) sb.append("SIGNED_WRITE ");
        return sb.length() == 0 ? "0" : sb.toString().trim();
    }
}
