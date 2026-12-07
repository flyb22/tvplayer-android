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
import android.widget.Toast;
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
        findViewById(R.id.btnQr).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showQr();
            }
        });
        View srcsValue = findViewById(R.id.srcsValue);
        if (srcsValue != null) {
            srcsValue.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    editMergedSources();
                }
            });
        }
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
        // 官网直播页映射表
        findViewById(R.id.webmapUrlValue).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                editWebMapUrl();
            }
        });
        findViewById(R.id.btnWebmapSync).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                MainActivity.syncWebMapFromSettings();
                refresh();
                Toast.makeText(SettingsActivity.this,
                        "正在后台拉取映射表，几秒后看这一项条数", Toast.LENGTH_SHORT).show();
            }
        });
        findViewById(R.id.btnWebmapEdit).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                editWebMapText();
            }
        });
        findViewById(R.id.btnWebSlotMem).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                boolean on = !sp.getBoolean("webSlotMem", true);
                sp.edit().putBoolean("webSlotMem", on).apply();
                if (!on) {
                    // 关掉就把记下的都清干净，免得下次又跳回去
                    SharedPreferences.Editor ed = sp.edit();
                    for (String k : sp.getAll().keySet()) {
                        if (k.startsWith("webslot_")) {
                            ed.remove(k);
                        }
                    }
                    ed.apply();
                }
                refresh();
                Toast.makeText(SettingsActivity.this,
                        on ? "已开启：下次换回这个台直接用能播的那套"
                                : "已关闭：每次从首选那套试起",
                        Toast.LENGTH_SHORT).show();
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
        findViewById(R.id.btnUpdate).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showUpdateMenu();
            }
        });
    }

    /** 检测升级：点一下就去问地址上的版本，另外给一个改地址的入口 */
    private void showUpdateMenu() {
        String u = UpdateChecker.url(sp);
        String cur = "当前版本 " + UpdateChecker.localVersionName(this)
                + "（" + UpdateChecker.localVersionCode(this) + "）\n\n"
                + "检查地址\n" + (u.isEmpty() ? "（未设置）" : u)
                + "\n\n填 apk 地址、version.json 地址，或者 GitHub 仓库地址都行。";
        new AlertDialog.Builder(this)
                .setTitle("检测升级")
                .setMessage(cur)
                .setPositiveButton("立即检测", (d, w) -> UpdateChecker.check(this, sp))
                .setNeutralButton("改地址", (d, w) -> editUpdateUrl())
                .setNegativeButton("取消", null)
                .show();
    }

    private void editUpdateUrl() {
        final EditText et = new EditText(this);
        et.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
        et.setText(UpdateChecker.url(sp));
        et.setHint("http://192.168.2.1:8082/tvplayer.apk");
        if (et.getText().length() > 0) {
            et.setSelection(et.getText().length());
        }
        new AlertDialog.Builder(this)
                .setTitle("升级检查地址")
                .setMessage("填 apk 的地址最省事，例：\n"
                        + "http://192.168.2.1:8082/tvplayer.apk\n\n"
                        + "GitHub 仓库地址也行，例：\n"
                        + "https://github.com/你的名字/tvplayer\n"
                        + "（读最新一次 Release，取里面的 .apk 附件）\n"
                        + "国内直连慢的话，前面加镜像前缀：\n"
                        + "https://ghfast.top/https://github.com/你的名字/tvplayer\n\n"
                        + "也可以填 version.json，内容：\n"
                        + "{\"versionCode\":318,\"versionName\":\"28.27\","
                        + "\"apk\":\"tvplayer.apk\",\"note\":\"改了什么\"}")
                .setView(et)
                .setPositiveButton("保存", (d, w) -> {
                    sp.edit().putString(UpdateChecker.KEY_URL,
                            et.getText().toString().trim()).apply();
                    refresh();
                })
                .setNegativeButton("取消", null)
                .show();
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
        TextView srcs = findViewById(R.id.srcsValue);
        if (srcs != null) {
            String s = sp.getString("sources", "");
            int n = 0;
            if (!isEmpty(s)) {
                for (String line : s.split("\\r?\\n")) {
                    if (!line.trim().isEmpty()) {
                        n++;
                    }
                }
            }
            srcs.setText("订阅列表（多源合并）\n"
                    + (n == 0 ? "（未设置，一行一个地址）" : n + " 个源，加载时合并成一张表"));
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
        TextView wm = findViewById(R.id.webmapUrlValue);
        if (wm != null) {
            String u = sp.getString("webmapUrl", "");
            int n = WebSource.mapSize();
            String base = isEmpty(u)
                    ? "（自动：主源同目录的 webmap.txt）"
                    : u;
            wm.setText("官网页映射表地址\n" + base
                    + "\n已载入 " + n + " 条映射"
                    + (n == 0 ? "，全按内置地址走" : ""));
        }
        TextView wsm = findViewById(R.id.btnWebSlotMem);
        if (wsm != null) {
            boolean on = sp.getBoolean("webSlotMem", true);
            int mem = 0;
            for (String k : sp.getAll().keySet()) {
                if (k.startsWith("webslot_")) {
                    mem++;
                }
            }
            wsm.setText((on ? "✓ 记住能播的官网页套" : "✕ 记住能播的官网页套")
                    + (on && mem > 0 ? "\n已记住 " + mem + " 个台" : ""));
        }
        TextView le = findViewById(R.id.lastError);        if (le != null) {
            String e = sp.getString("lastError", "");
            le.setText("最近一次播放错误\n" + (e.isEmpty() ? "无" : e));
        }
        TextView up = findViewById(R.id.btnUpdate);
        if (up != null) {
            String u = UpdateChecker.url(sp);
            up.setText("检测升级\n当前 v" + UpdateChecker.localVersionName(this)
                    + " · " + (u.isEmpty() ? "点这里设置检查地址" : u));
        }
    }

    private boolean isEmpty(String s) {
        return s == null || s.trim().isEmpty();
    }

    /**
     * 订阅列表：一行一个地址，加载时全部拉下来合并成一张频道表。
     * 同名台的多条来源会变成播放页可以左右键切换的线路。
     */
    private void editMergedSources() {
        final EditText et = new EditText(this);
        et.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE
                | InputType.TYPE_TEXT_VARIATION_URI);
        et.setMinLines(4);
        et.setGravity(android.view.Gravity.TOP | android.view.Gravity.START);
        String cur = sp.getString("sources", "");
        et.setText(cur == null ? "" : cur);
        if (et.getText().length() > 0) {
            et.setSelection(et.getText().length());
        }
        new AlertDialog.Builder(this)
                .setTitle("订阅列表（多源合并）")
                .setMessage("一行一个地址，加载时全部合并成一个频道表，\n"
                        + "同一个台有多个来源时自动变成左右键可切的线路。\n"
                        + "例：\n"
                        + "http://192.168.2.1:8082/router-tv.m3u\n"
                        + "http://192.168.2.1:8082/router-tv.txt\n"
                        + "留空表示不用这一项，仍按上面的主源/备用源走。")
                .setView(et)
                .setPositiveButton("保存", (d, w) -> {
                    sp.edit().putString("sources", et.getText().toString().trim())
                            .putInt("cfgVer", 2).apply();
                    refresh();
                })
                .setNegativeButton("取消", null)
                .show();
    }

    /**
     * 官网页映射表地址：跟直播源一样填一个完整地址就行。
     * 可以是 http(s) 地址，也可以是盒子本地路径（/sdcard/… 或 file:///…）。
     */
    private void editWebMapUrl() {
        final EditText et = new EditText(this);
        et.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI);
        String cur = sp.getString("webmapUrl", "");
        et.setText(cur == null ? "" : cur);
        et.setHint("http://192.168.2.1:8082/webmap.txt");
        if (et.getText().length() > 0) {
            et.setSelection(et.getText().length());
        }
        new AlertDialog.Builder(this)
                .setTitle("官网页映射表地址")
                .setMessage("填 webmap.txt 的地址，盒子启动时会自己去拉：\n"
                        + "· http 地址，例 http://192.168.2.1:8082/webmap.txt\n"
                        + "· 盒子本地文件，例 /sdcard/Android/data/com.iptv.tvplayer/files/webmap.txt\n"
                        + "留空＝自动去主源同目录找 webmap.txt。\n\n"
                        + "要多个地址就用 | 隔开，按顺序试，第一个成功就用：\n"
                        + "/sdcard/…/webmap.txt|http://192.168.2.1:8082/webmap.txt\n\n"
                        + "表里一行一条：台名=首选地址|备选地址，写 - 表示这个台不要官网页。")
                .setView(et)
                .setPositiveButton("保存并更新", (d, w) -> {
                    String v = et.getText().toString().trim();
                    // 偷懒只写 IP 也行：自动补 http:// 和 webmap.txt；多个地址各自补
                    v = MainActivity.normalizeMulti(v);
                    sp.edit().putString("webmapUrl", v).apply();
                    MainActivity.syncWebMapFromSettings();
                    refresh();
                    Toast.makeText(SettingsActivity.this,
                            v.isEmpty() ? "已改为自动查找" : "已保存：" + v,
                            Toast.LENGTH_LONG).show();
                })
                .setNegativeButton("取消", null)
                .show();
    }

    /** 直接在电视上改表内容（不用手机、不用服务器，改完立刻生效） */
    private void editWebMapText() {
        final EditText et = new EditText(this);
        et.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
        et.setMinLines(8);
        et.setGravity(android.view.Gravity.TOP | android.view.Gravity.START);
        String cur = sp.getString("webmap", "");
        et.setText(cur == null ? "" : cur);
        new AlertDialog.Builder(this)
                .setTitle("官网页映射表内容")
                .setMessage("一行一条：台名=首选地址|备选地址\n"
                        + "例：CCTV6电影=https://www.yangshipin.cn/tv/home?pid=600108442|https://tv.cctv.com/live/cctv6/\n"
                        + "写 - 表示这个台不要官网页。清空＝全按内置地址走。")
                .setView(et)
                .setPositiveButton("保存并生效", (d, w) -> {
                    String v = et.getText().toString();
                    sp.edit().putString("webmap", v).apply();
                    WebSource.loadMap(v);
                    if (MainActivity.INSTANCE != null) {
                        MainActivity.INSTANCE.reloadWebMapFromPref();
                    }
                    refresh();
                    Toast.makeText(SettingsActivity.this,
                            "已生效，共 " + WebSource.mapSize() + " 条", Toast.LENGTH_SHORT).show();
                })
                .setNegativeButton("取消", null)
                .show();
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

    /**
     * 手机扫码改源：本机起一个只讲表单的小网页，电视上出二维码。
     * 手机扫码就能改主源 / 备用源 / 备用源 2 / EPG，不用在遥控器上敲网址。
     */
    private void showQr() {
        final RemoteConfig rc = RemoteConfig.get(this);
        rc.start();
        final String url = rc.url();

        int size = (int) (getResources().getDisplayMetrics().density * 240);
        android.widget.ImageView iv = new android.widget.ImageView(this);
        android.graphics.Bitmap bmp = qrBitmap(url, size);
        if (bmp != null) {
            iv.setImageBitmap(bmp);
        }
        android.widget.LinearLayout box = new android.widget.LinearLayout(this);
        box.setOrientation(android.widget.LinearLayout.VERTICAL);
        box.setPadding(size / 6, size / 8, size / 6, 0);
        box.setGravity(android.view.Gravity.CENTER_HORIZONTAL);
        box.addView(iv);
        TextView tv = new TextView(this);
        tv.setText(url + "\n\n手机连同一个 Wi-Fi，扫码打开后改完点保存，电视自己重载频道。"
                + "\n（这个地址变了就重新扫一次）");
        tv.setTextSize(13);
        tv.setTextColor(0xFFAAAAAA);
        tv.setPadding(0, size / 12, 0, 0);
        tv.setGravity(android.view.Gravity.CENTER_HORIZONTAL);
        box.addView(tv);

        new AlertDialog.Builder(this)
                .setTitle("手机扫码改源")
                .setView(box)
                .setPositiveButton("知道了", null)
                .setNeutralButton("复制地址", (d, w) -> {
                    android.content.ClipboardManager cm = (android.content.ClipboardManager)
                            getSystemService(Context.CLIPBOARD_SERVICE);
                    cm.setPrimaryClip(android.content.ClipData.newPlainText("url", url));
                })
                .show();
    }

    private android.graphics.Bitmap qrBitmap(String text, int size) {
        try {
            com.google.zxing.qrcode.QRCodeWriter w = new com.google.zxing.qrcode.QRCodeWriter();
            com.google.zxing.common.BitMatrix m = w.encode(text,
                    com.google.zxing.BarcodeFormat.QR_CODE, size, size);
            int[] px = new int[size * size];
            for (int y = 0; y < size; y++) {
                for (int x = 0; x < size; x++) {
                    px[y * size + x] = m.get(x, y) ? 0xFF000000 : 0xFFFFFFFF;
                }
            }
            return android.graphics.Bitmap.createBitmap(px, size, size,
                    android.graphics.Bitmap.Config.ARGB_8888);
        } catch (Throwable e) {
            android.util.Log.i("PLAY", "二维码生成失败：" + e);
            return null;
        }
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
