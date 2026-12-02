package com.iptv.tvplayer;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.net.ConnectivityManager;
import android.net.LinkProperties;
import android.net.Network;
import android.net.RouteInfo;
import android.os.Bundle;
import android.text.InputType;
import android.view.View;
import android.widget.EditText;
import android.widget.TextView;

import androidx.annotation.Nullable;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.app.AppCompatActivity;

/**
 * 设置页。整个页面只用遥控器上下 + OK 就能操作，不需要打字。
 * 源地址除了手填，还提供"自动探测路由器地址"的预设，避免电视上没法输入网址。
 */
public class SettingsActivity extends AppCompatActivity {

    public static final String PREF = "iptv";
    /** 与 MainActivity 一致的默认节目单 */
    public static final String DEFAULT_EPG = "https://epg.pw/xmltv/epg_CN.xml";
    public static final String DEFAULT_MAIN = "";
    public static final String DEFAULT_BAK = "";

    private SharedPreferences sp;
    private TextView srcMainValue;
    private TextView srcBakValue;
    private TextView asrStatus;

    @Override
    protected void onCreate(@Nullable Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_settings);
        sp = getSharedPreferences(PREF, MODE_PRIVATE);

        srcMainValue = findViewById(R.id.srcMainValue);
        srcBakValue = findViewById(R.id.srcBakValue);
        asrStatus = findViewById(R.id.asrStatus);
        refresh();

        srcMainValue.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                editSource("src", "修改主源");
            }
        });
        srcBakValue.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                editSource("srcBak", "修改备用源");
            }
        });
        findViewById(R.id.srcBak2Value).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                editSource("srcBak2", "修改备用源 2");
            }
        });
        findViewById(R.id.btnPreset).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showPresets();
            }
        });
        findViewById(R.id.epgValue).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                editEpg("epgUrl", "EPG 接口", true);
            }
        });
        findViewById(R.id.epgBakValue).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                editEpg("epgBak", "备用 EPG 接口", false);
            }
        });
        findViewById(R.id.asrStatus).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showVoiceHelp();
            }
        });
        findViewById(R.id.btnVoiceTest).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showVoiceHelp();
            }
        });
        findViewById(R.id.btnReload).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                done();
            }
        });
        findViewById(R.id.lastError).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                String e = sp.getString("lastError", "");
                new AlertDialog.Builder(SettingsActivity.this)
                        .setTitle("最近一次播放错误")
                        .setMessage(e.isEmpty() ? "还没有播放失败记录" : e)
                        .setPositiveButton("知道了", null)
                        .show();
            }
        });
        findViewById(R.id.btnClose).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                done();
            }
        });
    }

    private void done() {
        setResult(Activity.RESULT_OK);
        finish();
    }

    private void refresh() {
        String m = sp.getString("src", DEFAULT_MAIN);
        String b = sp.getString("srcBak", DEFAULT_BAK);
        String b2 = sp.getString("srcBak2", "");
        srcMainValue.setText("主源\n" + (isEmpty(m) ? "（未设置）" : m));
        srcBakValue.setText("备用源\n" + (isEmpty(b) ? "（未设置，主源失败时无兜底）" : b));
        TextView bak2 = findViewById(R.id.srcBak2Value);
        if (bak2 != null) {
            bak2.setText("备用源 2\n" + (isEmpty(b2) ? "（未设置，前两个都失败时才用）" : b2));
        }
        asrStatus.setText("语音引擎\n" + sp.getString("asrState", "回到播放页后自动准备"));
        TextView epg = findViewById(R.id.epgValue);
        if (epg != null) {
            String e = sp.getString("epgUrl", DEFAULT_EPG);
            boolean isDefault = !sp.contains("epgUrl");
            epg.setText("EPG 接口\n" + (isEmpty(e)
                    ? "（未设置，不会显示节目名）"
                    : e + (isDefault ? "\n（默认源，随时可改）" : "")));
        }
        TextView epgBak = findViewById(R.id.epgBakValue);
        if (epgBak != null) {
            String e2 = sp.getString("epgBak", "");
            epgBak.setText("备用 EPG\n" + (isEmpty(e2) ? "（未设置，主 EPG 拿不到时用）" : e2));
        }
        TextView le = findViewById(R.id.lastError);
        if (le != null) {
            String e = sp.getString("lastError", "");
            le.setText("最近一次播放错误\n" + (e.isEmpty() ? "无" : e));
        }
    }

    private boolean isEmpty(String s) {
        return s == null || s.trim().isEmpty();
    }

    private void editSource(final String key, String title) {
        final EditText et = new EditText(this);
        et.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
        String fallback = "src".equals(key) ? DEFAULT_MAIN : ("srcBak".equals(key) ? DEFAULT_BAK : "");
        String cur = sp.getString(key, fallback);
        et.setText(cur == null ? "" : cur);
        if (et.getText().length() > 0) {
            et.setSelection(et.getText().length());
        }
        new AlertDialog.Builder(this)
                .setTitle(title)
                .setMessage("支持 m3u 或 txt，直接粘贴完整地址；留空表示不用这一档")
                .setView(et)
                .setPositiveButton("保存", (d, w) -> {
                    String v = et.getText().toString().trim();
                    sp.edit().putString(key, v).putInt("cfgVer", 2).apply();
                    refresh();
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void editEpg(final String key, String title, boolean isMain) {
        final EditText et = new EditText(this);
        et.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
        String cur = sp.getString(key, isMain ? DEFAULT_EPG : "");
        et.setText(cur == null ? "" : cur);
        if (et.getText().length() > 0) {
            et.setSelection(et.getText().length());
        }
        new AlertDialog.Builder(this)
                .setTitle(title)
                .setMessage("填 XMLTV 地址（.xml，或 epg.xml.gz 解压后的地址）。\n"
                        + (isMain
                        ? "换台提示条里会显示“正在播放 / 下一档”的节目名。"
                        : "主 EPG 拉不到内容时自动改用这个。")
                        + "\n留空表示不用节目单。")
                .setView(et)
                .setPositiveButton("保存", (d, w) -> {
                    sp.edit().putString(key, et.getText().toString().trim()).apply();
                    refresh();
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void showPresets() {
        final String gw = guessGateway();
        final String g = (gw == null || gw.isEmpty()) ? "192.168.1.1" : gw;
        final String[] items = new String[]{
                "IPTV 服务 · " + g + ":8082（m3u 优先）",
                "IPTV 服务 · " + g + ":8082（txt 优先）",
                "手动填写主源地址",
                "手动填写备用源地址",
                "清空备用源（含备用源 2）"
        };
        new AlertDialog.Builder(this)
                .setTitle("选择直播源")
                .setItems(items, (d, which) -> {
                    switch (which) {
                        case 0:
                            setBoth("http://" + g + ":8082/router-tv.m3u",
                                    "http://" + g + ":8082/router-tv.txt");
                            break;
                        case 1:
                            setBoth("http://" + g + ":8082/router-tv.txt",
                                    "http://" + g + ":8082/router-tv.m3u");
                            break;
                        case 2:
                            editSource("src", "修改主源");
                            break;
                        case 3:
                            editSource("srcBak", "修改备用源");
                            break;
                        case 4:
                            sp.edit().putString("srcBak", "").putString("srcBak2", "")
                                    .putInt("cfgVer", 2).apply();
                            refresh();
                            break;
                        default:
                            break;
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void setBoth(String main, String bak) {
        sp.edit().putString("src", main).putString("srcBak", bak).putInt("cfgVer", 2).apply();
        refresh();
    }

    private void showVoiceHelp() {
        new AlertDialog.Builder(this)
                .setTitle("语音怎么用")
                .setMessage("回到播放页，按住遥控器语音键，说频道名，例如：\n\n"
                        + "· 中央一台\n· 湖南卫视\n· 下一个台\n· 声音大点\n\n"
                        + "识别是离线完成的，不需要联网。\n\n"
                        + "如果按下后一直提示「没听清」，说明遥控器的麦克风音频没有进到 App，"
                        + "可以给盒子插一个免驱 USB 麦克风。")
                .setPositiveButton("知道了", null)
                .show();
    }

    /** 取默认路由的网关地址，也就是路由器在局域网里的 IP */
    private String guessGateway() {
        try {
            ConnectivityManager cm =
                    (ConnectivityManager) getSystemService(Context.CONNECTIVITY_SERVICE);
            if (cm == null) {
                return null;
            }
            for (Network n : cm.getAllNetworks()) {
                LinkProperties lp = cm.getLinkProperties(n);
                if (lp == null) {
                    continue;
                }
                for (RouteInfo r : lp.getRoutes()) {
                    if (r.isDefaultRoute() && r.getGateway() != null) {
                        String g = r.getGateway().getHostAddress();
                        if (g != null && !g.startsWith("0.") && !g.contains(":")) {
                            return g;
                        }
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        return null;
    }
}
