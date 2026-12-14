package com.iptv.tvplayer;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothManager;
import android.bluetooth.BluetoothProfile;
import android.content.Context;
import android.media.AudioDeviceInfo;
import android.media.AudioFormat;
import android.media.AudioManager;
import android.media.AudioRecord;
import android.media.MediaRecorder;
import android.util.Log;

import java.util.List;

/**
 * SCO 通话链路探针。
 * <p>
 * 核心假设：遥控器是双模设备，除了 BLE（走 HID 和私有 fd10 服务），
 * 还在经典蓝牙那侧挂着一个 HFP 角色（耳机/免提）。
 * 夏杰的 DefaultMicInputStream 用的是 VOICE_COMMUNICATION 音源，
 * 这在 Android 上就是「通话录音」，音频来自 SCO 链路而不是内置麦。
 * <p>
 * 关键点：TYPE_BLUETOOTH_SCO 输入设备只有在 SCO 真正建立后才会出现在
 * getDevices(INPUTS) 里，所以以前查不到它完全正常。
 * <p>
 * 本探针依次做：查 HFP 连接 → 拉起 SCO → 复查设备列表 → 录 2 秒看电平。
 */
public class ScoProbe {

    private static final String TAG = "SCOPROBE";

    public static void run(final Context ctx) {
        BluetoothManager bm = (BluetoothManager) ctx.getSystemService(Context.BLUETOOTH_SERVICE);
        final BluetoothAdapter ad = bm == null ? null : bm.getAdapter();
        if (ad == null) {
            Log.e(TAG, "没有蓝牙适配器");
            return;
        }

        // 1. 查 HFP（HEADSET）与 HEADSET_CLIENT 两个角色
        for (final int profile : new int[]{BluetoothProfile.HEADSET, 21 /* HEADSET_CLIENT */}) {
            try {
                ad.getProfileProxy(ctx, new BluetoothProfile.ServiceListener() {
                    @Override
                    public void onServiceConnected(int p, BluetoothProfile proxy) {
                        try {
                            List<BluetoothDevice> devs = proxy.getConnectedDevices();
                            Log.i(TAG, "profile=" + p + " 已连接 " + devs.size() + " 台");
                            for (BluetoothDevice d : devs) {
                                Log.i(TAG, "   -> " + d.getName() + " " + d.getAddress());
                            }
                        } catch (Throwable t) {
                            Log.e(TAG, "profile=" + p + " 读取失败 " + t);
                        }
                    }

                    @Override
                    public void onServiceDisconnected(int p) {
                    }
                }, profile);
            } catch (Throwable t) {
                Log.e(TAG, "profile=" + profile + " 取不到 " + t);
            }
        }

        // 2. 拉起 SCO，再复查设备并试录
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    Thread.sleep(1500);
                    AudioManager am = (AudioManager) ctx.getSystemService(Context.AUDIO_SERVICE);
                    Log.i(TAG, "拉起前 mode=" + am.getMode() + " scoOn=" + am.isBluetoothScoOn());
                    am.setMode(AudioManager.MODE_IN_COMMUNICATION);
                    am.startBluetoothSco();
                    am.setBluetoothScoOn(true);
                    Thread.sleep(2500);
                    Log.i(TAG, "拉起后 mode=" + am.getMode() + " scoOn=" + am.isBluetoothScoOn());

                    AudioDeviceInfo sco = null;
                    for (AudioDeviceInfo d : am.getDevices(AudioManager.GET_DEVICES_INPUTS)) {
                        Log.i(TAG, "  输入 id=" + d.getId() + " type=" + d.getType()
                                + " addr=" + d.getAddress() + " name=" + d.getProductName());
                        if (d.getType() == AudioDeviceInfo.TYPE_BLUETOOTH_SCO) {
                            sco = d;
                        }
                    }
                    if (sco == null) {
                        Log.i(TAG, "没出现 SCO 输入设备，说明遥控器不在 HFP 链路上");
                    }

                    // 3. 用 VOICE_COMMUNICATION 录 2 秒（每 400ms 打一次电平）
                    int sr = 16000;
                    int min = AudioRecord.getMinBufferSize(sr,
                            AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT);
                    AudioRecord ar = new AudioRecord(MediaRecorder.AudioSource.VOICE_COMMUNICATION,
                            sr, AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT,
                            Math.max(min, sr / 2));
                    if (ar.getState() != AudioRecord.STATE_INITIALIZED) {
                        Log.e(TAG, "AudioRecord 初始化失败");
                        restore(am);
                        return;
                    }
                    if (sco != null) {
                        Log.i(TAG, "绑定 SCO 设备=" + ar.setPreferredDevice(sco));
                    }
                    ar.startRecording();
                    short[] b = new short[sr / 10];
                    long end = System.currentTimeMillis() + 2000;
                    int segPeak = 0;
                    int segMs = 0;
                    while (System.currentTimeMillis() < end) {
                        int n = ar.read(b, 0, b.length);
                        if (n <= 0) {
                            continue;
                        }
                        for (int i = 0; i < n; i++) {
                            int a = b[i] < 0 ? -b[i] : b[i];
                            if (a > segPeak) {
                                segPeak = a;
                            }
                        }
                        segMs += n * 1000 / sr;
                        if (segMs >= 400) {
                            Log.i(TAG, "  VOICE_COMMUNICATION +" + segMs + "ms 峰值=" + segPeak);
                            segPeak = 0;
                            segMs = 0;
                        }
                    }
                    ar.stop();
                    ar.release();
                    restore(am);
                } catch (Throwable t) {
                    Log.e(TAG, "异常 " + t);
                }
            }
        }, "scoprobe").start();
    }

    private static void restore(AudioManager am) {
        try {
            am.stopBluetoothSco();
            am.setBluetoothScoOn(false);
            am.setMode(AudioManager.MODE_NORMAL);
            Log.i(TAG, "已还原 mode=" + am.getMode() + " scoOn=" + am.isBluetoothScoOn());
        } catch (Throwable ignored) {
        }
    }
}
