package com.iptv.tvplayer;

import android.content.Context;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.util.Log;

import java.io.File;

/**
 * 自测用：把一段本地 wav 从 HDMI 放出去，让盒子的麦克风去听，
 * 这样没有人对着遥控器说话也能验证「录音 → 识别 → 换台」整条链路。
 */
public class PlayWav {

    private static final String TAG = "PLAYWAV";

    public static void play(Context ctx, String path) {
        try {
            AudioManager am = (AudioManager) ctx.getSystemService(Context.AUDIO_SERVICE);
            if (am != null) {
                int max = am.getStreamMaxVolume(AudioManager.STREAM_MUSIC);
                am.setStreamVolume(AudioManager.STREAM_MUSIC, Math.max(1, max * 3 / 4), 0);
                Log.i(TAG, "音乐音量=" + am.getStreamVolume(AudioManager.STREAM_MUSIC) + "/" + max);
            }
            File f = new File(path);
            if (!f.exists()) {
                Log.e(TAG, "不存在 " + path);
                return;
            }
            MediaPlayer mp = new MediaPlayer();
            mp.setAudioStreamType(AudioManager.STREAM_MUSIC);
            mp.setDataSource(path);
            mp.prepare();
            Log.i(TAG, "播放 " + path + " 时长=" + mp.getDuration() + "ms");
            mp.start();
            mp.setOnCompletionListener(m -> {
                Log.i(TAG, "播完");
                m.release();
            });
        } catch (Throwable t) {
            Log.e(TAG, "播放失败 " + t);
        }
    }
}
