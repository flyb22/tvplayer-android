package com.iptv.tvplayer;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.speech.RecognitionListener;
import android.speech.RecognizerIntent;
import android.speech.SpeechRecognizer;
import android.util.Log;

import java.util.ArrayList;

/**
 * 借夏杰语音的「识别能力」用，但不走它的语义判断。
 *
 * 盒子上的语音键由夏杰接管，它是系统里注册的那个语音识别器
 * （VoiceInteractionManager 日志里点名的 com.peasun.aispeech/...AsrRecogService）。
 * 它把「天津体育」听得很准，问题是它自己会判断“这是知识点查询”而不派换台指令。
 *
 * 所以这里直接用 SpeechRecognizer 点它的组件，只让它做一件事：把话转成文字。
 * 转出来之后频道名怎么匹配、切不切台，全归我们自己定，绕开它的语义库。
 */
public class SharjeckAsr {

    public static final String TAG = "SASR";

    private static final ComponentName SVC = new ComponentName(
            "com.peasun.aispeech", "com.peasun.aispeech.sharjeck.AsrRecogService");

    public interface Callback {
        /** text 为 null 表示没识别出来（出错/超时），调用方可回退本地引擎 */
        void onText(String text);
    }

    private static SpeechRecognizer sr;
    private static Callback pending;
    private static Intent reqIntent;
    private static int attempts;
    private static String lastPartial;

    public static void start(Context ctx, Callback cb) {
        stop();
        pending = cb;
        attempts = 0;
        lastPartial = null;
        try {
            sr = SpeechRecognizer.createSpeechRecognizer(ctx.getApplicationContext(), SVC);
        } catch (Throwable t) {
            Log.i(TAG, "创建识别器失败：" + t);
            finish(null);
            return;
        }
        sr.setRecognitionListener(new RecognitionListener() {
            @Override
            public void onReadyForSpeech(Bundle params) {
                Log.i(TAG, "就绪，可以说话");
            }

            @Override
            public void onBeginningOfSpeech() {
            }

            @Override
            public void onRmsChanged(float rmsdB) {
            }

            @Override
            public void onBufferReceived(byte[] buffer) {
            }

            @Override
            public void onEndOfSpeech() {
                Log.i(TAG, "说完了，等结果");
            }

            @Override
            public void onError(int error) {
                Log.i(TAG, "识别错误 code=" + error);
                // 夏杰常常先把字吐在中间结果里，随后再报 no-match，这时直接用中间结果
                if (lastPartial != null) {
                    Log.i(TAG, "用中间结果兜底=" + lastPartial);
                    finish(lastPartial);
                    return;
                }
                // 没听到/静音超时，再给它一次机会，别急着急回退本地引擎
                if ((error == SpeechRecognizer.ERROR_NO_MATCH
                        || error == SpeechRecognizer.ERROR_SPEECH_TIMEOUT)
                        && attempts < 2) {
                    attempts++;
                    Log.i(TAG, "没听到，重试第" + attempts + "次");
                    try {
                        sr.startListening(reqIntent);
                        return;
                    } catch (Throwable ignored) {
                    }
                }
                finish(null);
            }

            @Override
            public void onResults(Bundle results) {
                String t = first(results);
                Log.i(TAG, "识别结果=" + t);
                finish(t != null ? t : lastPartial);
            }

            @Override
            public void onPartialResults(Bundle partialResults) {
                String t = first(partialResults);
                if (t != null) {
                    lastPartial = t;
                    Log.i(TAG, "中间结果=" + t);
                }
            }

            @Override
            public void onEvent(int eventType, Bundle params) {
            }
        });
        try {
            Intent it = new Intent(RecognizerIntent.ACTION_RECOGNIZE_SPEECH);
            it.putExtra(RecognizerIntent.EXTRA_LANGUAGE_MODEL,
                    RecognizerIntent.LANGUAGE_MODEL_FREE_FORM);
            it.putExtra(RecognizerIntent.EXTRA_LANGUAGE, "zh-CN");
            it.putExtra(RecognizerIntent.EXTRA_PARTIAL_RESULTS, true);
            it.putExtra(RecognizerIntent.EXTRA_MAX_RESULTS, 3);
            it.putExtra(RecognizerIntent.EXTRA_CALLING_PACKAGE, ctx.getPackageName());
            reqIntent = it;
            sr.startListening(it);
            Log.i(TAG, "已请求夏杰识别");
        } catch (Throwable t) {
            Log.i(TAG, "启动识别失败：" + t);
            finish(null);
        }
    }

    public static void stop() {
        try {
            if (sr != null) {
                sr.destroy();
            }
        } catch (Throwable ignored) {
        }
        sr = null;
        pending = null;
    }

    private static String first(Bundle b) {
        if (b == null) {
            return null;
        }
        ArrayList<String> list = b.getStringArrayList(SpeechRecognizer.RESULTS_RECOGNITION);
        if (list == null || list.isEmpty()) {
            return null;
        }
        String s = list.get(0);
        return s == null || s.trim().isEmpty() ? null : s.trim();
    }

    private static void finish(String text) {
        Callback cb = pending;
        pending = null;
        try {
            if (sr != null) {
                sr.destroy();
            }
        } catch (Throwable ignored) {
        }
        sr = null;
        if (cb != null) {
            cb.onText(text);
        }
    }
}
