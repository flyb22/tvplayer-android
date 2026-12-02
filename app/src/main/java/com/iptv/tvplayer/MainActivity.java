package com.iptv.tvplayer;

import android.Manifest;
import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.speech.RecognitionListener;
import android.speech.RecognizerIntent;
import android.speech.SpeechRecognizer;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.KeyEvent;
import android.view.View;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.TextView;
import android.widget.Toast;

import androidx.annotation.NonNull;
import androidx.annotation.Nullable;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.app.AppCompatActivity;
import androidx.media3.common.MediaItem;
import androidx.media3.common.MimeTypes;
import androidx.media3.common.PlaybackException;
import androidx.media3.common.Player;
import androidx.media3.datasource.DataSource;
import androidx.media3.datasource.okhttp.OkHttpDataSource;
import androidx.media3.exoplayer.DefaultRenderersFactory;
import androidx.media3.exoplayer.ExoPlayer;
import androidx.media3.exoplayer.mediacodec.MediaCodecInfo;
import androidx.media3.exoplayer.mediacodec.MediaCodecSelector;
import androidx.media3.exoplayer.mediacodec.MediaCodecUtil;
import androidx.media3.exoplayer.mediacodec.MediaCodecUtil.DecoderQueryException;
import androidx.media3.exoplayer.source.DefaultMediaSourceFactory;
import androidx.media3.ui.AspectRatioFrameLayout;
import androidx.media3.ui.PlayerView;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

public class MainActivity extends AppCompatActivity implements MenuOverlay.Host {

    /** 默认直播源留空：首次启动引导用户在设置页填写自己的清单地址 */
    private static final String DEFAULT_SRC = "";
    private static final String DEFAULT_BAK = "";
    private static final String PREF = "iptv";
    /** 默认节目单：全国频道 XMLTV，可用「接口设置 → EPG 接口」改掉 */
    private static final String DEFAULT_EPG = "https://epg.pw/xmltv/epg_CN.xml";
    private static final int CFG_VER = 2;
    private static final int REQ_SPEECH = 1001;
    private static final int REQ_MIC = 1002;
    private static final int REQ_SETTINGS = 1003;

    /** KEYCODE_VOICE_ASSIST：API 30 才有常量，低版本用数值判断 */
    private static final int KC_VOICE_ASSIST = 231;
    private static final int KC_SEARCH = 84;
    private static final int KC_ASSIST = 219;

    private ExoPlayer player;
    private PlayerView playerView;
    private ChannelAdapter adapter;
    private RecyclerView listView;
    private RecyclerView groupView;
    private GroupAdapter groupAdapter;
    /** 当前选中的分组，null = 全部 */
    private String currentGroup = null;
    /** 分组栏当前显示的名字，算宽度时要用 */
    private final List<String> groupLabels = new ArrayList<>();
    /** 首次加载完成后自动把焦点放到频道上，只做一次 */
    private boolean initialFocusDone = false;
    /** 同一个频道在清单里的多个源地址（同名多条），左右键切换 */
    private final List<Channel> srcList = new ArrayList<>();
    /** 同名频道的额外线路：从同服务的 txt 端点补来的地址 */
    private final java.util.Map<String, List<String>> extraLines = new java.util.HashMap<>();
    /** 靠频道 ID 猜出来的 proxy 地址，排在线路最后再试 */
    private final java.util.Set<String> guessedUrls = new java.util.HashSet<>();
    /** 按 ID 猜出来的线路：不在列表里显示，真实线路全挂了才拿出来兜底 */
    private final java.util.Map<String, List<String>> probeLines = new java.util.HashMap<>();
    /** 这个台这次已经试过的线路下标，换台清零，避免来回重试同一条 */
    private final java.util.Set<Integer> triedIdx = new java.util.HashSet<>();

    /** 由 /relay/xxx.m3u8 或 /xxx 这类地址推出 /proxy/xxx.m3u8（同一个服务自己代理，分片不会被 403） */
    private String proxyGuess(String u) {
        List<String> r = proxyGuesses(u);
        return r.isEmpty() ? null : r.get(0);
    }

    /** 猜出来的 proxy 地址可能有两条：本机 8082（主流播放器 那套）和服务自己的 1905 */
    private List<String> proxyGuesses(String u) {
        List<String> r = new ArrayList<>();
        if (u == null || u.isEmpty()) {
            return r;
        }
        try {
            android.net.Uri x = android.net.Uri.parse(u);
            String host = x.getHost();
            String path = x.getPath();
            if (host == null || path == null || path.contains("/proxy/")) {
                return r;
            }
            int i = path.lastIndexOf('/');
            if (i < 0 || i == path.length() - 1) {
                return r;
            }
            String id = path.substring(i + 1);
            if (id.endsWith(".m3u8")) {
                id = id.substring(0, id.length() - 5);
            }
            if (id.isEmpty() || id.contains(".") || "proxy".equals(id)) {
                return r;
            }
            for (String port : new String[]{"8082", "1905"}) {
                String g = "http://" + host + ":" + port + "/proxy/" + id + ".m3u8";
                if (!g.equals(u) && !r.contains(g)) {
                    r.add(g);
                }
            }
        } catch (Throwable ignored) {
        }
        return r;
    }
    private int srcIndex = 0;

    /* ---- 换台提示条 ---- */
    private View osdBar;
    private TextView osdNumber, osdName, osdLine, osdInfo;
    private final Runnable hideOsdTask = new Runnable() {
        @Override
        public void run() {
            if (osdBar != null) {
                osdBar.setVisibility(View.GONE);
            }
        }
    };
    private View sidebar;
    private Button btnMenu;
    private Button btnVoice;
    private Button btnSettings;
    private EditText searchBox;
    private TextView status;
    private TextView nowPlaying;
    private TextView voiceHint;

    private SpeechRecognizer sr;
    private OfflineAsr asr;
    private boolean listening = false;
    private BroadcastReceiver assistRx;

    private final List<Channel> all = new ArrayList<>();
    private final Handler ui = new Handler(Looper.getMainLooper());
    private Channel current;
    private String srcMain;
    private String srcBak = "";
    private String srcBak2 = "";                // 第二备用源：主源、备用源都挂了再试它
    private boolean usingBackup = false;
    private boolean usingBak2 = false;           // 当前清单是从「备用源 2」来的
    private String pendingName = null;
    private float volume = 1f;
    private float lastVolume = 1f;               // 静音前那次音量，取消静音用
    private boolean tvMode;
    private int retryCount = 0;

    /* ---- 返回键菜单里的各项设置 ---- */
    private MenuOverlay menu;
    private android.widget.VideoView sysView;   // 系统播放器引擎，兼容性最强
    private android.media.MediaPlayer sysMp;    // VideoView 内部的播放器，用来调音量
    private int engine = 0;                     // 0 ExoPlayer / 1 系统播放器（由 decoderMode 派生）
    private int decoderMode = 4;                // 0软解 1硬解 2原生 3内置 4智能 5自动 6兼容
    private boolean autoFallback = true;        // 「智能」：ExoPlayer 播不了时自动换系统播放器
    private boolean autoBackup = true;          // 主源全部失败后自动切备用源
    private boolean autoDowngraded = false;     // 本轮已自动降级到系统播放器
    private int resizeMode = 1;                 // 0 全屏 1 原始比例 2 16:9 3 4:3
    private boolean softDecode = false;         // 解码方式：false 自动 / true 优先软解
    private int timeoutSec = 15;                // 超时换源秒数，0 = 不换
    private final Set<String> hiddenGroups = new HashSet<>();
    private boolean showListOnStart = false;
    private boolean showInfo = false;    // 频道名浮层，默认不显示
    /** 多源线路口径：false=只算同一分组内的同名（对齐 主流播放器），true=整个清单同名都算 */
    private boolean mergeAllLines = true;

    /** 节目单：频道显示名 → 当前/下一档 */
    private final java.util.Map<String, EpgUtil.Now> epg = new java.util.HashMap<>();
    private final java.util.Map<String, EpgUtil.Now> epgMatchCache = new java.util.HashMap<>();
    private boolean epgLoading;
    /** 窗口播放：视频缩成中间一块，其余留给背景 */
    private boolean windowMode = false;
    private boolean showClock = false;          // 屏幕右上角显示时间
    private boolean listEpg = false;            // 频道列表第二行显示当前节目
    private boolean osdEpg = true;              // 换台提示条显示节目名
    private android.widget.TextView clockView;
    private boolean reverseStep = false;        // 换台反转：上下键方向对调
    private boolean crossGroup = false;          // 跨选分类：翻到组尾跳到相邻分组
    private boolean timeshift = false;           // 开启时移：确认键暂停，快退 30 秒
    private long lastScrollAt = 0;               // 最近一次滚轮时间，用来压掉滚轮带来的假点击
    private boolean debugInput = false;           // 输入诊断：滚轮/触摸时把事件码显示在屏幕上
    private float touchDownY = 0;                 // 最近一次按下位置，用来认「滚轮被换成轻扫」
    private long touchDownT = 0;
    private boolean volDragActive = false;        // 正在屏幕右侧上下拖动调音量
    private float volDragLastY = 0;
    private float volDragAccum = 0;               // 拖动累计位移，满 24 像素走一格
    private boolean chDragActive = false;         // 正在屏幕中部上下拖动换台
    private float chDragLastY = 0;
    private float chDragAccum = 0;                // 换台累计位移，满 80 像素换一台
    private boolean volDragged = false;           // 这一次按下真的拖动过（否则当点击）
    private boolean chDragged = false;
    private boolean menuDragActive = false;       // 设置面板开着时，这次按下用来滚左列
    private float menuDragLastY = 0;
    private float menuDragStartY = 0;
    private boolean menuScrolled = false;         // 这次手势确实滚动过（松开就不当点击）
    private int timeoutTries = 0;                // 这个台已经因为超时换过几次线路
    private int playSeq = 0;                     // 播放序号，用来作废过期的延时回调
    private boolean rememberLine = false;        // 记忆多源：记住每个台上次用的线路
    private String lastHeard = "";               // 这次语音听到的字，提示条上对照用
    private boolean voiceDone = false;           // 本轮语音已出结果/已判无声音，停刷电平条
    private final StringBuilder digitBuf = new StringBuilder();   // 数字键跳台累计
    private android.widget.LinearLayout digitOverlay;             // 屏幕正中的数字输入框
    private android.widget.TextView digitNumView, digitNameView;
    private boolean firstFrameShown = false;     // 这一条线路是否真的出画面了
    private boolean rememberLast = true;

    @Override
    protected void onCreate(@Nullable Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        setContentView(R.layout.activity_main);
        // 支持从外部直接点名开台：
        // adb shell am start -n com.iptv.tvplayer/.MainActivity --es channel 海南卫视
        try {
            String want = getIntent() == null ? null : getIntent().getStringExtra("channel");
            if (want != null && !want.trim().isEmpty()) {
                pendingName = want.trim();
            }
        } catch (Throwable ignored) {
        }
        // 兜底：有些设备把滚轮送在 DecorView 这一层，Activity 的分发口未必先拿到
        getWindow().getDecorView().setOnGenericMotionListener(
                new View.OnGenericMotionListener() {
                    @Override
                    public boolean onGenericMotion(View view, android.view.MotionEvent ev) {
                        if (ev.getAction() != android.view.MotionEvent.ACTION_SCROLL) {
                            return false;
                        }
                        if (pointerOverList(ev) || (menu != null && menu.isShowing())) {
                            return false;
                        }
                        float v = ev.getAxisValue(android.view.MotionEvent.AXIS_VSCROLL);
                        if (v == 0f) {
                            v = 1f;
                        }
                        doScrollVolume(v);
                        return true;
                    }
                });
        hideSystemBars();

        tvMode = getResources().getConfiguration().smallestScreenWidthDp >= 600;

        playerView = findViewById(R.id.playerView);
        listView = findViewById(R.id.listView);
        sidebar = findViewById(R.id.sidebar);
        btnMenu = findViewById(R.id.btnMenu);
        btnVoice = findViewById(R.id.btnVoice);
        searchBox = findViewById(R.id.searchInput);
        status = findViewById(R.id.status);
        nowPlaying = findViewById(R.id.nowPlaying);
        voiceHint = findViewById(R.id.voiceHint);
        btnSettings = findViewById(R.id.btnSettings);
        osdBar = findViewById(R.id.osdBar);
        osdNumber = findViewById(R.id.osdNumber);
        osdName = findViewById(R.id.osdName);
        osdLine = findViewById(R.id.osdLine);
        osdInfo = findViewById(R.id.osdInfo);

        player = buildPlayer();
        playerView.setPlayer(player);
        player.setVolume(volume);
        applyResize();

        // 系统播放器盖在 ExoPlayer 上面，两个引擎按需要切换显示
        sysView = new android.widget.VideoView(this);
        android.view.ViewGroup vp = (android.view.ViewGroup) playerView.getParent();
        android.widget.FrameLayout.LayoutParams vlp = new android.widget.FrameLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                android.view.ViewGroup.LayoutParams.MATCH_PARENT);
        vp.addView(sysView, Math.min(vp.indexOfChild(playerView) + 1, vp.getChildCount()), vlp);
        sysView.setVisibility(View.GONE);

        // 播放界面滚轮调音量：画面这块由 playerView / sysView / 它们的父容器各挂一道，
        // 指针落在画面上时事件被谁接住都能处理，不用只指望 Activity 那一层
        bindScrollVolume(playerView);
        bindScrollVolume(sysView);
        bindScrollVolume(vp);

        // 点一下画面也能叫出频道菜单（手机上最直觉，电视上确定键同理）
        // 用短按判定取代 onClick：鼠标滚轮在模拟器里常常被派发成一次点击，
        // 原来滚一下就弹菜单，就是这里吃到的
        View.OnTouchListener tapForMenu = new View.OnTouchListener() {
            private long downAt;
            private float downX;
            private float downY;
            private boolean moved;

            @Override
            public boolean onTouch(View v, android.view.MotionEvent e) {
                switch (e.getActionMasked()) {
                    case android.view.MotionEvent.ACTION_DOWN:
                        downAt = android.os.SystemClock.uptimeMillis();
                        downX = e.getX();
                        downY = e.getY();
                        moved = false;
                        return true;
                    case android.view.MotionEvent.ACTION_MOVE:
                        if (Math.abs(e.getX() - downX) > dp(12)
                                || Math.abs(e.getY() - downY) > dp(12)) {
                            moved = true;
                        }
                        return true;
                    case android.view.MotionEvent.ACTION_UP:
                        boolean quick = android.os.SystemClock.uptimeMillis() - downAt < 400;
                        boolean still = !moved && Math.abs(e.getX() - downX) <= dp(12)
                                && Math.abs(e.getY() - downY) <= dp(12);
                        // 刚滚过滚轮的抬起不算点击（模拟器会把滚轮派发成按下+抬起）
                        boolean justScrolled = android.os.SystemClock.uptimeMillis() - lastScrollAt < 500;
                        if (quick && still && !justScrolled) {
                            if (sidebar.getVisibility() == View.VISIBLE) {
                                hideSidebar();
                            } else {
                                showSidebar();
                            }
                        }
                        return true;
                    default:
                        return true;
                }
            }
        };
        playerView.setOnTouchListener(tapForMenu);
        sysView.setOnTouchListener(tapForMenu);

        // 屏幕右上角的时间，默认不显示，在「显示设置」里开
        clockView = new android.widget.TextView(this);
        clockView.setTextColor(0xFFFFFFFF);
        clockView.setTextSize(14f);
        clockView.setShadowLayer(4f, 0f, 1f, 0xCC000000);
        clockView.setPadding(dp(8), dp(2), dp(8), dp(2));
        android.widget.FrameLayout.LayoutParams clp = new android.widget.FrameLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.gravity = android.view.Gravity.TOP | android.view.Gravity.END;
        clp.topMargin = dp(14);
        clp.rightMargin = dp(18);
        vp.addView(clockView, clp);
        clockView.setVisibility(View.GONE);

        adapter = new ChannelAdapter(new ChannelAdapter.OnPick() {
            @Override
            public void onPick(Channel ch) {
                play(ch, false);
                // 选台后菜单自动收回去，直接看画面
                hideSidebar();
            }
        });
        listView.setLayoutManager(new LinearLayoutManager(this));
        listView.setAdapter(adapter);
        adapterSetEpg();
        // 让焦点落到具体频道条目上（不是列表容器），上下键才能一格一格换
        listView.setDescendantFocusability(android.view.ViewGroup.FOCUS_AFTER_DESCENDANTS);

        groupView = findViewById(R.id.groupView);
        groupAdapter = new GroupAdapter(new GroupAdapter.OnPick() {
            @Override
            public void onFocus(String group, int index) {
                // 焦点滑到哪个分组，右边就切到哪个分组的频道
                currentGroup = index == 0 ? null : group;
                filterChannels();
            }

            @Override
            public void onPick(String group, int index) {
                currentGroup = index == 0 ? null : group;
                filterChannels();
            }
        });
        groupView.setLayoutManager(new LinearLayoutManager(this));
        groupView.setAdapter(groupAdapter);
        groupView.setDescendantFocusability(android.view.ViewGroup.FOCUS_AFTER_DESCENDANTS);
        // 系统切换触摸模式时会吞掉第一下点击，这里自己按坐标兜底，点一下就切分组
        groupView.addOnItemTouchListener(new androidx.recyclerview.widget.RecyclerView.SimpleOnItemTouchListener() {
            private int pending = -1;
            private float downY = 0f;

            @Override
            public boolean onInterceptTouchEvent(@NonNull androidx.recyclerview.widget.RecyclerView rv,
                                                 @NonNull android.view.MotionEvent e) {
                switch (e.getActionMasked()) {
                    case android.view.MotionEvent.ACTION_DOWN: {
                        View child = rv.findChildViewUnder(e.getX(), e.getY());
                        pending = child == null ? -1 : rv.getChildAdapterPosition(child);
                        downY = e.getY();
                        break;
                    }
                    case android.view.MotionEvent.ACTION_MOVE:
                        // 手指是在滑列表，不是点，别顺手换分组
                        if (Math.abs(e.getY() - downY) > 40) {
                            pending = -1;
                        }
                        break;
                    case android.view.MotionEvent.ACTION_UP:
                        if (pending >= 0) {
                            groupAdapter.pickAt(pending);
                        }
                        pending = -1;
                        break;
                    case android.view.MotionEvent.ACTION_CANCEL:
                        pending = -1;
                        break;
                }
                return false;
            }
        });

        // 手指滑列表也算在操作，别滑到一半菜单自己没了
        RecyclerView.OnScrollListener keepAlive = new RecyclerView.OnScrollListener() {
            @Override
            public void onScrolled(@NonNull RecyclerView rv, int dx, int dy) {
                if (dx != 0 || dy != 0) {
                    scheduleSidebarHide();
                }
            }
        };
        listView.addOnScrollListener(keepAlive);
        groupView.addOnScrollListener(keepAlive);

        if (!tvMode) {
            sidebar.setVisibility(View.GONE);
            // 手机上点画面就能叫出菜单，右上角这个 ☰ 多余，收掉
            btnMenu.setVisibility(View.GONE);
        } else {
            btnMenu.setVisibility(View.GONE);
        }

        SharedPreferences sp = getSharedPreferences(PREF, MODE_PRIVATE);
        srcMain = sp.getString("src", DEFAULT_SRC);
        srcBak = sp.getString("srcBak", DEFAULT_BAK);
        srcBak2 = sp.getString("srcBak2", "");
        if (sp.getInt("cfgVer", 1) < CFG_VER) {
            // 旧版本配置迁移入口：目前只记录版本号，旧偏好原样保留
            sp.edit().putInt("cfgVer", CFG_VER).apply();
        }

        requestMicIfNeeded();
        registerAssistReceiver();

        btnMenu.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                toggleSidebar();
            }
        });
        btnVoice.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                startVoice();
            }
        });
        if (btnSettings != null) {
            btnSettings.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    startActivityForResult(
                            new Intent(MainActivity.this, SettingsActivity.class), REQ_SETTINGS);
                }
            });
        }

        searchBox.addTextChangedListener(new TextWatcher() {
            @Override
            public void beforeTextChanged(CharSequence s, int st, int c, int a) {
            }

            @Override
            public void onTextChanged(CharSequence s, int st, int b, int c) {
                filter(s == null ? "" : s.toString());
            }

            @Override
            public void afterTextChanged(Editable s) {
            }
        });

        loadSettings();
        menu = new MenuOverlay(this, this);

        if (srcMain == null || srcMain.trim().isEmpty()) {
            // 首次启动没有源：直接进设置页，避免电视上停在一片空白
            status.setText("请先填写直播源");
            startActivityForResult(new Intent(this, SettingsActivity.class), REQ_SETTINGS);
        } else {
            loadPlaylist(srcMain, srcBak, false);
        }
        initOfflineAsr();
        buildDigitOverlay();

        // 调试入口：--ez menu true 启动就直接把右侧设置面板拉出来
        // 调试入口：--es switchcard 湖南卫视 直接弹语音换台提示，用来核对样式
        try {
            if (getIntent() != null && getIntent().getStringExtra("switchcard") != null) {
                final String dbgName = getIntent().getStringExtra("switchcard");
                ui.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        showSwitchCard(dbgName);
                    }
                }, 1500);
            }
        } catch (Throwable ignored) {
        }
        try {
            if (getIntent() != null && getIntent().getBooleanExtra("menu", false)) {
                ui.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        openSettingsPanel();
                    }
                }, 1500);
            }
        } catch (Throwable ignored) {
        }
    }

    /* ---------------- 播放器构造 ---------------- */

    /** 「硬解」要的就是纯硬解，解码器回落到软解反而违背选择，所以只在别的模式下开回落 */
    private boolean allowDecoderFallback() {
        return decoderMode != 1;
    }

    /** 按当前解码方式选项构造 ExoPlayer */
    private ExoPlayer buildPlayer() {
        DataSource.Factory dsFactory =
                new OkHttpDataSource.Factory(HttpUtil.mediaClient());

        DefaultRenderersFactory rf = new DefaultRenderersFactory(this)
                // 「硬解」要求严格走硬件解码器，其它模式允许自动回落到别的解码器
                .setEnableDecoderFallback(allowDecoderFallback());
        if (softDecode) {
            rf.setMediaCodecSelector(new MediaCodecSelector() {
                @Override
                public List<MediaCodecInfo> getDecoderInfos(String mimeType,
                                                            boolean requiresSecureDecoder,
                                                            boolean requiresTunnelingDecoder)
                        throws DecoderQueryException {
                    List<MediaCodecInfo> found =
                            MediaCodecUtil.getDecoderInfos(mimeType, requiresSecureDecoder, false);
                    List<MediaCodecInfo> soft = new ArrayList<>();
                    List<MediaCodecInfo> hard = new ArrayList<>();
                    for (MediaCodecInfo info : found) {
                        if (info.softwareOnly) {
                            soft.add(info);
                        } else {
                            hard.add(info);
                        }
                    }
                    soft.addAll(hard);
                    return soft;
                }
            });
        }

        ExoPlayer p = new ExoPlayer.Builder(this)
                .setRenderersFactory(rf)
                .setMediaSourceFactory(new DefaultMediaSourceFactory(dsFactory))
                .build();
        p.addListener(new Player.Listener() {
            @Override
            public void onPlayerError(@NonNull PlaybackException error) {
                onPlaybackFailed(error);
            }

            /**
             * 关键：以前一进 STATE_READY 就把超时任务撤了。可 IPTV 的某些线路
             * 播放列表能打开、状态照样变 READY，分片却全是 404，画面一直黑，
             * 于是计时器早被撤掉、永远不换源。现在只有真出了第一帧才算播成功。
             */
            @Override
            public void onRenderedFirstFrame() {
                firstFrameShown = true;
                ui.removeCallbacks(srcTimeoutTask);
                rememberCurrentLine();
            }
        });
        return p;
    }

    /** 换了解码方式要重建播放器，回来继续播同一个频道 */
    private void rebuildPlayer() {
        Channel keep = current;
        playerView.setPlayer(null);
        player.release();
        player = buildPlayer();
        playerView.setPlayer(player);
        player.setVolume(volume);
        applyResize();
        if (keep != null) {
            play(keep, true);
        }
    }

    private void applyResize() {
        if (playerView == null) {
            return;
        }
        int mode = AspectRatioFrameLayout.RESIZE_MODE_FIT;
        if (resizeMode == 0) {
            // 全屏显示：铺满整块屏幕，不留黑边
            mode = AspectRatioFrameLayout.RESIZE_MODE_FILL;
        }
        playerView.setResizeMode(mode);
        applyWindowMode();
    }

    /* ---------------- 读取上次的设置 ---------------- */

    private void loadSettings() {
        SharedPreferences sp = getSharedPreferences(PREF, MODE_PRIVATE);
        resizeMode = sp.getInt("resizeModeV2", 1);
        softDecode = sp.getBoolean("softDecode", false);
        engine = sp.getInt("engine", 0);
        decoderMode = sp.getInt("decoderMode", -1);
        if (decoderMode < 0) {
            // 老版本设置迁移：系统播放器 → 原生；软解 → 软解；其余 → 智能
            if (engine == 1) {
                decoderMode = 2;
            } else if (softDecode) {
                decoderMode = 0;
            } else {
                decoderMode = 4;
            }
        }
        applyDecoderMode();
        timeoutSec = sp.getInt("timeoutSec", 15);
        if (timeoutSec <= 0) {
            timeoutSec = 15;   // 老版本「不自动换源」已取消，回到 15 秒
        }
        autoBackup = sp.getBoolean("autoBackup", true);
        showListOnStart = sp.getBoolean("showListOnStartV2", false);
        showInfo = sp.getBoolean("showInfoV2", false);
        rememberLast = sp.getBoolean("rememberLast", true);
        mergeAllLines = sp.getBoolean("mergeAllLines", true);
        windowMode = sp.getBoolean("windowMode", false);
        showClock = sp.getBoolean("showClock", false);
        listEpg = sp.getBoolean("listEpg", false);
        osdEpg = sp.getBoolean("osdEpg", true);
        reverseStep = sp.getBoolean("reverseStep", false);
        crossGroup = sp.getBoolean("crossGroup", false);
        rememberLine = sp.getBoolean("rememberLine", false);
        // 音量统一交给系统媒体流；播放器本身固定满档，避免两层衰减让声音偏小
        volume = 1f;
        debugInput = sp.getBoolean("debugInput", false);
        timeshift = sp.getBoolean("timeshift", false);
        android.util.Log.i("TS", "读到 timeshift=" + timeshift);
        hiddenGroups.clear();
        String hg = sp.getString("hiddenGroups", "");
        if (!hg.isEmpty()) {
            for (String g : hg.split("\u0001")) {
                if (!g.isEmpty()) {
                    hiddenGroups.add(g);
                }
            }
        }
        if (!showInfo && nowPlaying != null) {
            nowPlaying.setVisibility(View.GONE);
        }
        if (tvMode && sidebar != null) {
            if (!showListOnStart) {
                sidebar.setVisibility(View.GONE);
            } else if (sidebar.getVisibility() == View.VISIBLE) {
                // 启动时展开的列表，同样几秒没人动就自己收回去
                scheduleSidebarHide();
            }
        }
        ui.post(new Runnable() {
            @Override
            public void run() {
                applyWindowMode();
                applyClock();
            }
        });
    }

    private void saveSettings() {
        StringBuilder sb = new StringBuilder();
        for (String g : hiddenGroups) {
            if (sb.length() > 0) {
                sb.append('\u0001');
            }
            sb.append(g);
        }
        getSharedPreferences(PREF, MODE_PRIVATE).edit()
                .putInt("resizeModeV2", resizeMode)
                .putBoolean("softDecode", softDecode)
                .putInt("engine", engine)
                .putInt("decoderMode", decoderMode)
                .putInt("timeoutSec", timeoutSec)
                .putBoolean("showListOnStartV2", showListOnStart)
                .putBoolean("windowMode", windowMode)
                .putBoolean("showClock", showClock)
                .putBoolean("listEpg", listEpg)
                .putBoolean("osdEpg", osdEpg)
                .putBoolean("reverseStep", reverseStep)
                .putBoolean("crossGroup", crossGroup)
                .putBoolean("rememberLine", rememberLine)
                .putBoolean("timeshift", timeshift)
                .putBoolean("showInfoV2", showInfo)
                .putBoolean("rememberLast", rememberLast)
                .putFloat("volume", volume)
                .putString("hiddenGroups", sb.toString())
                .apply();
    }

    private void initOfflineAsr() {
        asr = new OfflineAsr(this);
        // 拼音表 2 万条，后台读，别卡启动
        new Thread(new Runnable() {
            @Override
            public void run() {
                VoiceCommand.initPinyin(getApplicationContext());
            }
        }).start();
        ui.postDelayed(new Runnable() {
            @Override
            public void run() {
                asr.load(new OfflineAsr.Callback() {
                    @Override
                    public void onReady() {
                        hideHint();
                        setAsrState("已就绪（离线）");
                        if (asr != null && !all.isEmpty()) {
                            asr.setGrammar(buildVoiceGrammar());
                        }
                    }

                    @Override
                    public void onError(String msg) {
                        setAsrState("加载失败：" + msg);
                        showHint("语音不可用：" + msg);   // 屏幕上也要看见，不能只留在设置页
                    }

                    @Override
                    public void onTip(String tip) {
                        // 识别过程中一直显示，识别结束由 showHint 定时隐藏
                        ui.removeCallbacks(hideHintTask);
                        if (tip != null && tip.startsWith("听到：")) {
                            lastHeard = tip.substring(3);
                        }
                        voiceHint.setText(tip);
                        voiceHint.setVisibility(View.VISIBLE);
                    }

                    @Override
                    public void onText(String text) {
                        lastHeard = "";
                        voiceDone = true;
                        duckForVoice(false);
                        ui.removeCallbacks(unduckTask);
                        // 认出结果就立刻把「请说频道名…」那行收掉，别在切台后还挂在画面上
                        ui.removeCallbacks(hideHintTask);
                        voiceHint.setVisibility(View.GONE);
                        applyCommand(VoiceCommand.parse(text, all));
                    }

                    @Override
                    public void onNoSpeech() {
                        lastHeard = "";
                        voiceDone = true;
                        duckForVoice(false);
                        ui.removeCallbacks(unduckTask);
                        voiceHint.setVisibility(View.GONE);
                        showHint("没听到能识别的台名：请靠近麦克风，直接说「中央三台」这样的台名");
                    }

                    @Override
                    public void onLevel(int level) {
                        // 已经出结果或已判定没声音，就别再刷电平条了，
                        // 否则屏幕上一直闪「麦克风没进声音」，像是卡死
                        if (voiceDone || asr == null || !asr.isListening()) {
                            return;
                        }
                        StringBuilder sb = new StringBuilder(
                                lastHeard.isEmpty() ? "请说频道名… " : "听到：" + lastHeard + "  ");
                        for (int i = 0; i < 10; i++) {
                            sb.append(i < level ? '█' : '─');
                        }
                        if (level == 0) {
                            sb.append("  麦克风没声音：查模拟器麦克风设置");
                        }
                        voiceHint.setText(sb.toString());
                        voiceHint.setVisibility(View.VISIBLE);
                        ui.removeCallbacks(hideHintTask);
                    }
                });
            }
        }, 800);
    }

    private void setAsrState(String s) {
        getSharedPreferences(PREF, MODE_PRIVATE).edit().putString("asrState", s).apply();
    }

    /** 语音词表：频道名 + 常用口令，识别时只往这些词上靠 */
    private java.util.List<String> buildVoiceGrammar() {
        java.util.LinkedHashSet<String> set = new java.util.LinkedHashSet<>();
        String[] cmds = {"上一个", "下一个", "上一台", "下一台", "换台", "声音大点", "声音小点",
                "大声点", "小声点", "调大", "调小", "静音", "取消静音", "播放", "暂停", "刷新"};
        for (String c : cmds) {
            set.add(c);
        }
        for (int i = 1; i <= 20; i++) {
            set.add("中央" + cnNum(i) + "台");
            set.add(cnNum(i) + "台");          // 口语常说「三台」「五台」
            set.add("央视" + cnNum(i) + "台");
            // 也认「CCTV3」这种说法：引擎按字母读音「西西提维三」去匹配
            set.add("CCTV" + i);
        }
        // 分组名进词表：说「少儿」「体育」直接进这一组。
        // 只收类型分组，地名分组（天津、北京…）不要——两个字太短，
        // 说「天津少儿」会先命中「天津」，反而切到天津卫视。
        String[] wantGroups = {"少儿", "体育", "影视", "电影", "新闻", "教育", "文旅",
                "综艺", "纪录", "音乐", "戏曲", "农业", "军事", "财经", "法治",
                "动漫", "卡通", "购物", "生活"};
        java.util.HashSet<String> groupOk = new java.util.HashSet<>();
        for (String g : wantGroups) {
            groupOk.add(g);
        }
        for (Channel c : all) {
            if (c.group != null) {
                String g = c.group.trim();
                if (groupOk.contains(g)) {
                    set.add(g);
                }
            }
        }
        // 先只放全名，一条不漏。短名/别名放后面补，否则频道一多，
        // 排在后面的台（浙江少儿、新疆少儿…）会被上限截掉，说死也认不出来
        java.util.List<String> shorts = new ArrayList<>();
        java.util.HashSet<String> names = new java.util.HashSet<>();
        for (Channel c : all) {
            if (c.name == null || c.name.isEmpty()) {
                continue;
            }
            String n = c.name.trim();
            if (n.isEmpty()) {
                continue;
            }
            if (names.add(n)) {
                set.add(n);
            }
            String shortName = n
                    .replaceAll("(频道|高清|超清|标清|HD|hd|4K|8K|1080|720)+$", "").trim();
            if (!shortName.equals(n) && shortName.length() >= 2) {
                shorts.add(shortName);
            }
        }
        for (String s : shorts) {
            if (set.size() >= 900) {
                break;
            }
            set.add(s);
        }
        return new ArrayList<>(set);
    }

    private String cnNum(int n) {
        String[] d = {"零", "一", "二", "三", "四", "五", "六", "七", "八", "九"};
        if (n < 10) {
            return d[n];
        }
        if (n < 20) {
            return "十" + (n % 10 == 0 ? "" : d[n % 10]);
        }
        return d[n / 10] + "十" + (n % 10 == 0 ? "" : d[n % 10]);
    }

    /* ---------- 说话时压低电视声 ---------- */

    private int duckPrevVolume = -1;   // 压低前的系统媒体音量，用完还原
    private void duckForVoice(boolean on) {
        android.media.AudioManager am = audio();
        if (am == null) {
            return;
        }
        try {
            if (on) {
                if (duckPrevVolume < 0) {
                    duckPrevVolume = am.getStreamVolume(android.media.AudioManager.STREAM_MUSIC);
                }
                am.setStreamVolume(android.media.AudioManager.STREAM_MUSIC, 0, 0);
            } else if (duckPrevVolume >= 0) {
                am.setStreamVolume(android.media.AudioManager.STREAM_MUSIC, duckPrevVolume, 0);
                duckPrevVolume = -1;
            }
        } catch (Throwable ignored) {
        }
    }

    private final Runnable unduckTask = new Runnable() {
        @Override
        public void run() {
            duckForVoice(false);
        }
    };

    /** 从设置页回来后重新读取源并加载 */
    private void reloadFromPref() {
        SharedPreferences sp = getSharedPreferences(PREF, MODE_PRIVATE);
        String m = sp.getString("src", DEFAULT_SRC);
        String b = sp.getString("srcBak", DEFAULT_BAK);
        if (m == null || m.trim().isEmpty()) {
            m = DEFAULT_SRC;
        }
        srcMain = m;
        srcBak = b == null ? "" : b;
        current = null;
        usingBackup = false;
        retryCount = 0;
        loadPlaylist(srcMain, srcBak, false);
    }

    private void requestMicIfNeeded() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M
                && checkSelfPermission(Manifest.permission.RECORD_AUDIO)
                != PackageManager.PERMISSION_GRANTED) {
            requestPermissions(new String[]{Manifest.permission.RECORD_AUDIO}, REQ_MIC);
        }
    }

    private void registerAssistReceiver() {
        if (assistRx != null) {
            return;
        }
        assistRx = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                startVoice();
            }
        };
        IntentFilter f = new IntentFilter();
        f.addAction(Intent.ACTION_ASSIST);
        f.addAction("android.speech.action.VOICE_SEARCH_HANDS_FREE");
        try {
            registerReceiver(assistRx, f);
        } catch (Exception e) {
            assistRx = null;
        }
    }

    @Override
    public void onRequestPermissionsResult(int requestCode, @NonNull String[] permissions,
                                           @NonNull int[] grantResults) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        if (requestCode == REQ_MIC) {
            hideHint();
        }
    }

    private boolean hasMic() {
        return Build.VERSION.SDK_INT < Build.VERSION_CODES.M
                || checkSelfPermission(Manifest.permission.RECORD_AUDIO)
                == PackageManager.PERMISSION_GRANTED;
    }

    private String voiceTip() {
        if (asr != null && asr.isReady()) {
            return "按住语音键说：中央五台 / 下一个 / 声音大点";
        }
        return "语音引擎准备中…";
    }

    /* ---------------- 清单加载（主源 → 备用源） ---------------- */

    private void loadPlaylist(final String main, final String bak, final boolean forceBackup) {
        status.setText(forceBackup ? "正在加载备用源…" : "正在加载主源…");
        new Thread(new Runnable() {
            @Override
            public void run() {
                List<Channel> list = null;
                boolean usedBak = false;
                boolean usedBak2 = false;
                String why = null;

                if (!forceBackup && main != null && !main.isEmpty()) {
                    try {
                        list = parseAndNormalize(main);
                    } catch (Exception e) {
                        why = e.getClass().getSimpleName()
                                + (e.getMessage() == null ? "" : "：" + e.getMessage());
                        list = null;
                    }
                    if (list != null && list.isEmpty()) {
                        list = null;
                        why = "主源内容为空";
                    }
                }

                if (list == null && bak != null && !bak.isEmpty()) {
                    ui.post(new Runnable() {
                        @Override
                        public void run() {
                            status.setText("主源不可用，切换备用源…");
                        }
                    });
                    try {
                        list = parseAndNormalize(bak);
                        usedBak = true;
                    } catch (Exception e) {
                        if (why == null) {
                            why = "备用源 " + e.getClass().getSimpleName();
                        }
                        list = null;
                    }
                    if (list != null && list.isEmpty()) {
                        list = null;
                        usedBak = false;
                    }
                }

                // 第二备用源：前两个都不行时才动它
                final String bak2 = getSharedPreferences(PREF, MODE_PRIVATE)
                        .getString("srcBak2", "");
                if (list == null && bak2 != null && !bak2.trim().isEmpty()) {
                    ui.post(new Runnable() {
                        @Override
                        public void run() {
                            status.setText("备用源不可用，切换备用源 2…");
                        }
                    });
                    try {
                        list = parseAndNormalize(bak2);
                        usedBak = true;
                        usedBak2 = true;
                    } catch (Exception e) {
                        if (why == null) {
                            why = "备用源2 " + e.getClass().getSimpleName();
                        }
                        list = null;
                    }
                    if (list != null && list.isEmpty()) {
                        list = null;
                        usedBak = false;
                        usedBak2 = false;
                    }
                }

                // 当前源里某些台只有一条线路（比如广西卫视只有 relay，上游一限流就没画面），
                // 去同一个服务的标准 txt 端点捞一份同名频道的地址，作为额外线路补进来。
                // 只补已有频道，不新增频道，列表不会变样
                extraLines.clear();
                if (list != null && !list.isEmpty()) {
                    for (String sup : supplementUrls(usedBak ? bak : main)) {
                        try {
                            List<Channel> ex = M3UParser.parse(httpGet(sup), sup);
                            java.util.Map<String, Channel> byName = new java.util.HashMap<>();
                            for (Channel c : list) {
                                if (c.name != null && !byName.containsKey(c.name)) {
                                    byName.put(c.name, c);
                                }
                            }
                            for (Channel e : ex) {
                                if (e.name == null || !byName.containsKey(e.name)) {
                                    continue;
                                }
                                List<String> l = extraLines.get(e.name);
                                if (l == null) {
                                    l = new ArrayList<>();
                                    extraLines.put(e.name, l);
                                }
                                if (e.url != null && !l.contains(e.url)) {
                                    l.add(e.url);
                                }
                            }
                        } catch (Throwable ignored) {
                            // 补充源不通就按原样播，不影响正常使用
                        }
                    }

                    // 同一个服务的 /proxy/{id}.m3u8 是按频道 ID 直出的标准 HLS，
                    // 有些台（海南卫视）列表里的地址都挂了，只有它还能出画面。
                    // 猜出来的地址单独放 probeLines：列表里不显示，
                    // 只有这个台的真实线路全试完还不出画面时，才拿出来兜底
                    guessedUrls.clear();
                    probeLines.clear();
                    java.util.Set<String> seen = new java.util.HashSet<>();
                    java.util.List<Channel> allChannels = new java.util.ArrayList<>(list);
                    // 真实地址集合：猜出来的东西如果本来就是真地址，就不必重复塞一遍
                    java.util.Set<String> real = new java.util.HashSet<>();
                    for (Channel c : allChannels) {
                        if (c.url != null) {
                            real.add(c.url);
                        }
                    }
                    for (List<String> l : extraLines.values()) {
                        if (l != null) {
                            real.addAll(l);
                        }
                    }
                    // 先按频道自己带的地址猜
                    for (Channel c : allChannels) {
                        addProbe(c.name, c.url, seen, real);
                    }
                    // 再按补进来的线路猜（海南卫视的内网地址就在这里）
                    for (java.util.Map.Entry<String, List<String>> e
                            : new java.util.ArrayList<>(extraLines.entrySet())) {
                        for (String u : new java.util.ArrayList<>(e.getValue())) {
                            addProbe(e.getKey(), u, seen, real);
                        }
                    }
                }

                final List<Channel> fl = list;
                final boolean fb = usedBak;
                final boolean fb2 = usedBak2;
                final String w1 = why;
                ui.post(new Runnable() {
                    @Override
                    public void run() {
                        if (fl == null) {
                            boolean noSrc = srcMain == null || srcMain.trim().isEmpty();
                            status.setText(noSrc ? "还没设置直播源"
                                    : ("源不可用" + (w1 == null ? "" : "：" + w1)));
                            toast(noSrc ? "还没有直播源，请在设置里填写清单地址"
                                    : ("主源和备用源都不可用，检查地址或网络"
                                    + (w1 == null ? "" : "\n" + w1)));
                            // 手机上没频道就什么都看不到，直接把侧栏（含设置 ⚙ 和搜索框）打开
                            if (!tvMode) {
                                showSidebar();
                            }
                            return;
                        }
                        usingBackup = fb;
                        usingBak2 = fb2;
                        all.clear();
                        all.addAll(fl);
                        refreshList();
                        // 词表跟着频道走，识别才有可能落在真实频道名上
                        if (asr != null) {
                            asr.setGrammar(buildVoiceGrammar());
                        }
                        loadEpg();
                        listView.requestFocus();

                        Channel target = null;
                        if (pendingName != null) {
                            target = findByName(fl, pendingName);
                            pendingName = null;
                        }
                        if (target == null && current != null) {
                            target = findByName(fl, current.name);
                        }
                        if (target == null && rememberLast) {
                            String last = getSharedPreferences(PREF, MODE_PRIVATE)
                                    .getString("lastChannel", "");
                            if (!last.isEmpty()) {
                                target = findByName(fl, last);
                            }
                        }
                        if (target == null) {
                            target = fl.get(0);
                        }
                        play(target, true);
                    }
                });
            }
        }).start();
    }

    /** 拉清单 + 播放地址规范化，一次做完 */
    private List<Channel> parseAndNormalize(String url) throws Exception {
        List<Channel> list = M3UParser.parse(httpGet(url), url);
        if (list != null) {
            for (Channel c : list) {
                c.url = normalizePlayUrl(c.url);
            }
        }
        return list;
    }

    /**
     * 1905 是 IPTV 容器的原始接口，给的是 `/{频道ID}` 这种非标准 HLS
     * （m3u8 里的相对路径按标准算会 404）。同一台机器的 8082 是它的 nginx 反代，
     * `/proxy/{频道ID}.m3u8` 输出的是标准 HLS，分片是本地相对路径。
     * 所以这里把 1905 的裸 ID 地址统一改写成 8082 的 proxy 地址。
     */
    private String normalizePlayUrl(String url) {
        if (url == null) {
            return "";
        }
        String u = url.trim();
        if (u.isEmpty() || u.contains("/proxy/") || u.contains("/relay/")) {
            return u;
        }
        java.util.regex.Matcher m = java.util.regex.Pattern
                .compile("^https?://([^/]+):1905/(\\d{4,})/?$")
                .matcher(u);
        if (m.matches()) {
            return "http://" + m.group(1) + ":8082/proxy/" + m.group(2) + ".m3u8";
        }
        return u;
    }

    private Channel findByName(List<Channel> list, String name) {
        if (name == null) {
            return null;
        }
        for (Channel c : list) {
            if (c.name.equals(name)) {
                return c;
            }
        }
        return null;
    }

    private String httpGet(String urlStr) throws Exception {
        HttpURLConnection conn = (HttpURLConnection) new URL(urlStr).openConnection();
        conn.setConnectTimeout(10000);
        conn.setReadTimeout(20000);
        conn.setRequestProperty("User-Agent", "IptvPlayer/1.0");
        conn.connect();
        StringBuilder sb = new StringBuilder();
        try (BufferedReader br = new BufferedReader(
                new InputStreamReader(conn.getInputStream(), "UTF-8"))) {
            String line;
            while ((line = br.readLine()) != null) {
                sb.append(line).append('\n');
            }
        } finally {
            conn.disconnect();
        }
        return sb.toString();
    }

    private void filter(String q) {
        if (q == null || q.trim().isEmpty()) {
            refreshList();
            return;
        }
        String nq = VoiceCommand.normalize(q);
        List<Channel> f = new ArrayList<>();
        for (Channel c : all) {
            if (c.group != null && hiddenGroups.contains(c.group)) {
                continue;
            }
            if (VoiceCommand.normalize(c.name).contains(nq) || c.group.contains(q.trim())) {
                f.add(c);
            }
        }
        adapter.submit(f);
        status.setText("筛选出 " + f.size() + " 个");
    }

    /* ---------------- 播放 ---------------- */

    private void play(Channel ch, boolean silent) {
        if (ch == null) {
            return;
        }
        // 每次播放开一个新序号：迟到的重连/换引擎回调靠它判断自己是否过期
        final int seq = ++playSeq;
        firstFrameShown = false;    // 新线路重新等首帧
        tsPaused = false;           // 换台/换线路都是重新播，别把时移暂停状态带过去
        if (!silent) {
            // 用户主动切台才算全新开始；自动重连不能清重试计数，
            // 否则「失败 → 重连 → 计数归零 → 再失败 → 再重连」会死循环
            retryCount = 0;
            autoDowngraded = false;
        }
        // 同名频道算同一个台的不同源，切源时不要把地址列表洗掉
        boolean sameChannel = current != null && current.name.equals(ch.name);
        if (sameChannel && srcList.indexOf(ch) >= 0) {
            srcIndex = srcList.indexOf(ch);
        } else {
            collectSources(ch);
            triedIdx.clear();   // 换了台，试过的线路记录作废
            timeoutTries = 0;   // 换了台，超时次数重新算
            // 记忆多源：这个台上次用哪条线路，这次接着用。
            // 注意不能跟着 silent 走：启动时自动播上一台带的就是 silent=true，
            // 之前记忆被一起跳过，所以每次开机都从第 1 条重新搜
            boolean remembered = false;
            if (rememberLine) {
                String want = getSharedPreferences(PREF, MODE_PRIVATE)
                        .getString("line_" + ch.name, "");
                if (!want.isEmpty()) {
                    for (int i = 0; i < srcList.size(); i++) {
                        if (want.equals(srcList.get(i).url)) {
                            srcIndex = i;
                            ch = srcList.get(i);
                            remembered = true;
                            break;
                        }
                    }
                }
            }
            // 有 proxy 线路就先走 proxy：relay 遇到上游限流只会甩一段文字回来。
            // 这一步必须真的换掉 ch，否则排序只是显示顺序变了，播放的还是原来那条。
            // 但如果这个台记着上次能播的线路，就别再从第 1 条重新试一遍
            if (!remembered && srcList.size() > 1 && srcList.get(0).url != null
                    && srcList.get(0).url.contains("/proxy/")
                    && !isGuessedOnly(srcList.get(0).url)) {
                srcIndex = 0;
                ch = srcList.get(0);
            }
        }
        triedIdx.add(srcIndex);
        current = ch;
        StringBuilder dbg = new StringBuilder("播放 ").append(ch.name)
                .append(" 线路 ").append(srcIndex + 1).append('/').append(srcList.size())
                .append(" → ").append(ch.url);
        for (Channel s : srcList) {
            dbg.append("\n  ").append(s.url);
        }
        android.util.Log.i("PLAY", dbg.toString());
        nowPlaying.setText(ch.name);
        adapter.setPlaying(ch);
        getSharedPreferences(PREF, MODE_PRIVATE).edit()
                .putString("lastChannel", ch.name).apply();

        if (engine == 1 || autoDowngraded) {
            playSystem(ch);
        } else {
            playerView.setVisibility(View.VISIBLE);
            if (sysView != null) {
                sysView.setVisibility(View.GONE);
            }
            playExo(ch);
        }

        ui.removeCallbacks(srcTimeoutTask);
        if (timeoutSec > 0) {
            ui.postDelayed(srcTimeoutTask, timeoutSec * 1000L);
        }
        if (!silent) {
            showOsd(ch);
        }
    }

    /** 换台时底部闪一条：频道号、频道名、这有几条线路 */
    private void showOsd(Channel ch) {
        if (osdBar == null || ch == null) {
            return;
        }
        List<Channel> data = adapter.getData();
        int idx = data == null ? -1 : data.indexOf(ch);
        if (idx < 0 && data != null && ch.name != null) {
            for (int i = 0; i < data.size(); i++) {
                if (ch.name.equals(data.get(i).name)) {
                    idx = i;
                    break;
                }
            }
        }
        if (osdNumber != null) {
            osdNumber.setText(idx >= 0 ? String.valueOf(idx + 1) : "");
        }
        if (osdName != null) {
            osdName.setText(ch.name);
        }
        if (osdInfo != null) {
            EpgUtil.Now n = osdEpg ? epgMatch(ch.name) : null;
            if (n != null && n.cur != null && !n.cur.isEmpty()) {
                String info = "正在播放：" + n.cur;
                if (n.next != null && !n.next.isEmpty()) {
                    info += "   ·   下一档：" + n.next;
                }
                osdInfo.setText(info);
            } else {
                osdInfo.setText("正在播放 · " + ch.group);
            }
        }
        if (osdLine != null) {
            if (srcList.size() > 1) {
                osdLine.setText("线路 " + (srcIndex + 1) + "/" + srcList.size() + "   ◀ ▶ 切换");
                osdLine.setVisibility(View.VISIBLE);
            } else {
                osdLine.setText("");
                osdLine.setVisibility(View.GONE);
            }
        }
        osdBar.setVisibility(View.VISIBLE);
        ui.removeCallbacks(hideOsdTask);
        ui.postDelayed(hideOsdTask, 3000);
    }

    /**
     * 只有「同一个分组里、同一个频道名」写了多条地址，才算这个台的多条线路。
     * 不同分组里有同名频道（央视频/卫视/上海 各有一个东方卫视）是各自独立的台，
     * 不能算成 3 条线路——主流播放器 也是这么认的。
     */
    /** 补充线路的候选端点：主流播放器 用的是 8082/txt，服务自己还有 1905/txt */
    private List<String> supplementUrls(String base) {
        List<String> r = new ArrayList<>();
        if (base == null || base.isEmpty()) {
            return r;
        }
        try {
            android.net.Uri u = android.net.Uri.parse(base);
            String host = u.getHost();
            if (host == null || host.isEmpty()) {
                return r;
            }
            for (String port : new String[]{"8082", "1905"}) {
                String s = "http://" + host + ":" + port + "/txt";
                if (!r.contains(s)) {
                    r.add(s);
                }
            }
        } catch (Throwable ignored) {
        }
        return r;
    }

    /** 记一条按 ID 猜出来的备用线路 */
    private void addProbe(String name, String url, java.util.Set<String> seen,
                          java.util.Set<String> real) {
        if (name == null || url == null) {
            return;
        }
        for (String g : proxyGuesses(url)) {
            if (g == null || !seen.add(g) || real.contains(g)) {
                continue;
            }
            guessedUrls.add(g);
            List<String> l = probeLines.get(name);
            if (l == null) {
                l = new ArrayList<>();
                probeLines.put(name, l);
            }
            if (!l.contains(g)) {
                l.add(g);
            }
        }
    }

    /**
     * 真实线路全试完还不出画面，把猜出来的备用线路接进 srcList 再试。
     * 返回有没有加进来。
     */
    private boolean addProbeLines() {
        if (current == null || current.name == null) {
            return false;
        }
        List<String> p = probeLines.get(current.name);
        if (p == null || p.isEmpty()) {
            return false;
        }
        boolean added = false;
        android.util.Log.i("PLAY", "真实线路全挂了，启用 " + p.size() + " 条探测线路（" + current.name + "）");
        for (String u : new ArrayList<>(p)) {
            boolean dup = false;
            for (Channel s : srcList) {
                if (u.equals(s.url)) {
                    dup = true;
                    break;
                }
            }
            if (!dup) {
                srcList.add(new Channel(current.name, current.logo, current.group, u));
                added = true;
            }
        }
        p.clear();
        return added;
    }

    private void collectSources(Channel ch) {
        srcList.clear();
        srcIndex = 0;
        if (ch == null) {
            return;
        }
        for (Channel c : all) {
            if (!ch.name.equals(c.name)) {
                continue;
            }
            // 同名频道是否跨分组算一个台的多条线路，由偏好里的开关决定。
            // 湖南卫视就是典型：央视频分组 1 条、卫视分组 4 条。
            // 关掉时只认同分组，站在央视频那条上就只看见 1 条线路，换源和左右键都不起作用；
            // 默认打开，跨组一起去重，湖南卫视就有 4 条可切。
            if (!mergeAllLines && !sameGroup(ch.group, c.group)) {
                continue;
            }
            boolean dup = false;
            for (Channel s : srcList) {
                if (s.url != null && s.url.equals(c.url)) {
                    dup = true;
                    break;
                }
            }
            if (dup) {
                continue;
            }
            if (c == ch || (c.url != null && c.url.equals(ch.url))) {
                srcIndex = srcList.size();
            }
            srcList.add(c);
        }
        if (srcList.isEmpty()) {
            srcList.add(ch);
        }
        // 补充线路（来自同服务的 txt 端点）。
        // 这些通常是别的分组/别的端口上的同名台，跟「合并同名台线路」是同一件事，
        // 所以跟着开关走：关掉就只用当前分组里写的那几条
        List<String> extra = extraLines.get(ch.name);
        if (extra != null && mergeAllLines) {
            for (String u : extra) {
                boolean dup2 = false;
                for (Channel s : srcList) {
                    if (s.url != null && s.url.equals(u)) {
                        dup2 = true;
                        break;
                    }
                }
                if (!dup2 && u != null) {
                    srcList.add(new Channel(ch.name, ch.logo, ch.group, u));
                }
            }
        }
        // 真实代理线路比 relay 稳（relay 遇到上游限流会直接甩一段文字），排最前；
        // 靠 ID 猜出来的 proxy 只是最后一根稻草，排最后
        java.util.Collections.sort(srcList, new java.util.Comparator<Channel>() {
            @Override
            public int compare(Channel a, Channel b) {
                return rank(a) - rank(b);
            }

            private int rank(Channel c) {
                String u = c.url == null ? "" : c.url;
                if (isGuessedOnly(u)) {
                    return 3;
                }
                if (u.contains("/proxy/")) {
                    return 0;
                }
                // relay 最不稳（上游一限流就甩一段文字回来），放到普通线路后面
                return u.contains("/relay/") ? 2 : 1;
            }
        });
        int pos = srcList.indexOf(ch);
        if (pos >= 0) {
            srcIndex = pos;
        }
    }

    private static boolean sameGroup(String a, String b) {
        if (a == null) {
            return b == null;
        }
        return a.equals(b);
    }

    /** 这个地址是不是源里本来就有的（不是我们按 ID 猜出来的） */
    private boolean isFromSource(String u) {
        if (u == null) {
            return false;
        }
        for (Channel c : all) {
            if (u.equals(c.url)) {
                return true;
            }
        }
        for (List<String> l : extraLines.values()) {
            if (l != null && l.contains(u)) {
                return true;
            }
        }
        return false;
    }

    /** 纯粹是猜出来的线路：既在猜测集合里，又不在源里 */
    private boolean isGuessedOnly(String u) {
        return u != null && guessedUrls.contains(u) && !isFromSource(u);
    }

    /**
     * 下一条该试哪条：先挑还没试过的真实 proxy（最稳），
     * 没有就顺序往下。全都试过返回 -1。
     */
    private int nextBestSource() {
        if (srcList.size() <= 1) {
            return -1;
        }
        if (triedIdx.size() >= srcList.size()) {
            return -1;
        }
        for (int i = 0; i < srcList.size(); i++) {
            if (triedIdx.contains(i)) {
                continue;
            }
            String u = srcList.get(i).url == null ? "" : srcList.get(i).url;
            if (u.contains("/proxy/") && !isGuessedOnly(u)) {
                return i;
            }
        }
        for (int i = 1; i <= srcList.size(); i++) {
            int k = (srcIndex + i) % srcList.size();
            if (!triedIdx.contains(k)) {
                return k;
            }
        }
        return -1;
    }

    /**
     * 真出画面了才把这条线路记下来。
     * 之前是在「换到下一条」时就写，结果记忆里经常存着一条播不出来的地址，
     * 下次点回来又从那条开始踩一遍坑。
     */
    private void rememberCurrentLine() {
        if (!rememberLine || current == null || current.name == null || current.url == null) {
            return;
        }
        getSharedPreferences(PREF, MODE_PRIVATE).edit()
                .putString("line_" + current.name, current.url).apply();
        android.util.Log.i("PLAY", "记住 " + current.name + " → " + current.url);
    }

    /** 左右键切线路，只有一个源就返回 false 让按键走时移 */
    private boolean switchSource(int dir) {
        // 列表可能因为换源、刷新而和当前台脱节，先按当前台重算一次，保证线路是全的
        if (current != null) {
            collectSources(current);
        }
        if (srcList.size() <= 1) {
            return false;
        }
        int next = (srcIndex + dir + srcList.size()) % srcList.size();
        if (next == srcIndex) {
            return false;
        }
        Channel t = srcList.get(next);
        srcIndex = next;
        triedIdx.add(next);
        timeoutTries = 0;   // 手动换的线路，超时计数重新算
        // 线路要等真出画面才记（见 rememberCurrentLine），这里不写，
        // 否则随手按两下左右键就把记忆改成一条播不出来的地址
        play(t, true);
        // 切线路后提示条继续留在屏幕上，把线路号刷新一下
        showOsd(t);
        return true;
    }

    /** ExoPlayer 通路 */
    private void playExo(Channel ch) {
        MediaItem.Builder b = new MediaItem.Builder().setUri(ch.url);
        String u = ch.url.toLowerCase();
        if (u.contains(".m3u8")) {
            b.setMimeType(MimeTypes.APPLICATION_M3U8);
        } else if (u.contains(".flv")) {
            b.setMimeType(MimeTypes.VIDEO_FLV);
        }
        player.setMediaItem(b.build());
        player.prepare();
        player.play();
    }

    /** 系统播放器通路：老盒子上对连续 TS / 私有协议流更宽容 */
    private void playSystem(Channel ch) {
        try {
            player.stop();
        } catch (Exception ignored) {
        }
        try {
            sysView.stopPlayback();
        } catch (Exception ignored) {
        }
        playerView.setVisibility(View.GONE);
        sysView.setVisibility(View.VISIBLE);
        sysView.setOnPreparedListener(new android.media.MediaPlayer.OnPreparedListener() {
            @Override
            public void onPrepared(android.media.MediaPlayer mp) {
                sysMp = mp;
                try {
                    mp.setVolume(volume, volume);   // 接住上次记住的音量
                } catch (Throwable ignored) {
                }
                mp.setLooping(false);
                // 内置：按原画面完整显示（不裁剪）；原生：交给系统默认铺满策略
                try {
                    mp.setVideoScalingMode(decoderMode == 3
                            ? android.media.MediaPlayer.VIDEO_SCALING_MODE_SCALE_TO_FIT
                            : android.media.MediaPlayer.VIDEO_SCALING_MODE_SCALE_TO_FIT_WITH_CROPPING);
                } catch (Throwable ignored) {
                }
                sysView.start();
            }
        });
        // 系统播放器也按「真出第一帧」算成功，onPrepared 不代表有画面
        sysView.setOnInfoListener(new android.media.MediaPlayer.OnInfoListener() {
            @Override
            public boolean onInfo(android.media.MediaPlayer mp, int what, int extra) {
                if (what == android.media.MediaPlayer.MEDIA_INFO_VIDEO_RENDERING_START) {
                    firstFrameShown = true;
                    ui.removeCallbacks(srcTimeoutTask);
                    rememberCurrentLine();
                }
                return false;
            }
        });
        sysView.setOnErrorListener(new android.media.MediaPlayer.OnErrorListener() {
            @Override
            public boolean onError(android.media.MediaPlayer mp, int what, int extra) {
                handleFail("系统播放器 what=" + what + " extra=" + extra);
                return true;
            }
        });
        sysView.setVideoURI(android.net.Uri.parse(ch.url));
    }

    private void onPlaybackFailed(PlaybackException error) {
        handleFail(describe(error));
    }

    /** 两种引擎的失败统一走这里：先重连，再切备用源，然后换引擎，最后把原因显示出来 */
    private void handleFail(String detail) {
        String url = current == null ? "" : current.url;
        getSharedPreferences(PREF, MODE_PRIVATE).edit()
                .putString("lastError", (current == null ? "?" : current.name)
                        + " → " + detail + "\n" + url)
                .apply();
        // 还有别的线路可换时直接换，不再花一两秒重连同一条；
        // 只有单线路的台才值得原地重连一次（多线路的台连续切换才快得起来）
        int nextLine = nextBestSource();
        boolean moreLines = nextLine >= 0;
        if (retryCount < 1 && !moreLines) {
            retryCount++;
            showHint("重连中…（" + (current == null ? "" : current.name) + "）");
            final int seq = playSeq;
            ui.postDelayed(new Runnable() {
                @Override
                public void run() {
                    // 期间用户换过台或已经换过线路，这次重连就作废
                    if (current != null && seq == playSeq) {
                        play(current, true);
                    }
                }
            }, 1200L * retryCount);
            return;
        }
        // 这条线路真播不了：先换这个台的下一条线路（湖南卫视这种有 4 条线路的台）
        if (nextLine < 0 && addProbeLines()) {
            nextLine = nextBestSource();
        }
        int next = nextLine;
        if (next >= 0) {
            timeoutTries++;
            Channel t = srcList.get(next);
            srcIndex = next;
            triedIdx.add(next);
            retryCount = 0;
            showHint("这条线路播不了，换线路 " + (next + 1) + "/" + srcList.size());
            play(t, true);
            return;
        }
        timeoutTries = 0;
        if (autoBackup && !usingBackup && srcBak != null && !srcBak.isEmpty()) {
            showHint("主源播放失败，切换备用源…");
            if (current != null) {
                pendingName = current.name;
            }
            usingBackup = true;
            retryCount = 0;
            loadPlaylist(srcMain, srcBak, true);
            return;
        }
        // 「智能」才会自动换系统播放器；软解/硬解/自动/兼容 严格按所选，不偷偷换引擎
        if (engine == 0 && autoFallback && !autoDowngraded) {
            autoDowngraded = true;
            showHint("这个源 ExoPlayer 播不了，自动换系统播放器…");
            retryCount = 0;
            final int seq = playSeq;
            ui.postDelayed(new Runnable() {
                @Override
                public void run() {
                    if (current != null && seq == playSeq) {
                        play(current, true);
                    }
                }
            }, 1000);
            return;
        }
        // 全都试过了，把真实原因显示出来。
        // 有些线路失败不是播放器的问题，是源站直接回了一段文字（比如「官方 CDN 刚回 403」），
        // 那就把源站原话捞出来给用户看，比 what=1 extra=-1004 有用得多
        explainFailure(current, detail);
    }

    private void explainFailure(final Channel ch, final String detail) {
        if (ch == null || ch.url == null) {
            showFail(detail);
            return;
        }
        new Thread(new Runnable() {
            @Override
            public void run() {
                String reason = null;
                java.net.HttpURLConnection conn = null;
                try {
                    conn = (java.net.HttpURLConnection) new java.net.URL(ch.url).openConnection();
                    conn.setConnectTimeout(4000);
                    conn.setReadTimeout(4000);
                    conn.setRequestProperty("Range", "bytes=0-255");
                    int code = conn.getResponseCode();
                    java.io.InputStream is = code >= 400 ? conn.getErrorStream() : conn.getInputStream();
                    byte[] buf = new byte[256];
                    int n = is == null ? 0 : is.read(buf);
                    if (is != null) {
                        is.close();
                    }
                    if (n > 0) {
                        String body = new String(buf, 0, n, "UTF-8").trim();
                        // 正常的 HLS 一定以 #EXTM3U 开头；不是就说明源站没给视频流
                        if (!body.startsWith("#EXT")) {
                            int cut = body.indexOf('\n');
                            if (cut > 0) {
                                body = body.substring(0, cut).trim();
                            }
                            if (body.length() > 50) {
                                body = body.substring(0, 50) + "…";
                            }
                            reason = "源站回了：" + body;
                        }
                    }
                } catch (Throwable ignored) {
                } finally {
                    if (conn != null) {
                        conn.disconnect();
                    }
                }
                final String r = reason;
                ui.post(new Runnable() {
                    @Override
                    public void run() {
                        showFail(r == null ? detail : r);
                    }
                });
            }
        }, "fail-probe").start();
    }

    private void showFail(String text) {
        voiceHint.setText("播放失败：" + text);
        voiceHint.setVisibility(View.VISIBLE);
        ui.removeCallbacks(hideHintTask);
        ui.postDelayed(hideHintTask, 9000);
    }

    /** 把 ExoPlayer 的错误码和底层原因拼成一句人能看懂的话 */
    private String describe(PlaybackException e) {
        StringBuilder sb = new StringBuilder(e.getErrorCodeName());
        Throwable c = e.getCause();
        int depth = 0;
        while (c != null && depth < 2) {
            sb.append(" ← ").append(c.getClass().getSimpleName());
            String m = c.getMessage();
            if (m != null && !m.isEmpty()) {
                if (m.length() > 80) {
                    m = m.substring(0, 80) + "…";
                }
                sb.append(": ").append(m);
            }
            c = c.getCause();
            depth++;
        }
        return sb.toString();
    }

    private void step(int delta) {
        if (reverseStep) {
            delta = -delta;
        }
        List<Channel> list = adapter.getData();
        if (list.isEmpty()) {
            return;
        }
        int size = list.size();
        int i = indexOfCurrent(list);
        int next = i + delta;
        if (next < 0 || next >= size) {
            // 跨选分类：本组翻到头了，接着翻相邻分组的头/尾
            if (crossGroup && jumpAdjacentGroup(delta)) {
                return;
            }
            next = (next + size) % size;
        }
        play(list.get(next), false);
        listView.scrollToPosition(next);
    }

    /** 当前频道在列表里的位置（列表按同名合并过，第二条线路要按名字认回那一行） */
    private int indexOfCurrent(List<Channel> list) {
        if (current == null) {
            return -1;
        }
        int i = list.indexOf(current);
        if (i >= 0) {
            return i;
        }
        if (current.name != null) {
            for (int k = 0; k < list.size(); k++) {
                if (current.name.equals(list.get(k).name)) {
                    return k;
                }
            }
        }
        return -1;
    }

    /** 切到相邻分组的最后一个（往上翻）或第一个（往下翻）频道 */
    private boolean jumpAdjacentGroup(int delta) {
        List<String> gs = groupLabels;
        if (gs == null || gs.size() <= 1) {
            return false;
        }
        int gi = currentGroup == null ? 0 : gs.indexOf(currentGroup);
        if (gi < 0) {
            gi = 0;
        }
        int next = gi + delta;
        if (next < 0) {
            next = gs.size() - 1;
        }
        if (next >= gs.size()) {
            next = 0;
        }
        String g = gs.get(next);
        currentGroup = "全部".equals(g) ? null : g;
        refreshList();
        List<Channel> list = adapter.getData();
        if (list.isEmpty()) {
            return false;
        }
        int idx = delta > 0 ? 0 : list.size() - 1;
        play(list.get(idx), false);
        listView.scrollToPosition(idx);
        return true;
    }

    /* ---------------- 时移 ---------------- */

    private boolean tsPaused = false;

    private void resumePlayback() {
        try {
            if (engine == 1) {
                if (sysView != null && !sysView.isPlaying()) {
                    sysView.start();
                }
            } else if (player != null && !player.isPlaying()) {
                player.play();
            }
        } catch (Throwable ignored) {
        }
        tsPaused = false;
    }

    private void toggleTimeshiftPause() {
        if (engine == 1) {
            if (sysView == null) {
                return;
            }
            if (sysView.isPlaying()) {
                sysView.pause();
                tsPaused = true;
                showHint("已暂停（时移）");
            } else {
                sysView.start();
                tsPaused = false;
                showHint("继续播放");
            }
            return;
        }
        if (player == null) {
            return;
        }
        if (player.isPlaying()) {
            player.pause();
            tsPaused = true;
            showHint("已暂停（时移）");
        } else {
            player.play();
            tsPaused = false;
            showHint("继续播放");
        }
    }

    private void seekBy(long ms) {
        if (engine == 1) {
            showHint("系统播放器不支持时移跳转，请用 ExoPlayer 解码");
            return;
        }
        if (player == null) {
            return;
        }
        try {
            long pos = player.getCurrentPosition() + ms;
            long dur = player.getDuration();
            if (dur > 0) {
                pos = Math.min(pos, dur - 1000);
            }
            player.seekTo(Math.max(0L, pos));
            showHint(ms < 0 ? "快退 30 秒" : "前进 30 秒");
        } catch (Throwable ignored) {
        }
    }

    /** 滚轮调系统媒体音量：两个播放引擎都吃这一套，跟电视遥控器音量键一致 */
    private void nudgeSystemVolume(int dir) {
        android.media.AudioManager am =
                (android.media.AudioManager) getSystemService(android.content.Context.AUDIO_SERVICE);
        if (am == null) {
            return;
        }
        try {
            int max = am.getStreamMaxVolume(android.media.AudioManager.STREAM_MUSIC);
            int cur = am.getStreamVolume(android.media.AudioManager.STREAM_MUSIC);
            int next = Math.max(0, Math.min(max, cur + dir));
            am.setStreamVolume(android.media.AudioManager.STREAM_MUSIC, next, 0);
            showHint("系统音量 " + Math.round(next * 100f / max) + "%");
        } catch (Throwable ignored) {
        }
    }

    /**
     * 触摸/鼠标按下也算「有人在操作」：
     * 左侧频道菜单重新数 8 秒，右侧设置面板重新数 10 秒。
     * 放在 dispatch 这一层，分组栏、频道列表、搜索框的点击都能覆盖到。
     */
    @Override
    public boolean dispatchTouchEvent(android.view.MotionEvent ev) {
        int act = ev.getActionMasked();
        boolean overList = (sidebar != null && sidebar.getVisibility() == View.VISIBLE
                && pointerOverList(ev));
        if (act == android.view.MotionEvent.ACTION_DOWN) {
            touchDownY = ev.getY();
            touchDownT = android.os.SystemClock.uptimeMillis();
            // 屏幕右侧四分之一：按住上下滑就是调音量（电脑上按住左键拖、手机上手指拖都一样）
            float w = getWindow().getDecorView().getWidth();
            float x = ev.getX();
            boolean free = !overList && w > 0 && (menu == null || !menu.isShowing());
            volDragActive = free && x >= w * 0.72f;
            chDragActive = free && x >= w * 0.28f && x < w * 0.72f;
            volDragLastY = ev.getY();
            volDragAccum = 0f;
            chDragLastY = ev.getY();
            chDragAccum = 0f;
            volDragged = false;
            chDragged = false;
            // 设置面板开着时，滚轮在 MuMu 上会被转成一次短促的 DOWN→UP 轻扫，
            // 这原本被当成「调音量」的手势。这里单独接管：一律拿去找菜单左列滚动。
            menuDragActive = (menu != null && menu.isShowing());
            menuDragLastY = ev.getY();
            menuDragStartY = ev.getY();
            menuScrolled = false;
            if (debugInput) {
                showHint("触摸 a=0 x=" + Math.round(x) + " y=" + Math.round(ev.getY())
                        + (volDragActive ? " 音量拖动" : chDragActive ? " 换台拖动" : ""));
            }
        } else if (act == android.view.MotionEvent.ACTION_MOVE && menuDragActive) {
            float dy = ev.getY() - menuDragLastY;
            menuDragLastY = ev.getY();
            if (menu != null && Math.abs(dy) >= 1f) {
                menu.scrollPanel(-Math.round(dy));
                menuScrolled = true;
            }
            // 菜单开着时一律不给画面：既不放去调音量，也不让它变成一次点击
            return true;
        } else if (act == android.view.MotionEvent.ACTION_MOVE && volDragActive) {
            volDragAccum += ev.getY() - volDragLastY;
            volDragLastY = ev.getY();
            // 每滑 24 像素一格，来回滑都不会卡死
            while (volDragAccum >= 24f) {
                volDragAccum -= 24f;
                volDragged = true;
                stepStream(-1);
            }
            while (volDragAccum <= -24f) {
                volDragAccum += 24f;
                volDragged = true;
                stepStream(1);
            }
            return true;
        } else if (act == android.view.MotionEvent.ACTION_MOVE && chDragActive) {
            // 中部换台不看距离，一次手势只换一台，这里只记有没有真滑过
            if (Math.abs(ev.getY() - touchDownY) > dp(16)) {
                chDragged = true;
            }
            return true;
        } else if ((act == android.view.MotionEvent.ACTION_UP
                || act == android.view.MotionEvent.ACTION_CANCEL)
                && menuDragActive) {
            float total = ev.getY() - menuDragStartY;
            boolean scrolled = menuScrolled;
            menuDragActive = false;
            menuScrolled = false;
            if (act == android.view.MotionEvent.ACTION_UP
                    && (scrolled || Math.abs(total) >= dp(6))) {
                // 滚过、或者是想滚但列表太短滚不动：都别当点击，免得松开时点中某一项
                lastScrollAt = android.os.SystemClock.uptimeMillis();
                return true;
            }
        } else if ((act == android.view.MotionEvent.ACTION_UP
                || act == android.view.MotionEvent.ACTION_CANCEL)
                && (volDragActive || chDragActive)) {
            // 中部：一次滑动 = 换一台，向上滑往后翻、向下滑往前翻
            if (chDragActive && chDragged) {
                float dy = ev.getY() - touchDownY;
                step(dy < 0f ? 1 : -1);
                volDragActive = false;
                chDragActive = false;
                volDragged = false;
                chDragged = false;
                lastScrollAt = android.os.SystemClock.uptimeMillis();
                return true;
            }
            // 音量区和没真正拖动的情况：只有真拖过才吞掉抬起，否则放给画面弹/收菜单
            boolean dragged = volDragged || chDragged;
            volDragActive = false;
            chDragActive = false;
            volDragged = false;
            chDragged = false;
            if (dragged) {
                lastScrollAt = android.os.SystemClock.uptimeMillis();
                return true;
            }
        } else if (act == android.view.MotionEvent.ACTION_UP) {
            float dy = ev.getY() - touchDownY;
            long dt = android.os.SystemClock.uptimeMillis() - touchDownT;
            if (debugInput) {
                showHint("抬起 dy=" + Math.round(dy) + " ms=" + dt);
            }
            // 有些模拟器（MuMu 默认就是这样）把滚轮换成一次又短又带位移的「轻扫」：
            // 在列表上就是滚动，在画面上就成了这里的一次 DOWN→UP。
            // 位移够大，短促的上下扫 = 一格滚轮，按位移方向调音量，并且不再当点击去弹菜单。
            if (!overList && (menu == null || !menu.isShowing())
                    && dt <= 400 && Math.abs(dy) >= 8f) {
                lastScrollAt = android.os.SystemClock.uptimeMillis();
                // 扫得越用力给的格数越多，轻点一下差不多 1 格，甩一下 3 格
                int steps = Math.round(Math.abs(dy) / 25f);
                doScrollVolume(dy < 0f ? 1f : -1f, Math.max(1, Math.min(3, steps)));
                return true;
            }
        }
        if (act == android.view.MotionEvent.ACTION_DOWN) {
            if (sidebar != null && sidebar.getVisibility() == View.VISIBLE) {
                scheduleSidebarHide();
            }
            if (menu != null && menu.isShowing()) {
                menu.noteActivity();
            }
        }
        return super.dispatchTouchEvent(ev);
    }

    @Override
    public boolean dispatchGenericMotionEvent(android.view.MotionEvent event) {
        // 滚轮不一定只报 ACTION_SCROLL：鼠标悬停态下会随 ACTION_HOVER_MOVE 带滚动轴，
        // 所以只要有滚动量就接住，不认 action
        float v = event.getAxisValue(android.view.MotionEvent.AXIS_VSCROLL);
        if (v == 0f) {
            v = event.getAxisValue(android.view.MotionEvent.AXIS_SCROLL);
        }
        if (event.getAction() != android.view.MotionEvent.ACTION_SCROLL && v == 0f) {
            if (debugInput) {
                showHint("通用事件 a=" + event.getAction() + " v=" + v);
            }
            return super.dispatchGenericMotionEvent(event);
        }
        lastScrollAt = android.os.SystemClock.uptimeMillis();
        // 指针在左侧频道列表上、或菜单开着，滚轮留给它们自己滚
        if (pointerOverList(event)) {
            scheduleSidebarHide();
            return super.dispatchGenericMotionEvent(event);
        }
        if (menu != null && menu.isShowing()) {
            return super.dispatchGenericMotionEvent(event);
        }
        if (v == 0f) {
            // 有些盒子/模拟器只说「滚了一下」不报方向，按「加」处理，至少不是毫无反应
            v = 1f;
        }
        doScrollVolume(v);
        // 滚轮在画面上滚动一律吃掉，免得顺带派发一次按下把频道菜单弹出来
        return true;
    }

    /** 给画面上的 View 挂滚轮：任何动作码，只要能读到滚动量就调音量 */
    private void bindScrollVolume(View target) {
        if (target == null) {
            return;
        }
        target.setOnGenericMotionListener(new View.OnGenericMotionListener() {
            @Override
            public boolean onGenericMotion(View view, android.view.MotionEvent e) {
                float v = e.getAxisValue(android.view.MotionEvent.AXIS_VSCROLL);
                if (v == 0f) {
                    v = e.getAxisValue(android.view.MotionEvent.AXIS_SCROLL);
                }
                if (debugInput) {
                    showHint("画面事件 a=" + e.getAction() + " v=" + v
                            + " h=" + e.getAxisValue(android.view.MotionEvent.AXIS_HSCROLL));
                }
                if (e.getAction() != android.view.MotionEvent.ACTION_SCROLL && v == 0f) {
                    return false;
                }
                lastScrollAt = android.os.SystemClock.uptimeMillis();
                if (menu != null && menu.isShowing()) {
                    return false;
                }
                doScrollVolume(v == 0f ? 1f : v);
                return true;
            }
        });
    }

    /** 滚轮/音量键：直接调系统媒体流音量，Exo 与系统播放器都跟着变，模拟器上也一定听得出 */
    private void doScrollVolume(float v) {
        doScrollVolume(v, 2);
    }

    private void doScrollVolume(float v, int steps) {
        if (v == 0f) {
            return;
        }
        int dir = v > 0f ? 1 : -1;
        int n = Math.max(1, Math.min(4, steps));
        for (int i = 0; i < n; i++) {
            stepStream(dir);
        }
    }

    private android.media.AudioManager audio() {
        return (android.media.AudioManager) getSystemService(android.content.Context.AUDIO_SERVICE);
    }

    private void stepStream(int dir) {
        android.media.AudioManager am = audio();
        if (am == null) {
            showHint("找不到音频服务，调不了音量");
            return;
        }
        try {
            int max = am.getStreamMaxVolume(android.media.AudioManager.STREAM_MUSIC);
            int cur = am.getStreamVolume(android.media.AudioManager.STREAM_MUSIC);
            int next = Math.max(0, Math.min(max, cur + dir));
            am.setStreamVolume(android.media.AudioManager.STREAM_MUSIC, next, 0);
            int back = am.getStreamVolume(android.media.AudioManager.STREAM_MUSIC);
            if (back == cur && next != cur) {
                // 系统压根不让改（勿扰/音量被锁/设备没接管），把原因摆到屏幕上
                showHint("音量被系统锁住：" + cur + "/" + max);
                return;
            }
            if (next <= 0) {
                showHint("音量 0% 已静音");
            } else {
                showVolumeBar();
            }
        } catch (Throwable t) {
            showHint("调音量出错：" + t.getClass().getSimpleName());
        }
    }

    /** 鼠标指针是否正落在左侧频道列表上（用屏幕坐标比，绕开各设备的坐标偏移） */
    private boolean pointerOverList(android.view.MotionEvent ev) {
        if (sidebar == null || sidebar.getVisibility() != View.VISIBLE) {
            return false;
        }
        int[] pos = new int[2];
        sidebar.getLocationOnScreen(pos);
        float x = ev.getRawX();
        float y = ev.getRawY();
        return x >= pos[0] && x <= pos[0] + sidebar.getWidth()
                && y >= pos[1] && y <= pos[1] + sidebar.getHeight();
    }

    @Override
    public boolean onGenericMotionEvent(android.view.MotionEvent event) {
        if (event.getAction() == android.view.MotionEvent.ACTION_SCROLL) {
            // 滚轮已在 dispatchGenericMotionEvent 里分完（音量 or 列表），这里只记时间
            lastScrollAt = android.os.SystemClock.uptimeMillis();
            return true;
        }
        return super.onGenericMotionEvent(event);
    }

    /* ---------- 数字键跳台 ---------- */

    /** 屏幕正中的数字输入框：按几下就显示几位，下面带一个频道名预判 */
    private void buildDigitOverlay() {
        if (digitOverlay != null) {
            return;
        }
        digitOverlay = new android.widget.LinearLayout(this);
        digitOverlay.setOrientation(android.widget.LinearLayout.VERTICAL);
        digitOverlay.setGravity(android.view.Gravity.CENTER);
        digitOverlay.setBackgroundResource(R.drawable.digit_bg);
        digitOverlay.setPadding(dp(48), dp(22), dp(48), dp(24));
        digitOverlay.setMinimumWidth(dp(220));
        digitOverlay.setVisibility(View.GONE);

        digitNumView = new android.widget.TextView(this);
        digitNumView.setTextSize(64);
        digitNumView.setTextColor(0xFFFFFFFF);
        digitNumView.setGravity(android.view.Gravity.CENTER);
        digitNumView.setTypeface(android.graphics.Typeface.DEFAULT_BOLD);
        digitNumView.setIncludeFontPadding(false);
        digitOverlay.addView(digitNumView);

        digitNameView = new android.widget.TextView(this);
        android.widget.LinearLayout.LayoutParams nlp = new android.widget.LinearLayout.LayoutParams(
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
        nlp.topMargin = dp(10);
        digitNameView.setLayoutParams(nlp);
        digitNameView.setTextSize(22);
        digitNameView.setTextColor(0xFF6FB4FF);
        digitNameView.setGravity(android.view.Gravity.CENTER);
        digitNameView.setSingleLine(true);
        digitOverlay.addView(digitNameView);

        android.widget.FrameLayout.LayoutParams lp = new android.widget.FrameLayout.LayoutParams(
                dp(500),
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT,
                android.view.Gravity.CENTER);
        ((android.view.ViewGroup) findViewById(android.R.id.content)).addView(digitOverlay, lp);
        if (android.os.Build.VERSION.SDK_INT >= 21) {
            digitOverlay.setElevation(dp(16));
        }
    }

    /** 字数一多就得重新走一遍布局，光 requestLayout 不够，直接把卡片摘下来再挂回去 */
    private void refreshCardLayout(int widthDp) {
        android.view.ViewGroup parent = (android.view.ViewGroup) findViewById(android.R.id.content);
        if (parent == null || digitOverlay == null) {
            return;
        }
        // 内容变了但测量规格没变，不 forceLayout 会直接命中旧的测量缓存，宽度还是上一次的
        digitNumView.forceLayout();
        digitNameView.forceLayout();
        digitOverlay.forceLayout();
        if (digitOverlay.getParent() == parent) {
            parent.removeView(digitOverlay);
        }
        android.widget.FrameLayout.LayoutParams lp = new android.widget.FrameLayout.LayoutParams(
                dp(widthDp),
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT,
                android.view.Gravity.CENTER);
        parent.addView(digitOverlay, lp);
        if (android.os.Build.VERSION.SDK_INT >= 21) {
            digitOverlay.setElevation(dp(16));
        }
        digitOverlay.setVisibility(View.VISIBLE);
        digitOverlay.requestLayout();
    }

    private void showDigitOverlay(String digits, String name) {
        buildDigitOverlay();
        if (digitOverlay == null) {
            return;
        }
        digitNumView.setText(digits);
        if (name == null) {
            digitNameView.setText("没有这个频道");
            digitNameView.setTextColor(0xFF9AA4B2);
        } else {
            digitNameView.setText(name);
            digitNameView.setTextColor(0xFF6FB4FF);
        }
        // 位数变了宽度就变，必须重新量一次，否则第 2 位会被旧宽度裁掉（26 只显示 2）
        refreshCardLayout(300);
    }

    private void hideDigitOverlay() {
        if (digitOverlay != null) {
            digitOverlay.setVisibility(View.GONE);
        }
    }

    private final Runnable hideSwitchCardTask = new Runnable() {
        @Override
        public void run() {
            hideDigitOverlay();
        }
    };

    /** 语音点播命中之后：屏幕正中大字报出台名，1.8 秒后自己收起来 */
    private void showSwitchCard(String name) {
        buildDigitOverlay();
        if (digitOverlay == null || name == null) {
            return;
        }
        digitNumView.setTextSize(42);
        digitNumView.setText(name);
        digitNameView.setText("正在切换");
        digitNameView.setTextColor(0xFF9AA4B2);
        refreshCardLayout(500);
        ui.removeCallbacks(hideSwitchCardTask);
        ui.postDelayed(hideSwitchCardTask, 1800);
    }

    /** 数字输入的超时：2.2 秒内没有新数字才提交，给两位数留足手速 */
    private static final long DIGIT_WAIT_MS = 2200;

    /** 边按边显示「跳到 12 · 湖南卫视」，2.2 秒不再按就跳过去 */
    private boolean onDigitKey(int d) {
        if (digitBuf.length() >= 3) {
            digitBuf.setLength(0);
        }
        digitBuf.append(d);
        int n = parseDigits();
        List<Channel> list = adapter == null ? null : adapter.getData();
        String name = (list != null && n >= 1 && n <= list.size()) ? list.get(n - 1).name : null;
        digitNumView.setTextSize(64);   // 语音报台名用过 42sp，这里恢复数字字号
        ui.removeCallbacks(hideSwitchCardTask);
        showDigitOverlay(digitBuf.toString(), name);
        ui.removeCallbacks(digitCommit);
        ui.postDelayed(digitCommit, DIGIT_WAIT_MS);
        return true;
    }

    /** 按确定键：不等超时，立刻用已输入的数字跳台 */
    private boolean commitDigitNow() {
        if (digitBuf.length() == 0) {
            return false;
        }
        ui.removeCallbacks(digitCommit);
        digitCommit.run();
        return true;
    }

    private int parseDigits() {
        try {
            return Integer.parseInt(digitBuf.toString());
        } catch (Exception e) {
            return -1;
        }
    }

    private final Runnable digitCommit = new Runnable() {
        @Override
        public void run() {
            if (digitBuf.length() == 0) {
                return;
            }
            int n = parseDigits();
            digitBuf.setLength(0);
            List<Channel> list = adapter == null ? null : adapter.getData();
            if (list == null || n < 1 || n > list.size()) {
                showHint("没有第 " + n + " 个频道");
                // 数字先留在屏幕中间，让人看清自己输了几位，1.2 秒后再收
                showDigitOverlay(String.valueOf(n), null);
                ui.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        hideDigitOverlay();
                    }
                }, 1200);
                return;
            }
            hideDigitOverlay();
            play(list.get(n - 1), false);
        }
    };

    /**
     * 调音量：只动播放器自身的音量，立刻生效。
     * 提示走屏幕上的提示条而不是 Toast——Toast 会排队，连按几下音量键，
     * 提示会一条条慢慢往外弹，看着就像「按了没反应」。
     */
    private void setVolume(float v) {
        volume = Math.max(0f, Math.min(1f, v));
        if (player != null) {
            player.setVolume(volume);
        }
        if (sysMp != null) {
            try {
                sysMp.setVolume(volume, volume);
            } catch (Throwable ignored) {
            }
        }
        showVolumeBar();
        saveVolumeSoon();
    }

    /** 音量条：读的是系统媒体流音量，滚轮、音量键、遥控器看到的是同一个数 */
    private void showVolumeBar() {
        android.media.AudioManager am = audio();
        int max = 15;
        int cur = 0;
        if (am != null) {
            try {
                max = Math.max(1, am.getStreamMaxVolume(android.media.AudioManager.STREAM_MUSIC));
                cur = am.getStreamVolume(android.media.AudioManager.STREAM_MUSIC);
            } catch (Throwable ignored) {
            }
        }
        int pct = Math.round(cur * 100f / max);
        StringBuilder sb = new StringBuilder("音量 ");
        sb.append(pct).append("%  ");
        int blocks = Math.round(cur * 10f / max);
        for (int i = 0; i < 10; i++) {
            sb.append(i < blocks ? '█' : '─');
        }
        if (cur <= 0) {
            sb.append("  静音");
        }
        voiceHint.setText(sb.toString());
        voiceHint.setVisibility(View.VISIBLE);
        ui.removeCallbacks(hideHintTask);
        ui.postDelayed(hideHintTask, 1200);
    }

    /** 音量写盘别每按一下都写，停下来再存 */
    private void saveVolumeSoon() {
        ui.removeCallbacks(saveVolumeTask);
        ui.postDelayed(saveVolumeTask, 800);
    }

    private final Runnable saveVolumeTask = new Runnable() {
        @Override
        public void run() {
            getSharedPreferences(PREF, MODE_PRIVATE).edit()
                    .putFloat("volume", volume).apply();
        }
    };

    private void toggleSidebar() {
        if (sidebar.getVisibility() == View.VISIBLE) {
            hideSidebar();
        } else {
            showSidebar();
        }
    }

    /** 弹出频道菜单，8 秒没人动就自己收回去 */
    private void showSidebar() {
        sidebar.setVisibility(View.VISIBLE);
        focusCurrentChannel();
        scheduleSidebarHide();
    }

    /** 焦点移到左侧分组栏的当前分组上 */
    private void focusGroup() {
        if (groupView == null || groupAdapter == null) {
            return;
        }
        final int pos = Math.max(0, groupAdapter.getSelected());
        groupView.scrollToPosition(pos);
        groupView.post(new Runnable() {
            @Override
            public void run() {
                groupView.post(new Runnable() {
                    @Override
                    public void run() {
                        RecyclerView.ViewHolder vh =
                                groupView.findViewHolderForAdapterPosition(pos);
                        if (vh != null) {
                            vh.itemView.requestFocus();
                        } else {
                            groupView.requestFocus();
                        }
                    }
                });
            }
        });
    }

    /** 把焦点压到当前正在播的那个频道上，别停在齿轮按钮上 */
    private void focusCurrentChannel() {
        if (listView == null) {
            return;
        }
        List<Channel> data = adapter.getData();
        int i = 0;
        if (current != null && data != null) {
            int idx = data.indexOf(current);
            if (idx < 0 && current.name != null) {
                for (int k = 0; k < data.size(); k++) {
                    if (current.name.equals(data.get(k).name)) {
                        idx = k;
                        break;
                    }
                }
            }
            if (idx >= 0) {
                i = idx;
            }
        }
        final int pos = i;
        listView.scrollToPosition(pos);
        // 滚动后要等一帧布局把条目建出来，焦点才落得进去
        listView.post(new Runnable() {
            @Override
            public void run() {
                listView.post(new Runnable() {
                    @Override
                    public void run() {
                        RecyclerView.ViewHolder vh =
                                listView.findViewHolderForAdapterPosition(pos);
                        if (vh != null) {
                            vh.itemView.requestFocus();
                        } else {
                            listView.requestFocus();
                        }
                    }
                });
            }
        });
    }

    private void hideSidebar() {
        ui.removeCallbacks(sidebarHideTask);
        sidebar.setVisibility(View.GONE);
        // 列表收起来后焦点别留在频道条目上：
        // 不然确认键会被条目吃掉当成「选中这个台」，暂停/时移就按不出来了
        View f = getCurrentFocus();
        if (f != null) {
            f.clearFocus();
        }
    }

    private final Runnable sidebarHideTask = new Runnable() {
        @Override
        public void run() {
            // 设置面板还开着的时候，左边的频道菜单不许自己收掉
            if (menu != null && menu.isShowing()) {
                return;
            }
            if (sidebar != null && sidebar.getVisibility() == View.VISIBLE) {
                hideSidebar();
            }
        }
    };

    /** 有操作就重新计时，正在搜索框里打字时不收 */
    private void scheduleSidebarHide() {
        ui.removeCallbacks(sidebarHideTask);
        if (searchBox != null && searchBox.hasFocus()) {
            return;
        }
        ui.postDelayed(sidebarHideTask, 8000);
    }

    /* ---------------- 返回键菜单里的各项动作 ---------------- */

    @Override
    public void openSettings() {
        startActivityForResult(new Intent(this, SettingsActivity.class), REQ_SETTINGS);
    }

    @Override
    public void reloadPlaylist() {
        current = null;
        usingBackup = false;
        retryCount = 0;
        loadPlaylist(srcMain, srcBak, false);
    }

    private String shortAddr(String url) {
        if (url == null) {
            return "";
        }
        String s = url.replace("http://", "").replace("https://", "");
        if (s.length() > 26) {
            s = s.substring(0, 26) + "…";
        }
        return s;
    }

    @Override
    public List<String> lineLabels() {
        List<String> l = new ArrayList<>();
        l.add("主源 · " + shortAddr(srcMain));
        if (srcBak != null && !srcBak.isEmpty()) {
            l.add("备用源 · " + shortAddr(srcBak));
        }
        return l;
    }

    @Override
    public int lineIndex() {
        return usingBackup ? 1 : 0;
    }

    @Override
    public void chooseLine(int index) {
        if (index == 0) {
            usingBackup = false;
            loadPlaylist(srcMain, srcBak, false);
        } else {
            usingBackup = true;
            loadPlaylist(srcMain, srcBak, true);
        }
    }

    @Override
    public List<String> ratioLabels() {
        List<String> l = new ArrayList<>();
        l.add("全屏显示");
        l.add("原始比例");
        l.add("16:9");
        l.add("4:3");
        return l;
    }

    @Override
    public int ratioIndex() {
        return resizeMode;
    }

    @Override
    public void chooseRatio(int index) {
        resizeMode = index;
        applyResize();
        saveSettings();
    }

    private void applyDecoderMode() {
        engine = (decoderMode == 2 || decoderMode == 3) ? 1 : 0;  // 原生 / 内置走系统播放器
        softDecode = (decoderMode == 0 || decoderMode == 6);      // 软解、兼容：优先软解
        autoFallback = decoderMode == 4;                          // 只有「智能」会自动换系统播放器
    }

    @Override
    public List<String> decoderLabels() {
        List<String> l = new ArrayList<>();
        l.add("软解");
        l.add("硬解");
        l.add("原生");
        l.add("内置");
        l.add("智能");
        l.add("自动");
        l.add("兼容");
        return l;
    }

    @Override
    public int decoderIndex() {
        return decoderMode;
    }

    @Override
    public void chooseDecoder(int index) {
        if (index == decoderMode) {
            return;
        }
        autoDowngraded = false;
        int oldEngine = engine;
        decoderMode = index;
        applyDecoderMode();
        saveSettings();
        String name = decoderLabels().get(index);
        if (oldEngine != engine) {
            // 换引擎：把另一个引擎停干净，再重播
            try {
                player.stop();
            } catch (Exception ignored) {
            }
            try {
                sysView.stopPlayback();
            } catch (Exception ignored) {
            }
            if (current != null) {
                play(current, true);
            }
            showHint("已切到：" + name);
        } else if (index == 2 || index == 3) {
            // 原生 / 内置 都是系统播放器，但渲染方式不同，重播一次才生效
            if (current != null) {
                play(current, true);
            }
            showHint("已切到：" + name);
        } else {
            rebuildPlayer();
            showHint("已切到：" + name + "，正在重载…");
        }
    }

    /** 超时换源的档位，和 主流播放器 一致：5 / 10 / 15 / 20 / 25 / 30 秒 */
    private static final int[] TIMEOUT_OPTS = {5, 10, 15, 20, 25, 30};

    @Override
    public List<String> timeoutLabels() {
        List<String> l = new ArrayList<>();
        for (int s : TIMEOUT_OPTS) {
            l.add(s + " 秒");
        }
        l.add((autoBackup ? "✓ " : "✕ ") + "超时播不了就换备用源");
        return l;
    }

    @Override
    public int timeoutIndex() {
        int best = 0;
        int diff = Integer.MAX_VALUE;
        for (int i = 0; i < TIMEOUT_OPTS.length; i++) {
            int d = Math.abs(TIMEOUT_OPTS[i] - timeoutSec);
            if (d < diff) {
                diff = d;
                best = i;
            }
        }
        return best;
    }

    @Override
    public void chooseTimeout(int index) {
        if (index == TIMEOUT_OPTS.length) {
            autoBackup = !autoBackup;
            getSharedPreferences(PREF, MODE_PRIVATE).edit()
                    .putBoolean("autoBackup", autoBackup).apply();
            showHint(autoBackup ? "主源都播不了时会换到备用源" : "已关闭：主源播不了不再换备用源");
            return;
        }
        if (index < 0 || index >= TIMEOUT_OPTS.length) {
            return;
        }
        timeoutSec = TIMEOUT_OPTS[index];
        saveSettings();
        if (current != null) {
            ui.removeCallbacks(srcTimeoutTask);
            ui.postDelayed(srcTimeoutTask, timeoutSec * 1000L);
        }
    }

    @Override
    public List<String> groupLabels() {
        Set<String> gs = new LinkedHashSet<>();
        for (Channel c : all) {
            if (c.group != null && !c.group.isEmpty()) {
                gs.add(c.group);
            }
        }
        return new ArrayList<>(gs);
    }

    private String groupAt(int index) {
        List<String> gs = groupLabels();
        return index >= 0 && index < gs.size() ? gs.get(index) : null;
    }

    @Override
    public boolean isGroupHidden(int index) {
        String g = groupAt(index);
        return g != null && hiddenGroups.contains(g);
    }

    @Override
    public void toggleGroup(int index) {
        String g = groupAt(index);
        if (g == null) {
            return;
        }
        if (!hiddenGroups.remove(g)) {
            hiddenGroups.add(g);
        }
        saveSettings();
        refreshList();
    }

    @Override
    public boolean mergeAllLines() {
        return mergeAllLines;
    }

    @Override
    public void toggleMergeAllLines() {
        mergeAllLines = !mergeAllLines;
        getSharedPreferences(PREF, MODE_PRIVATE).edit()
                .putBoolean("mergeAllLines", mergeAllLines).apply();
        // 口径一换，当前台的线路数和线路列表要重算
        if (current != null) {
            Channel keep = srcList.isEmpty() ? current : srcList.get(srcIndex < srcList.size() ? srcIndex : 0);
            collectSources(keep);
            current = keep;
            showOsd(keep);
        }
        refreshList();
    }

    /** 按分组过滤后重新提交给列表，同时重建左侧分组栏 */
    private void refreshList() {
        List<String> gs = new ArrayList<>();
        gs.add("全部");
        java.util.Set<String> seen = new java.util.LinkedHashSet<>();
        for (Channel c : all) {
            if (c.group == null || hiddenGroups.contains(c.group)) {
                continue;
            }
            if (seen.add(c.group)) {
                gs.add(c.group);
            }
        }
        if (currentGroup != null && !gs.contains(currentGroup)) {
            currentGroup = null;
        }
        groupLabels.clear();
        groupLabels.addAll(gs);
        if (groupAdapter != null) {
            groupAdapter.submit(gs, currentGroup);
        }
        filterChannels();
        fitSidebarWidth();
    }

    /**
     * 只按当前分组过滤右侧频道列表，不重建左侧分组栏
     * （分组栏一重建焦点就没了，光标在分组上移动时不能碰它）
     */
    private void filterChannels() {
        List<Channel> visible = new ArrayList<>();
        // 同一个频道名写了多条地址时，列表里只留一行（和 主流播放器 一样），
        // 那几条地址不丢，仍在 all 里，播放时按同名聚合成左右键的线路
        java.util.HashSet<String> seen = new java.util.HashSet<>();
        int lineTotal = 0;
        for (Channel c : all) {
            if (c.group != null && hiddenGroups.contains(c.group)) {
                continue;
            }
            if (currentGroup == null || currentGroup.equals(c.group)) {
                lineTotal++;
                // 口径按偏好走：按分组时 key 带上分组，不同组的同名台各占一行
                String key = mergeAllLines
                        ? String.valueOf(c.name)
                        : c.group + "\u0001" + c.name;
                if (!seen.add(key)) {
                    continue;
                }
                visible.add(c);
            }
        }
        adapter.submit(visible);
        String base = (usingBak2 ? "备用源 2" : (usingBackup ? "备用源" : "主源"))
                + " · " + visible.size() + " 个频道";
        status.setText(lineTotal > visible.size() ? base + " · " + lineTotal + " 条线路" : base);

        // 电视上一进来焦点会飘到齿轮上，这里把它按回正在播的频道
        if (!initialFocusDone && tvMode && sidebar.getVisibility() == View.VISIBLE
                && !visible.isEmpty()) {
            initialFocusDone = true;
            focusCurrentChannel();
        }
    }

    /**
     * 侧栏宽度跟着最长的频道名和分组名走，别白白占掉半个屏幕。
     * 名字特别长的时候给个上限，自动省略号兜底。
     */
    private void fitSidebarWidth() {
        if (sidebar == null || groupView == null || adapter == null) {
            return;
        }
        float dm = getResources().getDisplayMetrics().density;
        float sd = getResources().getDisplayMetrics().scaledDensity;
        android.graphics.Paint p = new android.graphics.Paint(android.graphics.Paint.ANTI_ALIAS_FLAG);

        // 频道名 15sp；条目里还有 logo 44dp、内边距 16dp、间隔 10dp、右侧留白 14dp
        p.setTextSize(15f * sd);
        float nameMax = 0;
        List<Channel> data = adapter.getData();
        if (data != null) {
            for (Channel c : data) {
                nameMax = Math.max(nameMax, p.measureText(c.name));
            }
        }
        int chW = (int) (nameMax + (44 + 16 + 10 + 14) * dm);

        // 分组名 15sp，条目内边距 16dp，右侧留白 10dp
        float gMax = 0;
        for (String g : groupLabels) {
            gMax = Math.max(gMax, p.measureText(g));
        }
        int gW = (int) (gMax + 26 * dm);
        int gMin = (int) (76 * dm);
        if (gW < gMin) {
            gW = gMin;
        }

        int div = Math.max(1, (int) dm);
        int total = gW + div + chW;

        int screenW = getResources().getDisplayMetrics().widthPixels;
        int maxW = Math.min((int) (screenW * 0.46f), (int) (480 * dm));
        int minW = Math.min((int) (300 * dm), (int) (screenW * 0.8f));
        if (total > maxW) {
            total = maxW;
        }
        if (total < minW) {
            total = minW;
        }
        chW = total - gW - div;
        if (chW < (int) (150 * dm)) {
            chW = (int) (150 * dm);
            total = gW + div + chW;
        }

        android.view.ViewGroup.LayoutParams slp = sidebar.getLayoutParams();
        if (slp != null && slp.width != total) {
            slp.width = total;
            sidebar.setLayoutParams(slp);
        }
        android.view.ViewGroup.LayoutParams glp = groupView.getLayoutParams();
        if (glp != null && glp.width != gW) {
            glp.width = gW;
            groupView.setLayoutParams(glp);
        }
    }

    @Override
    public List<String> displayLabels() {
        List<String> l = new ArrayList<>();
        l.add((showListOnStart ? "✓ 启动时展开频道列表" : "✕ 启动时展开频道列表"));
        l.add((showInfo ? "✓ 显示频道名浮层" : "✕ 显示频道名浮层"));
        l.add((windowMode ? "✓ 窗口播放（画面缩成中间一块）" : "✕ 窗口播放（画面缩成中间一块）"));
        l.add((showClock ? "✓ 显示时间" : "✕ 显示时间"));
        l.add((listEpg ? "✓ 频道列表显示 EPG" : "✕ 频道列表显示 EPG"));
        l.add((osdEpg ? "✓ 换台提示显示 EPG" : "✕ 换台提示显示 EPG"));
        l.add((debugInput ? "✓ 输入诊断（滚轮时显示事件码）" : "✕ 输入诊断（滚轮时显示事件码）"));
        return l;
    }

    @Override
    public int displayIndex() {
        return -1;
    }

    @Override
    public void chooseDisplay(int index) {
        switch (index) {
            case 0:
                showListOnStart = !showListOnStart;
                if (tvMode) {
                    sidebar.setVisibility(showListOnStart ? View.VISIBLE : View.GONE);
                }
                break;
            case 1:
                showInfo = !showInfo;
                nowPlaying.setVisibility(showInfo ? View.VISIBLE : View.GONE);
                break;
            case 2:
                windowMode = !windowMode;
                applyWindowMode();
                break;
            case 3:
                showClock = !showClock;
                applyClock();
                break;
            case 4:
                listEpg = !listEpg;
                applyListEpg();
                break;
            case 5:
                osdEpg = !osdEpg;
                if (current != null && osdBar != null && osdBar.getVisibility() == View.VISIBLE) {
                    showOsd(current);
                }
                break;
            case 6:
                debugInput = !debugInput;
                getSharedPreferences(PREF, MODE_PRIVATE).edit()
                        .putBoolean("debugInput", debugInput).apply();
                showHint(debugInput ? "输入诊断已开，滚一下滚轮看屏幕上的事件码" : "输入诊断已关");
                break;
            default:
                break;
        }
        saveSettings();
    }

    /** 屏幕右上角的时间显示 */
    private int dp(int v) {
        return Math.round(getResources().getDisplayMetrics().density * v);
    }

    private void applyClock() {
        if (clockView == null) {
            return;
        }
        clockView.setVisibility(showClock ? View.VISIBLE : View.GONE);
        ui.removeCallbacks(clockTask);
        if (showClock) {
            clockTask.run();
        }
    }

    private final Runnable clockTask = new Runnable() {
        @Override
        public void run() {
            if (clockView == null || !showClock) {
                return;
            }
            clockView.setText(new java.text.SimpleDateFormat("HH:mm:ss",
                    java.util.Locale.getDefault())
                    .format(new java.util.Date()));
            ui.postDelayed(this, 1000L);
        }
    };

    /** 频道列表第二行：分组名 or 当前节目 */
    private void applyListEpg() {
        if (adapter != null) {
            adapterSetEpg();
        }
    }

    private void adapterSetEpg() {
        if (adapter == null) {
            return;
        }
        adapter.setEpg(new ChannelAdapter.EpgLookup() {
            @Override
            public String now(String channelName) {
                EpgUtil.Now n = epgMatch(channelName);
                return n == null ? null : n.cur;
            }
        }, listEpg);
    }

    /** 画面摆放：窗口播放缩成中间约 2/3；16:9 / 4:3 按指定比例居中，四周补黑 */
    private void applyWindowMode() {
        if (playerView == null) {
            return;
        }
        int sw = getResources().getDisplayMetrics().widthPixels;
        int sh = getResources().getDisplayMetrics().heightPixels;
        View parent = (View) playerView.getParent();
        if (parent != null && parent.getWidth() > 0 && parent.getHeight() > 0) {
            sw = parent.getWidth();
            sh = parent.getHeight();
        }
        float availW = windowMode ? sw * 0.66f : sw;
        float availH = windowMode ? sh * 0.66f : sh;
        float ar = resizeMode == 2 ? 16f / 9f : (resizeMode == 3 ? 4f / 3f : 0f);
        int w;
        int h;
        if (ar > 0f) {
            w = (int) availW;
            h = Math.round(w / ar);
            if (h > availH) {
                h = (int) availH;
                w = Math.round(h * ar);
            }
        } else if (windowMode) {
            w = (int) availW;
            h = (int) availH;
        } else {
            w = android.view.ViewGroup.LayoutParams.MATCH_PARENT;
            h = android.view.ViewGroup.LayoutParams.MATCH_PARENT;
        }
        View[] vs = sysView == null ? new View[]{playerView}
                : new View[]{playerView, sysView};
        for (View v : vs) {
            if (v == null) {
                continue;
            }
            android.view.ViewGroup.LayoutParams lp = v.getLayoutParams();
            if (!(lp instanceof android.widget.FrameLayout.LayoutParams)) {
                continue;
            }
            android.widget.FrameLayout.LayoutParams flp = (android.widget.FrameLayout.LayoutParams) lp;
            flp.width = w;
            flp.height = h;
            flp.gravity = android.view.Gravity.CENTER;
            v.setLayoutParams(flp);
        }
    }

    @Override
    public String epgLabel() {
        String u = getSharedPreferences(PREF, MODE_PRIVATE).getString("epgUrl", DEFAULT_EPG);
        if (u == null || u.trim().isEmpty()) {
            return "未设置";
        }
        String s = u.replace("http://", "").replace("https://", "");
        return s.length() > 30 ? s.substring(0, 30) + "…" : s;
    }

    @Override
    public List<String> prefLabels() {
        List<String> l = new ArrayList<>();
        l.add((rememberLast ? "✓ 记住上次看的频道" : "✕ 记住上次看的频道"));
        l.add((reverseStep ? "✓ 换台反转（上下键对调）" : "✕ 换台反转（上下键对调）"));
        l.add((crossGroup ? "✓ 跨选分类（翻到头跳相邻分组）" : "✕ 跨选分类（翻到头跳相邻分组）"));
        l.add((mergeAllLines ? "✓ 合并同名台线路" : "✕ 合并同名台线路"));
        l.add((rememberLine ? "✓ 记忆多源（记住每个台用第几条线路）" : "✕ 记忆多源（记住每个台用第几条线路）"));
        l.add((timeshift ? "✓ 开启时移（确认键暂停；暂停后左右键 30 秒快退/快进，直播时左右键仍是切线路）"
                : "✕ 开启时移（确认键暂停；暂停后左右键 30 秒快退/快进，直播时左右键仍是切线路）"));
        l.add((autoBoot() ? "✓ 开机自动启动" : "✕ 开机自动启动"));
        l.add("清除数据（恢复默认设置）");
        return l;
    }

    @Override
    public int prefIndex() {
        return -1;
    }

    @Override
    public void choosePref(int index) {
        switch (index) {
            case 0:
                rememberLast = !rememberLast;
                break;
            case 1:
                reverseStep = !reverseStep;
                break;
            case 2:
                crossGroup = !crossGroup;
                break;
            case 3:
                toggleMergeAllLines();
                break;
            case 4:
                rememberLine = !rememberLine;
                if (!rememberLine) {
                    // 关掉就把记住的线路清干净，免得下次又跳回去
                    android.content.SharedPreferences sp = getSharedPreferences(PREF, MODE_PRIVATE);
                    android.content.SharedPreferences.Editor ed = sp.edit();
                    for (String k : sp.getAll().keySet()) {
                        if (k.startsWith("line_")) {
                            ed.remove(k);
                        }
                    }
                    ed.apply();
                }
                break;
            case 5:
                timeshift = !timeshift;
                if (!timeshift) {
                    resumePlayback();
                }
                break;
            case 6:
                getSharedPreferences(PREF, MODE_PRIVATE).edit()
                        .putBoolean("autoBoot", !autoBoot()).apply();
                break;
            case 7:
                confirmClearData();
                return;
            default:
                return;
        }
        saveSettings();
        refreshList();
    }

    /** 清除数据：问答式确认，避免一按就把设置全清了 */
    private void confirmClearData() {
        new android.app.AlertDialog.Builder(this)
                .setTitle("清除数据")
                .setMessage("会把界面开关、解码方式、超时等全部恢复成出厂默认，"
                        + "源地址和 EPG 地址会保留。确定吗？")
                .setPositiveButton("确定清除", new android.content.DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(android.content.DialogInterface d, int w) {
                        clearAllData();
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void clearAllData() {
        android.content.SharedPreferences sp = getSharedPreferences(PREF, MODE_PRIVATE);
        // 源地址和 EPG 地址是用户自己填的，清数据时留着，不然又得重新敲一遍
        String keepSrc = sp.getString("src", DEFAULT_SRC);
        String keepBak = sp.getString("srcBak", DEFAULT_BAK);
        String keepEpg = sp.getString("epgUrl", DEFAULT_EPG);
        sp.edit().clear().apply();
        sp.edit()
                .putString("src", keepSrc)
                .putString("srcBak", keepBak)
                .putString("epgUrl", keepEpg)
                .apply();
        epgMatchCache.clear();
        loadSettings();
        applyDecoderMode();
        applyResize();
        applyWindowMode();
        applyClock();
        adapterSetEpg();
        if (tvMode) {
            sidebar.setVisibility(showListOnStart ? View.VISIBLE : View.GONE);
        }
        showHint("已恢复默认设置（源地址和 EPG 保留）");
        reloadFromPref();
    }

    private boolean autoBoot() {
        return getSharedPreferences(PREF, MODE_PRIVATE).getBoolean("autoBoot", false);
    }

    @Override
    public void onShown(boolean shown) {
        // 设置面板占屏幕，左边的频道菜单收起来，只留右边一列
        if (shown && sidebar != null) {
            hideSidebar();
        }
        if (listView != null) {
            listView.setDescendantFocusability(shown
                    ? android.view.ViewGroup.FOCUS_BLOCK_DESCENDANTS
                    : android.view.ViewGroup.FOCUS_AFTER_DESCENDANTS);
        }
        if (groupView != null) {
            groupView.setDescendantFocusability(shown
                    ? android.view.ViewGroup.FOCUS_BLOCK_DESCENDANTS
                    : android.view.ViewGroup.FOCUS_AFTER_DESCENDANTS);
        }
        if (!shown && sidebar != null && sidebar.getVisibility() == View.VISIBLE) {
            focusCurrentChannel();
            scheduleSidebarHide();
        } else if (shown) {
            // 设置菜单开着时不收频道菜单，否则左边就空了
            ui.removeCallbacks(sidebarHideTask);
        }
        if (searchBox != null) {
            searchBox.setFocusable(!shown);
        }
    }

    @Override
    public void onBackgroundTap() {
        // 设置菜单已经被点掉，这里把频道菜单亮出来（已经亮着就只是重新计时）
        if (sidebar == null) {
            return;
        }
        if (sidebar.getVisibility() != View.VISIBLE) {
            sidebar.setVisibility(View.VISIBLE);
            focusCurrentChannel();
        }
        scheduleSidebarHide();
    }

    /** 返回键那个「设置 / 退出」小窗 */
    private void showExitMenu() {
        final android.app.Dialog d = new android.app.Dialog(
                this, android.R.style.Theme_Translucent_NoTitleBar_Fullscreen);
        d.setContentView(R.layout.dialog_exit);
        if (d.getWindow() != null) {
            d.getWindow().setLayout(
                    android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                    android.view.ViewGroup.LayoutParams.MATCH_PARENT);
        }
        final TextView bSet = d.findViewById(R.id.btnSet);
        final TextView bExit = d.findViewById(R.id.btnExit);
        View.OnFocusChangeListener redraw = new View.OnFocusChangeListener() {
            @Override
            public void onFocusChange(View v, boolean hasFocus) {
                ((TextView) v).setTextColor(hasFocus ? 0xFF000000 : 0xFFFFFFFF);
            }
        };
        bSet.setOnFocusChangeListener(redraw);
        bExit.setOnFocusChangeListener(redraw);
        bSet.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                d.dismiss();
                openSettingsPanel();
            }
        });
        bExit.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                d.dismiss();
                finish();
            }
        });
        d.show();
        bSet.post(new Runnable() {
            @Override
            public void run() {
                bSet.requestFocus();
            }
        });
    }

    /** 打开右边那一列设置面板，左边的频道菜单同时留着 */
    private void openSettingsPanel() {
        if (menu == null) {
            return;
        }
        // 进设置面板时把左侧频道菜单收起来，只留右边一列
        hideSidebar();
        menu.show();
    }

    /** 后台拉一次 XMLTV，只为了在提示条上写节目名 */
    private void loadEpg() {
        final SharedPreferences sp0 = getSharedPreferences(PREF, MODE_PRIVATE);
        final String url = sp0.getString("epgUrl", DEFAULT_EPG);
        final String urlBak = sp0.getString("epgBak", "");
        if (url == null || url.trim().isEmpty()) {
            epg.clear();
            return;
        }
        if (epgLoading) {
            return;
        }
        epgLoading = true;
        new Thread(new Runnable() {
            @Override
            public void run() {
                java.util.Map<String, EpgUtil.Now> m = EpgUtil.load(MainActivity.this, url);
                // 主节目单拉不到内容时，改试备用 EPG
                if ((m == null || m.isEmpty()) && urlBak != null && !urlBak.trim().isEmpty()
                        && !urlBak.trim().equals(url == null ? "" : url.trim())) {
                    m = EpgUtil.load(MainActivity.this, urlBak.trim());
                }
                final java.util.Map<String, EpgUtil.Now> res =
                        (m == null) ? new java.util.HashMap<String, EpgUtil.Now>() : m;
                ui.post(new Runnable() {
                    @Override
                    public void run() {
                        epgLoading = false;
                        epg.clear();
                        epg.putAll(res);
                        epgMatchCache.clear();
                        adapterSetEpg();
                        // 节目单回来时弹一次提示条，让人看见 EPG 确实生效了
                        if (current != null && osdBar != null && !menu.isShowing()) {
                            showOsd(current);
                        }
                    }
                });
            }
        }).start();
    }

    /** 去掉高清/空格这类噪音，方便「CCTV1综合」对上「CCTV1」 */
    private static String normChannel(String s) {
        if (s == null) {
            return "";
        }
        String t = s.toUpperCase(java.util.Locale.ROOT)
                .replace(" ", "")
                .replace("\u3000", "")
                .replace("-", "")
                .replace("_", "")
                .replace("高清", "")
                .replace("超清", "")
                .replace("標清", "")
                .replace("标清", "")
                .replace("HD", "")
                .replace("(4K)", "")
                .replace("4K", "");
        return t;
    }

    /** 短的必须落在数字/字边界上：「CCTV1」不能匹到「CCTV10」 */
    private static boolean boundaryOk(String a, String b) {
        String shortS = a.length() <= b.length() ? a : b;
        String longS = a.length() <= b.length() ? b : a;
        if (shortS.isEmpty() || !longS.startsWith(shortS)) {
            return false;
        }
        if (shortS.length() >= longS.length()) {
            return true;
        }
        char last = shortS.charAt(shortS.length() - 1);
        char next = longS.charAt(shortS.length());
        return !(Character.isDigit(last) && Character.isDigit(next));
    }

    /** 频道名在节目单里找对应的一行，允许「CCTV1」对「CCTV1综合」这种前缀关系 */
    private EpgUtil.Now epgMatch(String name) {
        if (name == null || epg.isEmpty()) {
            return null;
        }
        if (epgMatchCache.containsKey(name)) {
            return epgMatchCache.get(name);
        }
        EpgUtil.Now found = doEpgMatch(name);
        epgMatchCache.put(name, found);
        return found;
    }

    private EpgUtil.Now doEpgMatch(String name) {
        EpgUtil.Now n = epg.get(name);
        if (n != null) {
            return n;
        }
        String key = normChannel(name);
        if (key.isEmpty()) {
            return null;
        }
        EpgUtil.Now best = null;
        int bestLen = 0;
        for (java.util.Map.Entry<String, EpgUtil.Now> e : epg.entrySet()) {
            String k = normChannel(e.getKey());
            if (k.length() < 2) {
                continue;
            }
            if (k.equals(key)) {
                return e.getValue();
            }
            if (boundaryOk(key, k) && k.length() > bestLen) {
                bestLen = k.length();
                best = e.getValue();
            }
        }
        return best;
    }

    /** 超时没出画面就自动换线路：先在本台的几条线路里轮，全试过了才动备用源 */
    private final Runnable srcTimeoutTask = new Runnable() {
        @Override
        public void run() {
            if (current == null) {
                return;
            }
            // 只要还没出画面就算失败，不管播放器自报什么状态
            if (firstFrameShown) {
                return;
            }
            // 1) 这个台还有没试过的线路，往下一条走
            int next = nextBestSource();
            if (next < 0 && addProbeLines()) {
                next = nextBestSource();
            }
            if (next >= 0) {
                timeoutTries++;
                Channel t = srcList.get(next);
                srcIndex = next;
                triedIdx.add(next);
                // 换到哪条不等于哪条能播，记忆等真出画面再写
                showHint("超时没出画面，换下一条线路 " + (next + 1) + "/" + srcList.size());
                retryCount = 0;
                play(t, true);
                return;
            }
            // 2) 这个台的线路都试过了，再考虑备用源
            timeoutTries = 0;
            if (autoBackup && !usingBackup && srcBak != null && !srcBak.isEmpty()) {
                showHint("这个台播不了，自动换备用源…");
                pendingName = current.name;
                usingBackup = true;
                retryCount = 0;
                loadPlaylist(srcMain, srcBak, true);
            } else {
                showHint("超时没出画面，重试当前频道…");
                play(current, true);
            }
        }
    };

    /* ---------------- 语音 ---------------- */

    private void startVoice() {
        // 麦克风权限必须最先查：以前离线引擎分支直接在权限检查之前 return，
        // 没授权时 Vosk 起不来，错误只写进设置页，屏幕上一点反应都没有
        if (!hasMic()) {
            requestMicIfNeeded();
            showHint("语音换台需要麦克风权限，请允许后重按语音键");
            return;
        }
        // 优先走内置离线引擎，不依赖系统语音服务
        if (asr != null && asr.isReady()) {
            // 说话时先把电视声音压低：喇叭声被麦克风收进去，是识别跑偏的最大来源
            voiceDone = false;
            duckForVoice(true);
            asr.listen();
            ui.removeCallbacks(unduckTask);
            ui.postDelayed(unduckTask, 15000);
            return;
        }
        if (asr != null && asr.isLoading()) {
            toast("语音引擎准备中，稍等几秒再按");
            return;
        }
        if (listening) {
            return;
        }
        // 内置引擎没就绪就把原因说出来，别再笼统提示"没有语音识别服务"
        String err = asr == null ? "语音引擎未创建" : asr.getLastError();
        if (err == null || err.isEmpty()) {
            err = "语音引擎未就绪";
        }
        showHint("语音不可用：" + err);
        showManualInput("语音不可用：" + err + "，可先手动输入频道名");
    }

    /** 系统识别服务不给用时，退回系统识别界面 */
    private void startVoiceIntent() {
        try {
            Intent intent = new Intent(RecognizerIntent.ACTION_RECOGNIZE_SPEECH);
            intent.putExtra(RecognizerIntent.EXTRA_LANGUAGE_MODEL,
                    RecognizerIntent.LANGUAGE_MODEL_FREE_FORM);
            intent.putExtra(RecognizerIntent.EXTRA_LANGUAGE, "zh-CN");
            intent.putExtra(RecognizerIntent.EXTRA_PROMPT, "请说频道名或指令");
            startActivityForResult(intent, REQ_SPEECH);
        } catch (ActivityNotFoundException e) {
            showManualInput("本机没有语音识别服务，直接输入频道名");
        }
    }

    /** 在 App 内直接识别，不跳系统界面，适合电视 */
    private void ensureRecognizer() {
        if (sr != null) {
            return;
        }
        try {
            sr = SpeechRecognizer.createSpeechRecognizer(this);
            sr.setRecognitionListener(new RecognitionListener() {
                @Override
                public void onReadyForSpeech(Bundle params) {
                    voiceHint.setText("请说频道名…");
                }

                @Override
                public void onBeginningOfSpeech() {
                    voiceHint.setText("正在听…");
                }

                @Override
                public void onRmsChanged(float rmsdB) {
                }

                @Override
                public void onBufferReceived(byte[] buffer) {
                }

                @Override
                public void onEndOfSpeech() {
                    voiceHint.setText("识别中…");
                }

                @Override
                public void onError(int error) {
                    listening = false;
                    hideHint();
                    if (error == SpeechRecognizer.ERROR_NO_MATCH
                            || error == SpeechRecognizer.ERROR_SPEECH_TIMEOUT) {
                        toast("没有听到，再说一次");
                    } else if (error == SpeechRecognizer.ERROR_INSUFFICIENT_PERMISSIONS) {
                        showManualInput("缺少麦克风权限，直接输入频道名");
                    } else if (error == SpeechRecognizer.ERROR_RECOGNIZER_BUSY) {
                        toast("识别器忙，稍后再按");
                    } else {
                        toast("语音识别出错（" + error + "）");
                    }
                }

                @Override
                public void onResults(Bundle results) {
                    listening = false;
                    ArrayList<String> r = results == null ? null
                            : results.getStringArrayList(SpeechRecognizer.RESULTS_RECOGNITION);
                    if (r == null || r.isEmpty()) {
                        hideHint();
                        return;
                    }
                    applyCommand(VoiceCommand.parse(r.get(0), all));
                }

                @Override
                public void onPartialResults(Bundle partialResults) {
                }

                @Override
                public void onEvent(int eventType, Bundle params) {
                }
            });
        } catch (Exception e) {
            sr = null;
        }
    }

    private void showManualInput(String title) {
        final EditText et = new EditText(this);
        et.setHint("例如：中央五台");
        new AlertDialog.Builder(this)
                .setTitle(title)
                .setView(et)
                .setPositiveButton("确定", (d, w) -> {
                    String s = et.getText().toString().trim();
                    if (!s.isEmpty()) {
                        applyCommand(VoiceCommand.parse(s, all));
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, @Nullable Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == REQ_SETTINGS) {
            if (resultCode == Activity.RESULT_OK) {
                // 设置页可能改过 EPG / 窗口播放，回来重新吃一遍偏好
                loadSettings();
                applyWindowMode();
                reloadFromPref();
            }
            return;
        }
        if (requestCode == REQ_SPEECH) {
            if (resultCode == Activity.RESULT_OK && data != null) {
                ArrayList<String> results =
                        data.getStringArrayListExtra(RecognizerIntent.EXTRA_RESULTS);
                if (results != null && !results.isEmpty()) {
                    applyCommand(VoiceCommand.parse(results.get(0), all));
                    return;
                }
            }
            showManualInput("没有听到，直接输入频道名");
        }
    }

    private void applyCommand(VoiceCommand cmd) {
        List<Channel> list = adapter.getData();
        switch (cmd.type) {
            case VoiceCommand.CHANNEL:
                play(cmd.channel, false);
                showSwitchCard(cmd.channel.name);
                break;
            case VoiceCommand.INDEX:
                if (cmd.index >= 0 && cmd.index < list.size()) {
                    play(list.get(cmd.index), false);
                }
                break;
            case VoiceCommand.NEXT:
                step(1);
                break;
            case VoiceCommand.PREV:
                step(-1);
                break;
            case VoiceCommand.VOL_UP:
                stepStream(1);
                break;
            case VoiceCommand.VOL_DOWN:
                stepStream(-1);
                break;
            case VoiceCommand.MUTE:
                stepStream(-99);
                showHint("已静音");
                break;
            case VoiceCommand.UNMUTE:
                stepStream(3);
                showHint("已恢复声音");
                break;
            case VoiceCommand.PLAY:
                player.play();
                showHint("继续播放");
                break;
            case VoiceCommand.PAUSE:
                player.pause();
                showHint("已暂停");
                break;
            case VoiceCommand.REFRESH:
                loadPlaylist(srcMain, srcBak, usingBackup);
                showHint("正在刷新清单");
                break;
            default:
                showHint("没听懂：“" + cmd.raw + "”");
                break;
        }
    }

    private final Runnable hideHintTask = new Runnable() {
        @Override
        public void run() {
            voiceHint.setVisibility(View.GONE);
        }
    };

    private void hideHint() {
        ui.removeCallbacks(hideHintTask);
        voiceHint.setVisibility(View.GONE);
    }

    /** 短暂提示，3 秒后自动消失，不常驻 */
    private void showHint(String msg) {
        voiceHint.setText(msg);
        voiceHint.setVisibility(View.VISIBLE);
        ui.removeCallbacks(hideHintTask);
        ui.postDelayed(hideHintTask, 3000);
    }

    /* ---------------- 按键 ---------------- */

    @Override
    public boolean onKeyDown(int keyCode, KeyEvent event) {
        if (debugInput) {
            // 滚轮在有些模拟器里会被翻成方向键/翻页键，这里把真实按键码摆出来
            showHint("按键 " + keyCode + " " + KeyEvent.keyCodeToString(keyCode));
        }
        // 频道菜单开着时，任何操作都重新计时，别让它在你挑台时消失
        if (menu == null || !menu.isShowing()) {
            if (sidebar != null && sidebar.getVisibility() == View.VISIBLE
                    && keyCode != KeyEvent.KEYCODE_BACK) {
                scheduleSidebarHide();
            }
        }
        // 菜单展开时，所有按键先交给菜单
        if (menu != null && menu.isShowing()) {
            // 任何按键（含长按连发）都算有人在用，重新数 10 秒
            menu.noteActivity();
            if (keyCode == KeyEvent.KEYCODE_BACK) {
                menu.handleBack();
                return true;
            }
            if (keyCode == KeyEvent.KEYCODE_MENU || keyCode == KeyEvent.KEYCODE_INFO) {
                menu.hide();
                return true;
            }
            if (keyCode == KeyEvent.KEYCODE_DPAD_LEFT || keyCode == KeyEvent.KEYCODE_DPAD_RIGHT) {
                // 左右键在两列之间走：右列 → 左边子项，子项 → 右列
                menu.handleKey(keyCode);
                return true;
            }
            return super.onKeyDown(keyCode, event);
        }
        if (event.getRepeatCount() == 0 && isVoiceKey(keyCode)) {
            startVoice();
            return true;
        }
        // 频道菜单开着时，方向键和确定键全交给焦点走：上下选频道、左右换分组、确定播放，
        // 不能再去调音量，否则左右键就永远进不了左边那列分组
        if (sidebar != null && sidebar.getVisibility() == View.VISIBLE) {
            boolean typing = searchBox != null && searchBox.hasFocus();
            switch (keyCode) {
                case KeyEvent.KEYCODE_DPAD_LEFT:
                    // 从频道列表往左 = 回到分组栏（上级菜单）
                    if (!typing && groupView != null && !groupView.hasFocus()) {
                        focusGroup();
                        return true;
                    }
                    return super.onKeyDown(keyCode, event);
                case KeyEvent.KEYCODE_DPAD_RIGHT:
                    // 从分组栏往右 = 进到这一组的频道列表（下级菜单）
                    if (!typing && groupView != null && groupView.hasFocus()) {
                        focusCurrentChannel();
                        return true;
                    }
                    return super.onKeyDown(keyCode, event);
                case KeyEvent.KEYCODE_DPAD_UP:
                case KeyEvent.KEYCODE_DPAD_DOWN:
                case KeyEvent.KEYCODE_DPAD_CENTER:
                case KeyEvent.KEYCODE_ENTER:
                    return super.onKeyDown(keyCode, event);
                default:
                    break;
            }
        }
        // 播放界面直接按数字键跳台：输入几位就跳第几个
        // 只认第一次按下，长按连发不重复累加，避免按住 2 变成「222」
        if (event.getRepeatCount() == 0
                && keyCode >= KeyEvent.KEYCODE_0 && keyCode <= KeyEvent.KEYCODE_9) {
            return onDigitKey(keyCode - KeyEvent.KEYCODE_0);
        }
        if (event.getRepeatCount() == 0
                && keyCode >= KeyEvent.KEYCODE_NUMPAD_0 && keyCode <= KeyEvent.KEYCODE_NUMPAD_9) {
            return onDigitKey(keyCode - KeyEvent.KEYCODE_NUMPAD_0);
        }
        // 数字还有没提交的，按一下确定键就立刻跳，不用干等 2 秒
        if ((keyCode == KeyEvent.KEYCODE_DPAD_CENTER || keyCode == KeyEvent.KEYCODE_ENTER
                || keyCode == KeyEvent.KEYCODE_NUMPAD_ENTER) && commitDigitNow()) {
            return true;
        }
        switch (keyCode) {
            case KeyEvent.KEYCODE_DPAD_UP:
                // 播放界面上下键 = 顺序换台
                step(-1);
                return true;
            case KeyEvent.KEYCODE_DPAD_DOWN:
                step(1);
                return true;
            case KeyEvent.KEYCODE_DPAD_LEFT:
                // 左键：暂停（时移）状态下快退；直播状态短按切上一条线路，长按快退 30 秒
                if (timeshift && (tsPaused || event.getRepeatCount() > 0)) {
                    if (event.getRepeatCount() <= 1) {
                        seekBy(-30000);
                    }
                    return true;
                }
                if (switchSource(-1)) {
                    return true;
                }
                if (timeshift) {
                    seekBy(-30000);
                    return true;
                }
                showHint("这个台只有一条线路；长按左右键是快退/快进（需先开启时移）");
                return true;
            case KeyEvent.KEYCODE_DPAD_RIGHT:
                if (timeshift && (tsPaused || event.getRepeatCount() > 0)) {
                    if (event.getRepeatCount() <= 1) {
                        seekBy(30000);
                    }
                    return true;
                }
                if (switchSource(1)) {
                    return true;
                }
                if (timeshift) {
                    seekBy(30000);
                    return true;
                }
                showHint("这个台只有一条线路；长按左右键是快退/快进（需先开启时移）");
                return true;
            // 遥控器音量键：和滚轮同一套，调系统媒体流
            case KeyEvent.KEYCODE_VOLUME_UP:
                stepStream(1);
                return true;
            case KeyEvent.KEYCODE_VOLUME_DOWN:
                stepStream(-1);
                return true;
            case KeyEvent.KEYCODE_VOLUME_MUTE: {
                android.media.AudioManager am = audio();
                if (am != null) {
                    try {
                        int cur = am.getStreamVolume(android.media.AudioManager.STREAM_MUSIC);
                        if (cur > 0) {
                            lastVolume = cur;
                            am.setStreamVolume(android.media.AudioManager.STREAM_MUSIC, 0, 0);
                            showHint("音量 0% 已静音");
                        } else {
                            am.setStreamVolume(android.media.AudioManager.STREAM_MUSIC,
                                    (int) Math.max(1, lastVolume), 0);
                            showVolumeBar();
                        }
                    } catch (Throwable ignored) {
                    }
                }
                return true;
            }
            case KeyEvent.KEYCODE_MEDIA_NEXT:
            case KeyEvent.KEYCODE_CHANNEL_UP:
            case KeyEvent.KEYCODE_PAGE_DOWN:
                step(1);
                return true;
            case KeyEvent.KEYCODE_MEDIA_PREVIOUS:
            case KeyEvent.KEYCODE_CHANNEL_DOWN:
            case KeyEvent.KEYCODE_PAGE_UP:
                step(-1);
                return true;
            case KeyEvent.KEYCODE_DPAD_CENTER:
            case KeyEvent.KEYCODE_ENTER:
                // 开了时移且列表收着：确认键当暂停 / 继续用；否则还是叫出频道菜单
                if (timeshift && sidebar.getVisibility() != View.VISIBLE) {
                    toggleTimeshiftPause();
                    return true;
                }
                if (sidebar.getVisibility() != View.VISIBLE) {
                    showSidebar();
                    return true;
                }
                return super.onKeyDown(keyCode, event);
            case KeyEvent.KEYCODE_MEDIA_REWIND:
            case KeyEvent.KEYCODE_MEDIA_STEP_BACKWARD:
                if (timeshift) {
                    seekBy(-30000);
                    return true;
                }
                return super.onKeyDown(keyCode, event);
            case KeyEvent.KEYCODE_MEDIA_FAST_FORWARD:
            case KeyEvent.KEYCODE_MEDIA_STEP_FORWARD:
                if (timeshift) {
                    seekBy(30000);
                    return true;
                }
                return super.onKeyDown(keyCode, event);
            case KeyEvent.KEYCODE_MENU:
            case KeyEvent.KEYCODE_INFO:
                if (event.getRepeatCount() > 0) {
                    // 长按菜单键直接进设置
                    startActivityForResult(
                            new Intent(MainActivity.this, SettingsActivity.class), REQ_SETTINGS);
                } else {
                    toggleSidebar();
                }
                return true;
            case KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE:
            case KeyEvent.KEYCODE_MEDIA_PAUSE:
            case KeyEvent.KEYCODE_MEDIA_PLAY:
                // 遥控器的播放/暂停键也走时移那一套，状态才能和左右键对齐
                if (timeshift) {
                    toggleTimeshiftPause();
                    return true;
                }
                if (player != null) {
                    if (player.isPlaying()) {
                        player.pause();
                    } else {
                        player.play();
                    }
                }
                return true;
            case KeyEvent.KEYCODE_BACK:
                if (!tvMode) {
                    // 手机/平板：返回键得留给系统退出 App，只负责收列表
                    if (sidebar.getVisibility() == View.VISIBLE) {
                        hideSidebar();
                        return true;
                    }
                    return super.onKeyDown(keyCode, event);
                }
                // 频道菜单开着时，返回键先把它关掉
                if (sidebar.getVisibility() == View.VISIBLE) {
                    hideSidebar();
                    return true;
                }
                // 频道菜单关着时，返回键先弹「设置 / 退出」两选题，
                // 选「设置」才进右边的设置面板（照 主流播放器 的样子）
                showExitMenu();
                return true;
            default:
                break;
        }
        if (keyCode >= KeyEvent.KEYCODE_1 && keyCode <= KeyEvent.KEYCODE_9) {
            int n = keyCode - KeyEvent.KEYCODE_1;
            List<Channel> list = adapter.getData();
            if (n < list.size()) {
                play(list.get(n), false);
            }
            return true;
        }
        return super.onKeyDown(keyCode, event);
    }

    /** 遥控器语音键：VOICE_ASSIST(231) / ASSIST(219) / SEARCH(84) */
    private boolean isVoiceKey(int keyCode) {
        if (keyCode == KC_VOICE_ASSIST || keyCode == KC_ASSIST) {
            return true;
        }
        return keyCode == KC_SEARCH && (searchBox == null || !searchBox.hasFocus());
    }

    private void hideSystemBars() {
        getWindow().getDecorView().setSystemUiVisibility(
                View.SYSTEM_UI_FLAG_LAYOUT_STABLE
                        | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
                        | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                        | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                        | View.SYSTEM_UI_FLAG_FULLSCREEN
                        | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY);
    }

    private void toast(String msg) {
        Toast.makeText(this, msg, Toast.LENGTH_SHORT).show();
    }

    @Override
    protected void onDestroy() {
        if (asr != null) {
            asr.shutdown();
            asr = null;
        }
        if (assistRx != null) {
            try {
                unregisterReceiver(assistRx);
            } catch (Exception ignored) {
            }
            assistRx = null;
        }
        listening = false;
        if (sr != null) {
            try {
                sr.cancel();
                sr.destroy();
            } catch (Exception ignored) {
            }
            sr = null;
        }
        if (player != null) {
            player.release();
            player = null;
        }
        ui.removeCallbacksAndMessages(null);
        super.onDestroy();
    }
}
