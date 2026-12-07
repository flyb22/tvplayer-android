package com.iptv.tvplayer;

import android.content.Context;
import android.media.AudioDeviceInfo;
import android.media.AudioManager;
import android.util.Log;

import java.util.Arrays;

/**
 * 音频诊断：把盒子上真实的输入/输出设备、麦克风静音状态、音频模式、
 * 采样率、以及各输入设备支持的采样率/声道/编码全部打出来。
 * <p>
 * 目的：搞清楚之前 AudioRecord 只有前 2 秒数据、且幅度只有底噪 3~20 的原因，
 * 到底是「没有真麦克风」还是「路由指到了虚拟设备」还是「只取了空声道」。
 */
public class AudioDiag {

    private static final String TAG = "AUDIODIAG";

    public static void run(Context ctx) {
        AudioManager am = (AudioManager) ctx.getSystemService(Context.AUDIO_SERVICE);
        if (am == null) {
            Log.e(TAG, "没有 AudioManager");
            return;
        }
        Log.i(TAG, "mode=" + am.getMode()
                + " micMute=" + am.isMicrophoneMute()
                + " speakerphone=" + am.isSpeakerphoneOn()
                + " scoOn=" + am.isBluetoothScoOn()
                + " scoAvailOffCall=" + am.isBluetoothScoAvailableOffCall());
        Log.i(TAG, "outSampleRate=" + am.getProperty(AudioManager.PROPERTY_OUTPUT_SAMPLE_RATE)
                + " outFramesPerBuf=" + am.getProperty(AudioManager.PROPERTY_OUTPUT_FRAMES_PER_BUFFER));

        int[] streams = {0, 3, 1, 6};
        String[] names = {"VOICE_CALL", "MUSIC", "SYSTEM", "BT_SCO"};
        for (int i = 0; i < streams.length; i++) {
            try {
                Log.i(TAG, "stream " + names[i] + " vol=" + am.getStreamVolume(streams[i])
                        + "/" + am.getStreamMaxVolume(streams[i]));
            } catch (Throwable ignored) {
            }
        }

        AudioDeviceInfo[] ins = am.getDevices(AudioManager.GET_DEVICES_INPUTS);
        Log.i(TAG, "输入设备 " + ins.length + " 个");
        for (AudioDeviceInfo d : ins) {
            Log.i(TAG, "  IN id=" + d.getId()
                    + " type=" + d.getType()
                    + " name=" + d.getProductName()
                    + " addr=" + d.getAddress()
                    + " isSource=" + d.isSource()
                    + " sr=" + Arrays.toString(d.getSampleRates())
                    + " ch=" + Arrays.toString(d.getChannelCounts())
                    + " enc=" + Arrays.toString(d.getEncodings()));
        }

        AudioDeviceInfo[] outs = am.getDevices(AudioManager.GET_DEVICES_OUTPUTS);
        Log.i(TAG, "输出设备 " + outs.length + " 个");
        for (AudioDeviceInfo d : outs) {
            Log.i(TAG, "  OUT id=" + d.getId()
                    + " type=" + d.getType()
                    + " name=" + d.getProductName());
        }
    }
}
