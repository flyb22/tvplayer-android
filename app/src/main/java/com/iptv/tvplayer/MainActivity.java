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
    /** 当前选中的分组，null = 收藏 */
    private String currentGroup = null;
    /** 分组栏第一项的固定名字：收藏夹（频道存在本机偏好里） */
    static final String FAV = "收藏";
    /** 收藏的台名，存在本机 pref 里，跟直播源换了也还在 */
    private final java.util.LinkedHashSet<String> favs = new java.util.LinkedHashSet<>();
    /** 台名 → 台号（同名台取最靠前那个号），收藏视图里补号用 */
    private final java.util.HashMap<String, Integer> nameNo = new java.util.HashMap<>();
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
            // 只对局域网里的源猜端口：公网 CDN（芒果、快手这些）根本没有 8082/1905，
            // 猜出来的只是几条必然超时的废地址，白等 15 秒
            if (!isLanHost(host)) {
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
    /** 当前是否在播「源列表第 0 条」＝官网直播页；false 表示在播源里的 m3u */
    private boolean useOfficial = false;

    /** 局域网地址判断：这类源才可能在 8082/1905 上另开代理端口 */
    private static boolean isLanHost(String host) {
        if (host == null) {
            return false;
        }
        String h = host.toLowerCase();
        if ("localhost".equals(h) || h.endsWith(".local")) {
            return true;
        }
        if (h.startsWith("192.168.") || h.startsWith("10.") || h.startsWith("127.")) {
            return true;
        }
        if (h.startsWith("172.")) {
            try {
                int s = Integer.parseInt(h.split("\\.")[1]);
                return s >= 16 && s <= 31;
            } catch (Throwable ignored) {
                return false;
            }
        }
        return false;
    }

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
    private TextView srcTag;        // 出画面后左下角那行「当前：官网网页 / 直播源 1」

    /** 播放界面连按返回的计数：1.5 秒内第 4 下直接退出，单按才弹「设置 / 退出」 */
    private int backBurst;
    private long backBurstAt;
    private final Runnable exitMenuDelay = new Runnable() {
        @Override
        public void run() {
            backBurst = 0;
            showExitMenu();
        }
    };
    private final Runnable hideSrcTagTask = new Runnable() {
        @Override public void run() {
            if (srcTag == null) return;
            srcTag.animate().cancel();
            srcTag.animate().alpha(0f).setDuration(500).withEndAction(new Runnable() {
                @Override public void run() {
                    if (srcTag != null) srcTag.setVisibility(View.GONE);
                }
            }).start();
        }
    };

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
    /** 调试：--es group 分组名 启动后先切到这一分组，验证「跨选分类」 */
    private String debugGroup = null;
    private float volume = 1f;
    private float lastVolume = 1f;               // 静音前那次音量，取消静音用
    private boolean tvMode;
    private int retryCount = 0;

    /* ---- 返回键菜单里的各项设置 ---- */
    private MenuOverlay menu;
    private android.widget.VideoView sysView;   // 系统播放器引擎，兼容性最强
    /**
     * IJK 引擎（ffmpeg 内核）。IPTV 的源经常有不规范的分片、跳变的时间戳，
     * ExoPlayer 遇到会整条流报错重载，IJK 是丢帧接着播，观感上就是"不断"。
     */
    private android.view.SurfaceView ijkView;
    private tv.danmaku.ijk.media.player.IjkMediaPlayer ijk;
    /**
     * 「我的電視·一」用的就是这个路子：把地址丢给 WebView 里的 HTML5 video，
     * 播放交给 Chromium 媒体管线。它连一个 native 播放器都没带，靠的就是这套。
     */
    private android.webkit.WebView webView;
    private boolean webPlaying;
    /** 本次网页档加载的是官网直播页（而不是内联 HTML 直链） */
    private boolean webPageMode;
    /** 官网直播页这次试过没成功，同一个台别再重复试，直接走直链 */
    private boolean webPageFailed;
    private String webPageFailedFor;
    /** 累计切台次数与上次打内存日志的时刻，用来观察长跑时 WebView 内存有没有往上爬 */
    private int webSwitchCount;
    private long memLogAt;
    /** 网页档播不了时临时改走「智能解码」那条链（Exo → 系统 → IJK），不改用户选的档位 */
    private boolean webToSmart;
    private android.media.MediaPlayer sysMp;    // VideoView 内部的播放器，用来调音量
    private int engine = 0;                     // 0 ExoPlayer / 1 系统播放器（由 decoderMode 派生）
    private int decoderMode = 4;                // 0软解 1硬解 2原生 3内置 4智能 5自动 6兼容
    private boolean autoFallback = true;        // 「智能」：ExoPlayer 播不了时自动换系统播放器
    private boolean autoBackup = true;          // 主源全部失败后自动切备用源
    /**
     * 智能模式的本轮自动降级档位：0 没降过 / 1 已退到系统播放器 / 2 已退到 IJK。
     * 只增不减，避免「Exo 失败→系统→Exo」来回弹。
     */
    private int autoLevel = 0;
    private int resizeMode = 1;                 // 0 全屏 1 原始比例 2 16:9 3 4:3
    private boolean softDecode = false;         // 解码方式：false 自动 / true 优先软解
    private int timeoutSec = 15;                // 超时换源秒数，0 = 不换
    // 官网直播页单独给的时间：页面加载 + 播放器初始化 + 拿 token 都比直链慢，
    // 真机（我的電視·一）也是要十几秒才出画面的，所以不跟着 m3u 的 15 秒走
    private static final int WEB_WAIT_SEC = 45;
    /** 用户手动按左右键切到官网页：这一次不受「失败过只等 12 秒」的限制，给满 WEB_WAIT_SEC */
    private volatile boolean webManualPick = false;
    /** 官网页出画面时回传的页面身份（URL|标题|正文），用来核对台标 */
    private volatile String webIdentText = null;
    private static final int SRC_TAG_MS = 5000;   // 左下角「当前：…」提示显示时长
    private final Set<String> hiddenGroups = new HashSet<>();
    private boolean showListOnStart = false;
    private boolean showInfo = false;    // 频道名浮层，默认不显示
    /** 多源线路口径：false=只算同一分组内的同名（对齐 主流播放器），true=整个清单同名都算 */
    private boolean mergeAllLines = true;
    /** 自动挑线：优先直连、把中继(relay)排到最后。关掉就严格按清单顺序播 */
    private boolean smartPick = false;
    /** 跨组借线：本组线路全挂了，再借用别的分组里同名台的地址（列表显示不变） */
    private boolean borrowGroup = false;
    /** 跨源借线：借用同一服务 /txt 端点和备用源里的同名台地址 */
    private boolean borrowSrc = false;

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
    private int cooldownRetry = 0;               // 源站在冷却/限流时等一会儿重试了几次
    private int playSeq = 0;                     // 播放序号，用来作废过期的延时回调
    private boolean rememberLine = false;        // 记忆多源：记住每个台上次用的线路
    private boolean webSlotMem = true;           // 记住能播的官网页是哪一套（0 央视频 / 1 央视网）
    private String lastHeard = "";               // 这次语音听到的字，提示条上对照用
    private boolean voiceDone = false;           // 本轮语音已出结果/已判无声音，停刷电平条
    private final StringBuilder digitBuf = new StringBuilder();   // 数字键跳台累计
    private android.widget.LinearLayout digitOverlay;             // 屏幕正中的数字输入框
    private android.widget.TextView digitNumView, digitNameView;
    private boolean firstFrameShown = false;     // 这一条线路是否真的出画面了
    private boolean rememberLast = true;
    /** 自动选麦：录音前自动挑那个真正有信号的输入设备（关掉就用系统默认路由） */
    private boolean autoMic = true;
    /** 语音换台：按住遥控器语音键说话换台；关掉后语音键不再触发识别 */
    private boolean voiceCmd = true;
    /** 语音键交给夏杰语音：开着时本 App 不抢语音键，避免两个提示、两路抢麦 */
    private boolean voiceBySharjeck = true;
    /** 语音麦桥总开关：关掉后桥不再转发按键，等于语音键失效 */
    private boolean voiceBridge = true;
    /** 高精度离线识别：用 SenseVoice 大模型，慢但准；关掉用 paraformer-small */
    private boolean asrHighAcc = true;
    /** 识别方式：true=关键词（v17.1 那套 5MB 词表匹配，喊台名最准），false=整句识别 */
    private boolean asrKeyword = true;
    /**
     * 本机离线引擎总开关：关掉后整句模型和关键词模型一个都不加载，
     * 语音键直接交给夏杰；盒子性能差、每次加载要等十几秒时用这个开关省事
     */
    private boolean offlineVoice = true;
    /** 网页档优先走电视台官网直播页（更稳，代价是首屏慢一点、页面可能带广告层） */
    private boolean webOfficial = true;
    /** 这台机器有没有可用的系统 WebView（部分电视盒子把它阉掉了，网页档会直接黑屏） */
    private boolean webViewUsable = true;
    /**
     * 自有源（央视频直连）：App 进程内自己算 cKey、换出明文 m3u8，再交给播放器。
     * 不依赖外部网关、不建 WebView，也不占网页档那 150MB。设置面板里可关。
     */
    private boolean ownSrc = true;
    /** 下一次 play() 只用传进来的这条地址（直连签出的本地清单），别按台名把旧线路合并回来 */
    private boolean directUrlOnly = false;
    /** 这一轮直连失败过：本次播放退回原地址，别再立刻重签一次 */
    private boolean yspOffForNow = false;
    /** 直连失败后的冷静期：只给 90 秒。CDN 抽风一次不该把这个台封十分钟 */
    private static final long YSP_COOLDOWN_MS = 90L * 1000;
    /**
     * 扫台判定窗口：距上一次换台不到 20 秒，说明用户还在连着翻台。
     * 这种情况先走路由那几条线，不拿签名配额去撞——签一次要占 45 秒窗口，
     * 翻台时前一台还没播稳就要签下一台，结果是全部排队、全部空白。
     */
    private static final long SWEEP_WIN_MS = 20000L;
    /** 上一次真正换台（不含同台切线路）的时刻，0 表示本轮启动后还没换过 */
    private long lastSwitchAt = 0;
    /** 本次这条线路是"扫台时的临时落脚"，别走自有源 */
    private boolean sweepSkipYsp = false;
    /**
     * 一次性的"先播线路"标记：启动/切台时先让路由线路出画，自有源在后台签，
     * 签通并自检过才切过去。不再出现"先卡在签名、没画面、最后还黑着"。
     */
    private boolean routeFirst = false;
    /**
     * 后台预签：启动后把常用台的播放地址先签好存本地，换台直接命中，不用现场签名。
     * 设置面板里可以关掉，用来对比"预签"和"现签"哪种手感好。
     */
    private boolean preSign = true;
    private static final String[] PRESIGN_LIST = {
            "CCTV1综合", "CCTV2财经", "CCTV3综艺", "CCTV4中文国际",
            "CCTV5体育", "CCTV5+体育赛事", "CCTV6电影", "CCTV13新闻"
    };
    private boolean presignRunning = false;
    private int presignIdx = 0;
    private boolean presignBootDone = false;
    /** 上次因网页卡住触发重播的时间，防止脚本反复上报把降级链打乱 */
    private long lastWebStallAt = 0;
    /** 这个台是不是已经换用过「另一套官网页」（央视：央视频 → 央视网） */
    private boolean webAltUsed = false;
    /** 现在播的是第几套官网页：0 = 首选（央视频），1 = 备选（央视网） */
    private int webPageSlot = 0;

    /** 官网页开始加载的时刻，用来限制「有进展就续命」的总时长 */
    private long webPageStartAt = 0;
    /**
     * 官网页在慢慢起播（央视频那套要拉 wasm、拿 token、建 MSE，实测 30 秒上下才出第一帧），
     * 这时候超时看门狗不能一刀切。只要页面里的 video 已经在缓冲（readyState>0 或走的是 MSE 的 blob:），
     * 就把超时往后推，最多推到总时长 90 秒。
     */
    private final Runnable webProgressTask = new Runnable() {
        @Override
        public void run() {
            if (!webPageMode || webView == null || firstFrameShown) {
                return;
            }
            try {
                webView.evaluateJavascript(
                        "(function(){var vs=document.querySelectorAll('video');var b=0;"
                                + "for(var i=0;i<vs.length;i++){var v=vs[i];"
                                + "if(v.readyState>b)b=v.readyState;"
                                + "var s=v.currentSrc||v.src||'';"
                                + "if(s.indexOf('blob:')===0&&b<1)b=1;"
                                + "if(v.currentTime>0.05&&b<2)b=2;}"
                                + "return ''+b;})()",
                        new android.webkit.ValueCallback<String>() {
                            @Override
                            public void onReceiveValue(String s) {
                                try {
                                    int b = Integer.parseInt(s.replace("\"", "").trim());
                                    long elapsed = System.currentTimeMillis() - webPageStartAt;
                                    if (b >= 1 && elapsed < 90000) {
                                        android.util.Log.i("PLAY", "官网页还在缓冲（rs=" + b
                                                + "，" + (elapsed / 1000) + "s），超时续 15 秒");
                                        ui.removeCallbacks(srcTimeoutTask);
                                        ui.postDelayed(srcTimeoutTask, 15000L);
                                    }
                                } catch (Throwable ignored) {
                                }
                                if (webPageMode && !firstFrameShown) {
                                    ui.postDelayed(webProgressTask, 4000);
                                }
                            }
                        });
            } catch (Throwable ignored) {
            }
        }
    };
    /** 绑定到 WebView 的 JS 桥，看门狗要直接调它 */
    private WebBridge webBridge;
    /** Java 侧看门狗：不依赖页面里的脚本，自己每 3 秒问一次时间轴 */
    private double webPollMax = -1;
    private long webPollAt = 0;
    private final Runnable webPollTask = new Runnable() {
        @Override
        public void run() {
            if (!webPageMode || !firstFrameShown || webView == null) {
                return;
            }
            try {
                webView.evaluateJavascript(
                        "(function(){var vs=document.querySelectorAll('video');var t=-1;"
                                + "for(var i=0;i<vs.length;i++){var w=vs[i];"
                                + "if(!w.ended&&w.currentTime>t)t=w.currentTime;}"
                                + "return t+'/'+vs.length;})()",
                        new android.webkit.ValueCallback<String>() {
                            @Override
                            public void onReceiveValue(String s) {
                                try {
                                    if (s != null && s.indexOf('/') > 0) {
                                        String v = s.replace("\"", "");
                                        double t = Double.parseDouble(
                                                v.substring(0, v.indexOf('/')));
                                        long now = System.currentTimeMillis();
                                        if (t > webPollMax + 0.2) {
                                            webPollMax = t;
                                            webPollAt = now;
                                        } else if (webPollAt > 0 && now - webPollAt > 5000) {
                                            webPollAt = now;
                                            android.util.Log.i("PLAY", "看门狗：时间轴 5 秒没动");
                                            if (webBridge != null) {
                                                webBridge.webPageStall();
                                            }
                                        }
                                    }
                                } catch (Throwable ignored) {
                                }
                                ui.postDelayed(webPollTask, 2000);
                            }
                        });
            } catch (Throwable ignored) {
                ui.postDelayed(webPollTask, 2000);
            }
        }
    };

    /**
     * 语音麦桥在按下/松开语音键时发来的闪避通知。
     * 盒子的麦就在电视旁边，说话时电视伴音会被一起录进去，识别结果常常变成电视里正在播的台词。
     * 收令就把自己播放器的音量降到 0，从声源上掐掉电视声音，比压系统音量干净得多。
     */
    private final android.content.BroadcastReceiver duckRx = new android.content.BroadcastReceiver() {
        @Override
        public void onReceive(android.content.Context c, Intent i) {
            boolean on = i != null && i.getBooleanExtra("on", true);
            try {
                if (player != null) {
                    player.setVolume(on ? 0f : volume);
                }
                if (sysMp != null) {
                    float v = on ? 0f : volume;
                    sysMp.setVolume(v, v);
                }
                if (ijk != null) {
                    float v = on ? 0f : volume;
                    ijk.setVolume(v, v);
                }
            } catch (Throwable ignored) {
            }
            android.util.Log.i("VOICEHOLD", "电视声闪避 on=" + on + " 当前音量=" + volume);
        }
    };

    /**
     * 夏杰语音叫过来的指令会走到这里：说「湖南卫视」就是 channel=湖南卫视，
     * 说「下一个」之类就是 cmd=next。App 已经在前面时也能直接换台。
     */
    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        if (intent == null) {
            return;
        }
        // 每次被叫起来顺手补一次登记（内部有 30 秒限流）
        LiveVoiceService.registerToSharjeck(this);
        String ch = intent.getStringExtra("channel");
        if (ch != null && !ch.trim().isEmpty()) {
            String n = ch.trim();
            if (all.isEmpty()) {
                pendingName = n;
                return;
            }
            Channel c = null;
            if (n.matches("\\d{1,4}")) {
                c = findByNumber(Integer.parseInt(n));
            }
            if (c == null) {
                c = findByName(all, n);
            }
            if (c == null && n.length() > 1 && n.endsWith("台")) {
                c = findByName(all, n.substring(0, n.length() - 1));
            }
            if (c != null) {
                // 和手动换台一个姿势：侧栏同步过去，底部出频道条
                syncSidebarTo(c);
                play(c, false);
            } else {
                showHint("没找到频道：" + n);
            }
            return;
        }
        String cmd = intent.getStringExtra("cmd");
        if (cmd != null) {
            String s = cmd.toLowerCase();
            // 调试用：查 HFP 连接并拉起 SCO，看遥控器是否走通话链路
            if (s.contains("scoprobe")) {
                ScoProbe.run(this);
                return;
            }
            // 调试用：被动监听遥控器所有通知特征，等它自己吐音频
            if (s.contains("blesniff")) {
                BleSniff.run(this);
                return;
            }
            // 调试用：从 HDMI 放一段 wav，供盒子麦克风自测
            if (s.contains("playwav")) {
                String p = getIntent().getStringExtra("path");
                PlayWav.play(this, p == null ? "/sdcard/tjty.wav" : p);
                return;
            }
            // 调试用：录音路由对拍（逐设备 × 采样率，带自激）
            if (s.contains("micprobe5")) {
                MicProbe5.run(this);
                return;
            }
            // 调试用：音频设备/麦克风状态全量诊断
            if (s.contains("audiodiag")) {
                AudioDiag.run(this);
                return;
            }
            // 调试用：订阅遥控器 BLE 语音通道（fd12），试收音频流
            if (s.contains("blevoice")) {
                BleVoice.run(this);
                return;
            }
            // 调试用：蓝牙语音探针，列出遥控器所有 GATT 服务/特征
            if (s.contains("bleprobe")) {
                BleProbe.run(this);
                return;
            }
            // 调试用：am start --es cmd menu 直接拉开右边设置面板
            if (s.contains("menu")) {
                openSettingsPanel();
                return;
            }
            // 调试用：am start --es cmd lines 只看当前台收进几条线路
            if (s.contains("lines")) {
                if (current != null) {
                    collectSources(current);
                }
                android.util.Log.i("LINE", "手动 dump：线路数=" + srcList.size() + " 命中=" + srcIndex);
                for (int i = 0; i < srcList.size(); i++) {
                    android.util.Log.i("LINE", "  [" + (i + 1) + "] " + srcList.get(i).group
                            + " " + srcList.get(i).url);
                }
                return;
            }
            if (s.contains("micprobe4")) {
                MicProbe.runDual(this);
                return;
            }
            if (s.contains("micprobe3")) {
                new Thread(new Runnable() {
                    @Override
                    public void run() {
                        MicProbe.runKeepAlive(MainActivity.this);
                    }
                }, "probe3").start();
                return;
            }
            // 调试用：两种录音绕行方案对比（重建 AudioRecord / MediaRecorder）
            if (s.contains("micprobe2")) {
                new Thread(new Runnable() {
                    @Override
                    public void run() {
                        MicProbe.runRestart(MainActivity.this);
                        MicProbe.runMediaRecorder(MainActivity.this, 10);
                    }
                }, "probe2").start();
                return;
            }
            // 调试用：边播人声边录音，验证麦克风到底能不能收到声音
            if (s.contains("playtest")) {
                MicProbe.runWithPlayback(this,
                        new java.io.File(getExternalFilesDir(null), "tvtest.wav"), 5000);
                return;
            }
            if (s.contains("loopplay")) {
                MicProbe.runWithPlayback(this,
                        new java.io.File(getExternalFilesDir(null), "tvtest.wav"), 25000);
                return;
            }
            // 调试用：麦克风通路自检，7 种录音源各录 1.5 秒报电平
            if (s.contains("micprobe")) {
                MicProbe.run(this);
                return;
            }
            // 调试用：am start --es cmd voice 就能单独试语音链路，不用去按遥控器
            if (s.contains("voice") || s.contains("语音")) {
                startVoiceEntry();
                return;
            }
            // 调试用：识别 files/tvtest.wav 并直接走一遍换台，核对模型与匹配全链路
            if (s.contains("asrtest")) {
                new Thread(new Runnable() {
                    @Override
                    public void run() {
                        java.io.File f = new java.io.File(getExternalFilesDir(null), "tvtest.wav");
                        android.util.Log.i("SENSE", "开始识别文件 " + f.getAbsolutePath()
                                + " 存在=" + f.exists());
                        final String t = SenseAsr.recognizeWav(MainActivity.this, f);
                        android.util.Log.i("SENSE", "文件结果=" + t);
                        if (t != null) {
                            runOnUiThread(new Runnable() {
                                @Override
                                public void run() {
                                    switchByVoiceText(t);
                                }
                            });
                        }
                    }
                }, "asrtest").start();
                return;
            }
            if (s.contains("next") || s.contains("下一") || s.contains("下个")) {
                step(1);
            } else if (s.contains("prev") || s.contains("上一") || s.contains("上个")) {
                step(-1);
            }
        }
    }

    @Override
    protected void onCreate(@Nullable Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        INSTANCE = this;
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
        // 向「夏杰语音」登记：盒子上的语音键是它接管的，登记过它才会把
        // 「湖南卫视」这类指令发给我们（见 LiveVoiceService 里的说明）
        LiveVoiceService.registerToSharjeck(this);
        // 遥控原始按键探针
        startKeyTrace();
        // 语音麦桥在按下语音键时会让本机播放器静音，掐掉电视伴音干扰
        try {
            android.content.IntentFilter duckFilter =
                    new android.content.IntentFilter("com.iptv.tvplayer.action.DUCK");
            try {
                unregisterReceiver(duckRx);
            } catch (Throwable ignored) {
            }
            if (android.os.Build.VERSION.SDK_INT >= 33) {
                registerReceiver(duckRx, duckFilter, android.content.Context.RECEIVER_EXPORTED);
            } else {
                registerReceiver(duckRx, duckFilter);
            }
        } catch (Throwable t) {
            android.util.Log.i("VOICEHOLD", "注册闪避广播失败：" + t);
        }
        // 离线识别模型的加载挪到 loadSettings 之后：
        // 语音键交给夏杰时根本不加载，省掉 20 秒启动开销和几十 MB 内存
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
        // 遥控器长按要连走，只能直接读输入设备：这台盒子的输入栈会把「按住 4 秒」
        // 压成一次「按下-抬起」，App 层永远看不到长按
        startKeyWatch();

        tvMode = getResources().getConfiguration().smallestScreenWidthDp >= 600;

        playerView = findViewById(R.id.playerView);
        listView = findViewById(R.id.listView);
        FastScrollBar fastScroll = findViewById(R.id.fastScroll);
        if (fastScroll != null) {
            fastScroll.attach(listView);
        }
        sidebar = findViewById(R.id.sidebar);
        // 标题后面挂个小字版本号，一眼看出盒子装的是哪一版
        TextView ver = findViewById(R.id.appVer);
        if (ver != null) {
            String v = appVersion();
            ver.setText("v" + v);
        }
        btnMenu = findViewById(R.id.btnMenu);
        btnVoice = findViewById(R.id.btnVoice);
        searchBox = findViewById(R.id.searchInput);
        status = findViewById(R.id.status);
        nowPlaying = findViewById(R.id.nowPlaying);
        voiceHint = findViewById(R.id.voiceHint);
        srcTag = findViewById(R.id.srcTag);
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

        // IJK 引擎画在自己的 SurfaceView 上，跟上面两个引擎一样叠满屏，按需切显示
        ijkView = new android.view.SurfaceView(this);
        ijkView.setVisibility(View.GONE);
        vp.addView(ijkView, Math.min(vp.indexOfChild(sysView) + 1, vp.getChildCount()), vlp);

        // WebView 引擎：跟「我的電視·一」一样，交给 Chromium 的 HTML5 video 播
        // 有些盒子的 WebView 内核是坏的（缺 so、被删过 oat、或者内核跟系统的图形栈不兼容），
        // 一构造就抛异常。那种机器上宁可没有网页档，也不能让整个播放界面跟着崩，
        // 所以这里从头到尾兜住异常，失败就标记 webViewUsable=false，直接走本地解码
        if (android.os.Build.VERSION.SDK_INT < 26) {
            // Android 7 这一代盒子：系统 WebView 是 Chromium 5x 的老内核，解析不了央视频那套页面；
            // 换成新版内核又会把这代 Amlogic 的 surfaceflinger 带崩（整个盒子重启）。
            // 这种机器上干脆不建 WebView，网页档直接停用，一律走本地解码
            webView = null;
            webViewUsable = false;
            android.util.Log.i("PLAY", "Android 7 及以下不启用 WebView 网页档");
        } else {
        try {
        webView = new android.webkit.WebView(this);
        // 打开远程调试：adb forward 到 localhost:9222 就能看页面 DOM，排查"有画面但错台"用
        try {
            android.webkit.WebView.setWebContentsDebuggingEnabled(true);
        } catch (Throwable ignored) {
        }
        webView.setBackgroundColor(0xFF000000);
        webView.setVisibility(View.GONE);
        android.webkit.WebSettings ws = webView.getSettings();
        ws.setJavaScriptEnabled(true);
        // 没有用户手势也要能自动播
        ws.setMediaPlaybackRequiresUserGesture(false);
        ws.setDomStorageEnabled(true);
        // 官网页的 js/css 每次切台都要重下，走缓存能省掉几百毫秒；
        // 直播流本身带时间戳、不进缓存，所以这里放宽不会看到旧内容
        try {
            ws.setCacheMode(android.webkit.WebSettings.LOAD_CACHE_ELSE_NETWORK);
        } catch (Throwable ignored) {
        }
        // 用桌面版 Chrome 的 UA 去要页面。央视这类官网播放器按 UA 分流：
        // 认出 WebView/手机 UA 时给的那套播放器（或者干脆不给流）经常起不来，
        // 桌面 UA 拿到的就是它自己在电脑上放的那套，最接近「网页能看」的状态。
        // 这里跟「我的電視·一」用同一串 Mac Chrome UA —— 它连央视频那套播放器都能起来
        try {
            ws.setUserAgentString("Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)"
                    + " AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Safari/537.36");
        } catch (Throwable ignored) {
        }
        // 官网直播页是 https 里套 http 的流，不禁混合内容会直接黑屏
        ws.setMixedContentMode(android.webkit.WebSettings.MIXED_CONTENT_ALWAYS_ALLOW);
        // 先探一下这台机器有没有 WebView 内核。运营商盒子阉掉 WebView 的不在少数，
        // 那种机器上网页档只会黑到底，不如一开始就绕开，直接走本地解码
        try {
            if (android.os.Build.VERSION.SDK_INT >= 26) {
                webViewUsable = android.webkit.WebView.getCurrentWebViewPackage() != null;
            }
            if (!webViewUsable) {
                android.util.Log.i("PLAY", "系统没有可用 WebView，网页档这次不用");
            } else {
                android.util.Log.i("PLAY", "WebView 内核：" + webView.getSettings().getUserAgentString());
            }
        } catch (Throwable t) {
            webViewUsable = false;
        }
        webView.addJavascriptInterface(webBridge = new WebBridge(), "ANDROID");
        // 调试用：把页面 console 全打到 logcat（tag TVPJS），官网页为什么起不来全靠这个
        webView.setWebChromeClient(new android.webkit.WebChromeClient() {
            @Override
            public boolean onConsoleMessage(android.webkit.ConsoleMessage cm) {
                android.util.Log.i("TVPJS", cm.messageLevel() + " " + cm.message()
                        + " @" + cm.sourceId() + ":" + cm.lineNumber());
                return true;
            }
        });
        webView.setWebViewClient(new android.webkit.WebViewClient() {
            @Override
            public void onPageCommitVisible(android.webkit.WebView v, String url) {
                // 页面一露脸就注入黑幕，别等 onPageFinished（那会儿导航栏已经被看到了）
                if (webPageMode) {
                    try {
                        v.evaluateJavascript(WebSource.CLEAN_JS, null);
                    } catch (Throwable ignored) {
                    }
                }
            }

            @Override
            public void onPageFinished(android.webkit.WebView v, String url) {
                // 官网页加载完再补一次：把 video 拉全屏、清遮罩、强制自动播
                if (webPageMode) {
                    try {
                        v.evaluateJavascript(WebSource.CLEAN_JS, null);
                    } catch (Throwable ignored) {
                    }
                }
            }
        });
        vp.addView(webView, Math.min(vp.indexOfChild(ijkView) + 1, vp.getChildCount()), vlp);
        } catch (Throwable tw) {
            android.util.Log.w("PLAY", "WebView 初始化失败，网页档停用：" + tw);
            webViewUsable = false;
            webView = null;
        }
        }

        // 播放界面滚轮调音量：画面这块由 playerView / sysView / 它们的父容器各挂一道，
        // 指针落在画面上时事件被谁接住都能处理，不用只指望 Activity 那一层
        bindScrollVolume(playerView);
        bindScrollVolume(sysView);
        bindScrollVolume(ijkView);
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
        ijkView.setOnTouchListener(tapForMenu);
        // 网页档的整个画面都是 HTML，点击会被页面自己吃掉，
        // 挂上同一套判定，点一下照样叫出侧栏；顺便让 WebView 不抢焦点，
        // 遥控的方向键/确认键才能回到 Activity
        if (webView != null) {
        webView.setOnTouchListener(tapForMenu);
        webView.setFocusable(false);
        webView.setFocusableInTouchMode(false);
        webView.setClickable(false);
        }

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

            @Override
            public void onLongPick(Channel ch) {
                toggleFav(ch.name);
            }
        });
        adapter.setFavs(favs);
        // 列表最上面一行再按↑ = 上到顶栏（搜索框），再按→ 就能到设置齿轮；
        // 不然齿轮永远进不去
        adapter.setOnTopEdge(new Runnable() {
            @Override
            public void run() {
                if (btnSettings != null) {
                    btnSettings.requestFocus();
                } else if (searchBox != null) {
                    searchBox.requestFocus();
                }
            }
        });
        loadFavs();
        // 调试：--es fav 台名 直接塞一条收藏（多个用 | 分开），省得在模拟器上长按
        if (getIntent() != null) {
            String dbgFav = getIntent().getStringExtra("fav");
            if (dbgFav != null && !dbgFav.isEmpty()) {
                for (String f : dbgFav.split("\\|")) {
                    if (!f.trim().isEmpty()) {
                        favs.add(f.trim());
                    }
                }
                saveFavs();
                adapter.setFavs(favs);
            }
        }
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
        // 分组栏第一个再按↑ = 上到顶栏，和频道列表一条规则
        groupAdapter.setOnTopEdge(new Runnable() {
            @Override
            public void run() {
                if (btnSettings != null) {
                    btnSettings.requestFocus();
                }
            }
        });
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
        // 订阅列表优先：填了这一项就把所有地址合并成一个频道表，
        // 同名台的多条来源自动变成左右键可切的线路
        java.util.List<String> mu = splitUrls(sp.getString("sources", ""));
        if (!mu.isEmpty()) {
            srcMain = mu.get(0);
        }
        // 上游清单里的 /supplement 端点只在单源模式下补线路，多源合并时用不上
        if (sp.getInt("cfgVer", 1) < CFG_VER) {
            // 旧版本配置迁移入口：目前只记录版本号，旧偏好原样保留
            sp.edit().putInt("cfgVer", CFG_VER).apply();
        }

        // 官网页地址表：先用上次存下的那份，再后台去看有没有新版本
        String dbgMapUrl = getIntent() == null ? null : getIntent().getStringExtra("webmapurl");
        if (dbgMapUrl != null && !dbgMapUrl.trim().isEmpty()) {
            // 传 "-" 表示清空（调试用，恢复成「自动找主源同目录 webmap.txt」）
            if ("-".equals(dbgMapUrl.trim())) {
                sp.edit().remove("webmapUrl").remove("webmap").apply();
            } else {
                sp.edit().putString("webmapUrl", dbgMapUrl.trim()).apply();
            }
        }
        String dbgMap = getIntent() == null ? null : getIntent().getStringExtra("webmap");
        if (dbgMap != null && !dbgMap.trim().isEmpty()) {
            sp.edit().putString("webmap", dbgMap).apply();
        }
        WebSource.loadMap(sp.getString("webmap", ""));
        refreshWebMap();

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
                startVoiceEntry();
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
            // 顶栏三格（搜索框 / 齿轮 / 麦克风）之间用方向键自由走，别被列表连走逻辑拽回去
            btnSettings.setOnKeyListener(new View.OnKeyListener() {
                @Override
                public boolean onKey(View v, int keyCode, KeyEvent ev) {
                    if (ev.getAction() != KeyEvent.ACTION_DOWN) {
                        return false;
                    }
                    stopNav();
                    if (keyCode == KeyEvent.KEYCODE_DPAD_DOWN) {
                        if (btnVoice != null) {
                            btnVoice.requestFocus();
                        }
                        return true;
                    }
                    if (keyCode == KeyEvent.KEYCODE_DPAD_LEFT) {
                        if (searchBox != null) {
                            searchBox.requestFocus();
                        }
                        return true;
                    }
                    return false;
                }
            });
        }
        if (btnVoice != null) {
            btnVoice.setOnKeyListener(new View.OnKeyListener() {
                @Override
                public boolean onKey(View v, int keyCode, KeyEvent ev) {
                    if (ev.getAction() != KeyEvent.ACTION_DOWN) {
                        return false;
                    }
                    stopNav();
                    if (keyCode == KeyEvent.KEYCODE_DPAD_UP) {
                        if (btnSettings != null) {
                            btnSettings.requestFocus();
                        }
                        return true;
                    }
                    if (keyCode == KeyEvent.KEYCODE_DPAD_DOWN) {
                        // 从顶栏下到频道列表第一条
                        if (listView != null && listView.getAdapter() != null
                                && listView.getAdapter().getItemCount() > 0) {
                            listView.scrollToPosition(0);
                            listView.postDelayed(new Runnable() {
                                @Override
                                public void run() {
                                    androidx.recyclerview.widget.RecyclerView.ViewHolder vh =
                                            listView.findViewHolderForAdapterPosition(0);
                                    if (vh != null) {
                                        vh.itemView.requestFocus();
                                    }
                                }
                            }, 40);
                        }
                        return true;
                    }
                    if (keyCode == KeyEvent.KEYCODE_DPAD_LEFT) {
                        if (searchBox != null) {
                            searchBox.requestFocus();
                        }
                        return true;
                    }
                    return false;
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
        // 调试入口：--ei decoder 8 直接按指定解码档启动（7=IJK，8=网页），排查引擎问题用
        try {
            int dbgDecoder = getIntent() == null ? -1 : getIntent().getIntExtra("decoder", -1);
            if (dbgDecoder >= 0 && dbgDecoder < decoderLabels().size()) {
                decoderMode = dbgDecoder;
                applyDecoderMode();
                saveSettings();
                android.util.Log.i("PLAY", "调试指定解码档：" + decoderMode + " → engine=" + engine);
            }
            String dbgCh = getIntent() == null ? null : getIntent().getStringExtra("chname");
            if (dbgCh != null && !dbgCh.isEmpty()) {
                pendingName = dbgCh;   // 按台名直接播，省得在列表里点
            }
            debugGroup = getIntent() == null ? null : getIntent().getStringExtra("group");
            // 调试：--ei webfail 1 --es chname 台名  直接把「官网页失败次数」写进去，
            // 用来验证「官网页放不出来的台，下次直接从线路起」这条分支；webfail 0 是清零。
            // 再加 --el webfailage <毫秒> 可以把失败时间往前挪，验证 10 分钟冷静期过期
            int dbgWf = getIntent() == null ? -1 : getIntent().getIntExtra("webfail", -1);
            long dbgAge = getIntent() == null ? -1L : getIntent().getLongExtra("webfailage", -1L);
            if ((dbgWf >= 0 || dbgAge >= 0) && dbgCh != null && !dbgCh.isEmpty()) {
                android.content.SharedPreferences.Editor de =
                        getSharedPreferences(PREF, MODE_PRIVATE).edit();
                if (dbgWf >= 0) {
                    de.putInt("webfail_" + dbgCh, dbgWf);
                }
                if (dbgAge >= 0) {
                    de.putLong("webfailts_" + dbgCh, System.currentTimeMillis() - dbgAge);
                } else if (dbgWf == 0) {
                    de.remove("webfailts_" + dbgCh);
                }
                de.apply();
                android.util.Log.i("PLAY", "调试写官网页失败计数 " + dbgCh + " = " + dbgWf
                        + "，时间距今 " + (dbgAge / 60000L) + " 分钟");
            }
            // 调试/兜底：--es src <url> 直接把主源改掉
            String dbgSrc = getIntent() == null ? null : getIntent().getStringExtra("src");
            if (dbgSrc != null && !dbgSrc.trim().isEmpty()) {
                getSharedPreferences(PREF, MODE_PRIVATE).edit()
                        .putString("src", dbgSrc.trim()).putString("srcBak", "")
                        .putInt("cfgVer", 2).apply();
                android.util.Log.i("PLAY", "调试改主源 → " + dbgSrc.trim());
            }
        } catch (Throwable ignored) {
        }
        // 设置读完才知道开关状态，这里同步一次给语音麦桥
        pushBridgeState();
        menu = new MenuOverlay(this, this);

        if (srcMain == null || srcMain.trim().isEmpty()) {
            // 首次启动没有源：直接进设置页，避免电视上停在一片空白
            status.setText("请先填写直播源");
            startActivityForResult(new Intent(this, SettingsActivity.class), REQ_SETTINGS);
        } else {
            loadPlaylist(srcMain, srcBak, false);
        }
        // 拼音表跟谁识别无关：夏杰回来的文本也走同一套解析，这张表常备
        initPinyinTable();
        if (!offlineVoice) {
            // 总闸关了：整句模型、关键词模型一个都不加载，也不去碰麦克风路由
            android.util.Log.i("VOICEHOLD", "离线语音已关闭，本机引擎不加载");
            setAsrState("离线语音已关闭");
        } else if (sharjeckHandlesVoice()) {
            // 语音键整个交给夏杰：本地离线引擎（整句模型 + 关键词引擎）一个都不起，
            // 屏幕上也不再弹「正在准备语音引擎…」
            android.util.Log.i("VOICEHOLD", "语音键由夏杰接管，本机离线引擎不加载");
            setAsrState("已交给夏杰");
        } else if (asrKeyword) {
            android.util.Log.i("VOICEHOLD", "关键词模式：用 KWS 词表撞台名，不加载整句模型");
            initOfflineAsr();
        } else {
            SenseAsr.warmup(this);
            initOfflineAsr();
        }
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
        // 调试：--ez list true 直接把左侧频道列表拉出来（它平时 8 秒自动收起，不好截）
        try {
            if (getIntent() != null && getIntent().getBooleanExtra("list", false)) {
                ui.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        if (sidebar != null) {
                            showSidebar();
                        }
                    }
                }, 1200);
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

        // 分片偶发失败是 IPTV 的日常：让播放器自己多试几次，
        // 别一个分片没下来就整条流报错、闪一下黑屏
        androidx.media3.exoplayer.upstream.DefaultLoadErrorHandlingPolicy retryPolicy =
                new androidx.media3.exoplayer.upstream.DefaultLoadErrorHandlingPolicy(6) {
                    @Override
                    public long getRetryDelayMsFor(
                            androidx.media3.exoplayer.upstream.LoadErrorHandlingPolicy.LoadErrorInfo info) {
                        // 1s、2s、3s… 最多 5 秒，源站抽风时也能等到它缓过来
                        return Math.min(1000L * info.errorCount, 5000L);
                    }
                };
        DefaultMediaSourceFactory msf = new DefaultMediaSourceFactory(dsFactory);
        msf.setLoadErrorHandlingPolicy(retryPolicy);

        ExoPlayer p = new ExoPlayer.Builder(this)
                .setRenderersFactory(rf)
                .setMediaSourceFactory(msf)
                // 直播被网络拖慢后自动轻微追速，别一直落在后面等着重新缓冲
                .setLivePlaybackSpeedControl(
                        new androidx.media3.exoplayer.DefaultLivePlaybackSpeedControl.Builder()
                                .setFallbackMinPlaybackSpeed(0.97f)
                                .setFallbackMaxPlaybackSpeed(1.05f)
                                .setMinPossibleLiveOffsetSmoothingFactor(0.5f)
                                .build())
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
                hideHintSticky();   // 出画面了，"连接中"收掉
                ui.removeCallbacks(srcTimeoutTask);
                rememberCurrentLine();
                endSilentRetry();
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
        autoMic = sp.getBoolean("autoMic", true);
        voiceCmd = sp.getBoolean("voiceCmd", true);
        voiceBySharjeck = sp.getBoolean("voiceBySharjeck", true);
        voiceBridge = sp.getBoolean("voiceBridge", true);
        asrHighAcc = sp.getBoolean("asrHighAcc", true);
        asrKeyword = sp.getBoolean("asrKeyword", true);
        // 本机离线引擎总闸：默认开；盒子扛不住模型加载时可以在设置里关掉
        offlineVoice = sp.getBoolean("offlineVoice", true);
        // 夏杰模式下本地那套（整句模型 + 关键词引擎）全部让路：
        // 老版本留下的 asrKeyword=true 会把本地引擎拉起来，界面上挂「正在准备语音引擎…」
        if (voiceCmd && voiceBySharjeck) {
            asrKeyword = false;
            asrHighAcc = false;
            autoMic = false;   // 夏杰用遥控器蓝牙麦，本机麦路由不用开
        }
        webOfficial = sp.getBoolean("webOfficial", true);
        // 自有源（央视频直连）：默认开。关掉后完全按清单里的地址播
        ownSrc = sp.getBoolean("ownSrc", true);
        // 调试：--ei ownsrc 0 本次启动关掉自有源，--ei ownsrc 1 打开
        if (getIntent() != null && getIntent().hasExtra("ownsrc")) {
            ownSrc = getIntent().getIntExtra("ownsrc", 1) == 1;
            sp.edit().putBoolean("ownSrc", ownSrc).apply();
            android.util.Log.i("PLAY", "调试：自有源=" + ownSrc);
        }
        // 调试：--ei offlinevoice 0 直接关掉离线语音，--ei offlinevoice 1 打开
        if (getIntent() != null && getIntent().hasExtra("offlinevoice")) {
            offlineVoice = getIntent().getIntExtra("offlinevoice", 1) == 1;
            sp.edit().putBoolean("offlineVoice", offlineVoice).apply();
            android.util.Log.i("VOICEHOLD", "调试：离线语音=" + offlineVoice);
        }
        // 调试：--ei keyword 1 强制走关键词模型，0 走整句识别
        if (getIntent() != null && getIntent().hasExtra("keyword")) {
            asrKeyword = getIntent().getIntExtra("keyword", 1) == 1;
            if (asrKeyword) {
                asrHighAcc = true;
            }
            sp.edit().putBoolean("asrKeyword", asrKeyword).putBoolean("asrHighAcc", asrHighAcc).apply();
            android.util.Log.i("VOICEHOLD", "调试：关键词模式=" + asrKeyword);
        }
        // 后台预签：默认开。关掉就回到"换台时现签"
        preSign = sp.getBoolean("preSign", true);
        if (getIntent() != null && getIntent().hasExtra("presign")) {
            preSign = getIntent().getIntExtra("presign", 1) == 1;
            sp.edit().putBoolean("preSign", preSign).apply();
            android.util.Log.i("PLAY", "调试：预签=" + preSign);
        }
        SenseAsr.highAccuracy = asrHighAcc;
        MicRoute.setEnabled(autoMic);
                mergeAllLines = sp.getBoolean("mergeAllLines", true);
        smartPick = sp.getBoolean("smartPick", false);
        borrowGroup = sp.getBoolean("borrowGroup", false);
        borrowSrc = sp.getBoolean("borrowSrc", false);
        windowMode = sp.getBoolean("windowMode", false);
        showClock = sp.getBoolean("showClock", false);
        listEpg = sp.getBoolean("listEpg", false);
        osdEpg = sp.getBoolean("osdEpg", true);
        reverseStep = sp.getBoolean("reverseStep", false);
        crossGroup = sp.getBoolean("crossGroup", false);
        // 调试：--ei cross 1 / 0 开关「跨选分类」
        if (getIntent() != null && getIntent().hasExtra("cross")) {
            crossGroup = getIntent().getIntExtra("cross", 0) == 1;
            sp.edit().putBoolean("crossGroup", crossGroup).apply();
            android.util.Log.i("PLAY", "调试：跨选分类=" + crossGroup);
        }
        rememberLine = sp.getBoolean("rememberLine", false);
        webSlotMem = sp.getBoolean("webSlotMem", true);
        // 调试：--ei remember 1 打开「记忆多源」（含官网页记忆），--ei remember 0 关掉
        if (getIntent() != null && getIntent().hasExtra("remember")) {
            rememberLine = getIntent().getIntExtra("remember", 0) == 1;
            sp.edit().putBoolean("rememberLine", rememberLine).apply();
            android.util.Log.i("PLAY", "调试：记忆多源=" + rememberLine);
        }
        // 音量统一交给系统媒体流；播放器本身固定满档，避免两层衰减让声音偏小
        volume = 1f;
        debugInput = false;      // 输入诊断入口已从菜单移除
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
        // 调试：--ei opensettings 1 直接跳到设置页（设置页没导出，shell 起不来）
        try {
            if (getIntent() != null && getIntent().getIntExtra("opensettings", 0) == 1
                    && !openedSettingsDebug) {
                openedSettingsDebug = true;
                ui.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        startActivity(new android.content.Intent(MainActivity.this,
                                SettingsActivity.class));
                    }
                }, 500);
            }
        } catch (Throwable ignored) {
        }
    }

    private boolean openedSettingsDebug = false;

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
                .putBoolean("smartPick", smartPick)
                .putBoolean("borrowGroup", borrowGroup)
                .putBoolean("borrowSrc", borrowSrc)
                .putBoolean("timeshift", timeshift)
                .putBoolean("showInfoV2", showInfo)
                .putBoolean("rememberLast", rememberLast)
                .putBoolean("autoMic", autoMic)
                .putBoolean("voiceCmd", voiceCmd)
                .putBoolean("voiceBySharjeck", voiceBySharjeck)
                .putBoolean("voiceBridge", voiceBridge)
                .putBoolean("asrHighAcc", asrHighAcc)
                .putBoolean("asrKeyword", asrKeyword)
                .putBoolean("webOfficial", webOfficial)
                .putBoolean("ownSrc", ownSrc)
                .putBoolean("preSign", preSign)
                .putBoolean("offlineVoice", offlineVoice)
                .putFloat("volume", volume)
                .putString("hiddenGroups", sb.toString())
                .apply();
    }

    /** 拼音表 2 万条，后台读，别卡启动；跟用哪套识别无关 */
    private void initPinyinTable() {
        new Thread(new Runnable() {
            @Override
            public void run() {
                VoiceCommand.initPinyin(getApplicationContext());
            }
        }).start();
    }

    private void initOfflineAsr() {
        asr = new OfflineAsr(this);
        initPinyinTable();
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
                        showVoiceHint("语音不可用：" + msg);   // 屏幕上也要看见，不能只留在设置页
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
                        voiceEntryActive = false;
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
                        voiceEntryActive = false;
                        duckForVoice(false);
                        ui.removeCallbacks(unduckTask);
                        voiceHint.setVisibility(View.GONE);
                        showVoiceHint("没听到能识别的台名：请靠近麦克风，直接说「中央三台」这样的台名");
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
                            sb.append("  麦克风没声音：查麦克风设置");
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

    /** 手机扫码改源保存后，从后台线程喊一声：回到主线程重读配置、重载频道 */
    static volatile MainActivity INSTANCE;

    static void applyRemoteConfig() {
        final MainActivity a = INSTANCE;
        if (a == null) {
            return;
        }
        a.runOnUiThread(new Runnable() {
            @Override
            public void run() {
                try {
                    SharedPreferences sp = a.getSharedPreferences(PREF, MODE_PRIVATE);
                    WebSource.loadMap(sp.getString("webmap", ""));
                    a.reloadFromPref();
                    a.refreshWebMap();
                    a.showHint("已用手机改好源，正在重新加载…");
                } catch (Throwable e) {
                    android.util.Log.i("PLAY", "手机改源后重载失败：" + e);
                }
            }
        });
    }

    /**
     * 后台拉一次官网页地址表（webmapUrl 里填的地址；没填就试主源同目录的 webmap.txt）。
     * 拿到就给 WebSource 用并存进 prefs，下次开机不用再拉。
     */
    void refreshWebMap() {
        SharedPreferences sp = getSharedPreferences(PREF, MODE_PRIVATE);
        String url = sp.getString("webmapUrl", "");
        if (url == null) url = "";
        url = url.trim();
        if (url.isEmpty()) {
            String src = sp.getString("src", DEFAULT_SRC);
            try {
                java.net.URL u = new java.net.URL(src);
                url = u.getProtocol() + "://" + u.getHost() + (u.getPort() > 0 ? ":" + u.getPort() : "")
                        + "/webmap.txt";
            } catch (Throwable e) {
                return;
            }
        }
        // 支持用 | 写多个地址，按顺序试，第一个成功就用（内网/外网/镜像都能兜住）
        final String[] cands = url.replace('｜', '|').split("\\|");
        final String u2 = url;
        new Thread(new Runnable() {
            @Override
            public void run() {
                int idx = 0;
                for (String raw : cands) {
                    String one = raw.trim();
                    if (one.isEmpty()) continue;
                    idx++;
                    if (!one.startsWith("/") && !one.startsWith("file://")) one = normalizeWebMapUrl(one);
                    String text = null;
                    java.net.HttpURLConnection conn = null;
                    try {
                        // 也支持盒子本地文件：填 /sdcard/xxx/webmap.txt 或 file:///sdcard/…
                        String p = one.startsWith("file://") ? one.substring(7) : one;
                        if (p.startsWith("/")) {
                            java.io.ByteArrayOutputStream bo = new java.io.ByteArrayOutputStream();
                            java.io.InputStream in = new java.io.FileInputStream(p);
                            byte[] fbuf = new byte[4096];
                            int fn;
                            while ((fn = in.read(fbuf)) > 0 && bo.size() < 256 * 1024) {
                                bo.write(fbuf, 0, fn);
                            }
                            in.close();
                            text = new String(bo.toByteArray(), "UTF-8");
                            android.util.Log.i("PLAY", "官网页表：读本地文件 " + p);
                        } else {
                            conn = (java.net.HttpURLConnection) new java.net.URL(one).openConnection();
                            conn.setConnectTimeout(4000);
                            conn.setReadTimeout(6000);
                            conn.setRequestProperty("User-Agent", "IptvPlayer/1.0");
                            if (conn.getResponseCode() != 200) {
                                android.util.Log.i("PLAY", "官网页表：第 " + idx + " 个地址失败 HTTP "
                                        + conn.getResponseCode() + " " + one);
                                conn.disconnect();
                                continue;
                            }
                            java.io.ByteArrayOutputStream bo = new java.io.ByteArrayOutputStream();
                            java.io.InputStream in = conn.getInputStream();
                            byte[] buf = new byte[4096];
                            int n;
                            while ((n = in.read(buf)) > 0 && bo.size() < 256 * 1024) {
                                bo.write(buf, 0, n);
                            }
                            in.close();
                            text = new String(bo.toByteArray(), "UTF-8");
                        }
                    } catch (Throwable e) {
                        android.util.Log.i("PLAY", "官网页表：第 " + idx + " 个地址失败 " + e + " " + one);
                        if (conn != null) conn.disconnect();
                        continue;
                    } finally {
                        if (conn != null) conn.disconnect();
                    }
                    if (text == null || text.trim().isEmpty()) {
                        android.util.Log.i("PLAY", "官网页表：第 " + idx + " 个地址是空的 " + one);
                        continue;
                    }
                    SharedPreferences s2 = getSharedPreferences(PREF, MODE_PRIVATE);
                    if (!text.equals(s2.getString("webmap", ""))) {
                        s2.edit().putString("webmap", text).apply();
                        android.util.Log.i("PLAY", "官网页表：已更新（" + text.length() + " 字符）来源 " + one);
                    } else {
                        android.util.Log.i("PLAY", "官网页表：内容没变（" + text.length() + " 字符）来源 " + one);
                    }
                    WebSource.loadMap(text);
                    return;
                }
                android.util.Log.i("PLAY", "官网页表：全部地址都没取到（" + u2 + "），沿用上次那份");
            }
        }, "webmap").start();
    }

    /** 设置页改完映射表地址后，从那边喊一声：立刻拉一次并打印结果 */
    static void syncWebMapFromSettings() {
        final MainActivity a = INSTANCE;
        if (a == null) {
            return;
        }
        a.runOnUiThread(new Runnable() {
            @Override
            public void run() {
                try {
                    a.reloadWebMapFromPref();
                    a.refreshWebMap();
                } catch (Throwable e) {
                    android.util.Log.i("PLAY", "设置页同步映射表失败：" + e);
                }
            }
        });
    }

    /**
     * 把随手填的地址补成能用的完整地址：
     *  192.168.0.10             → http://192.168.0.10/webmap.txt
     *  192.168.0.10/            → http://192.168.0.10/webmap.txt
     *  192.168.0.10/tv          → http://192.168.0.10/tv/webmap.txt
     *  192.168.0.10/tv/gw.txt   → http://192.168.0.10/tv/gw.txt
     *  /sdcard/xxx.txt 或 file:///… → 原样（读本地文件）
     */
    static String normalizeWebMapUrl(String raw) {
        String u = raw == null ? "" : raw.trim();
        if (u.isEmpty()) return u;
        if (u.startsWith("/") || u.startsWith("file://")) return u;   // 本地文件
        if (!u.contains("://")) u = "http://" + u;
        // 只有主机、或者给的是目录时，补上默认文件名
        int schemeEnd = u.indexOf("://") + 3;
        String tail = u.substring(schemeEnd);
        int slash = tail.indexOf('/');
        if (slash < 0) {
            u = u + "/webmap.txt";
        } else {
            String last = tail.substring(tail.lastIndexOf('/') + 1);
            if (last.isEmpty()) {
                u = u + "webmap.txt";
            } else if (!last.contains(".")) {
                u = u + "/webmap.txt";
            }
        }
        return u;
    }

    /**
     * 多个地址（用 | 隔开）逐个补全，顺序不变。
     *   /sdcard/x.txt|192.168.0.1:8082|https://x/y.txt
     *   → /sdcard/x.txt|http://192.168.0.1:8082/webmap.txt|https://x/y.txt
     */
    static String normalizeMulti(String raw) {
        String s = raw == null ? "" : raw.trim();
        if (s.isEmpty()) return "";
        if (!s.contains("|") && !s.contains("｜")) return normalizeWebMapUrl(s);
        StringBuilder sb = new StringBuilder();
        for (String one : s.replace('｜', '|').split("\\|")) {
            String t = one.trim();
            if (t.isEmpty()) continue;
            if (sb.length() > 0) sb.append('|');
            sb.append(normalizeWebMapUrl(t));
        }
        return sb.toString();
    }

    /** 重读本地已存的映射表（设置页改过内容后不留旧表） */
    void reloadWebMapFromPref() {
        WebSource.loadMap(getSharedPreferences(PREF, MODE_PRIVATE).getString("webmap", ""));
    }

    /** 从设置页回来后重新读取源并加载 */    private void reloadFromPref() {        SharedPreferences sp = getSharedPreferences(PREF, MODE_PRIVATE);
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

    /** 版本名（26.6 这种），读的是安装包自身的 versionName */
    String appVersion() {
        try {
            android.content.pm.PackageInfo pi = getPackageManager()
                    .getPackageInfo(getPackageName(), 0);
            return pi.versionName == null ? "" : pi.versionName;
        } catch (Throwable e) {
            return "";
        }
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
                // 系统语音助手按键走这里，同样先借夏杰转文字
                startVoiceEntry();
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

                // 多订阅源合并：设置里填了「订阅列表」时，逐条拉取后拼成一张总表。
                // 拼完不改频道名，同名台在 all 里自然形成多条线路，
                // 列表只显示一行（filterChannels 去重），播放时左右键切线路。
                final java.util.List<String> multiUrls = forceBackup
                        ? java.util.Collections.<String>emptyList()
                        : splitUrls(getSharedPreferences(PREF, MODE_PRIVATE).getString("sources", ""));
                if (multiUrls.size() > 1) {
                    ui.post(new Runnable() {
                        @Override
                        public void run() {
                            status.setText("正在合并 " + multiUrls.size() + " 个订阅源…");
                        }
                    });
                    List<Channel> merged = new ArrayList<>();
                    int okCount = 0;
                    for (String u : multiUrls) {
                        if (u == null || u.trim().isEmpty()) {
                            continue;
                        }
                        try {
                            List<Channel> part = parseAndNormalize(u.trim());
                            if (part != null && !part.isEmpty()) {
                                merged.addAll(part);
                                okCount++;
                            }
                        } catch (Throwable ignored) {
                            // 单个源挂了不影响其它源，最后按成功数量判断
                        }
                    }
                    if (okCount > 0) {
                        list = merged;
                    } else {
                        why = "订阅列表里的地址都取不到内容";
                    }
                }

                if (list == null && !forceBackup && main != null && !main.isEmpty()) {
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
                        // 调试：--es group 卫视 先切到这一分组再播，验证「跨选分类」
                        if (debugGroup != null && !debugGroup.isEmpty()) {
                            currentGroup = FAV.equals(debugGroup) ? null : debugGroup;
                            refreshList();
                            android.util.Log.i("PLAY", "调试分组 → " + currentGroup
                                    + "（" + adapter.getData().size() + " 台）");
                        }
                        if (target == null && current != null) {
                            target = findByGroupName(fl, current.group, current.name);
                        }
                        if (target == null && rememberLast) {
                            String last = getSharedPreferences(PREF, MODE_PRIVATE)
                                    .getString("lastChannel", "");
                            if (!last.isEmpty()) {
                                // 只按台名找回，且同名多份时取线路最多的那份：
                                // 和「全部」视图里显示的那一行保持一致，
                                // 不会一启动就粘在只有一条死中继的那份上
                                target = findByName(fl, last);
                            }
                        }
                        if (target == null) {
                            target = fl.get(0);
                        }
                        // 开机后侧栏默认停在「收藏」（通常还是空的），看着就像没频道。
                        // 这里改成跟着马上要播的台走它所在的分组，比如上次看湖南卫视就停在「卫视」
                        if (target != null && target.group != null && !FAV.equals(target.group)
                                && (debugGroup == null || debugGroup.isEmpty())) {
                            currentGroup = target.group;
                            refreshList();
                            android.util.Log.i("PLAY", "开机分组跟随播放台：" + target.name
                                    + " → " + currentGroup);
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
     * 把「订阅列表」的多行文本拆成地址数组。
     * 空行、# 开头的注释行、不是 http(s) 的行一律跳过，重复地址只留一条。
     */
    private java.util.List<String> splitUrls(String raw) {
        java.util.List<String> out = new java.util.ArrayList<>();
        if (raw == null || raw.trim().isEmpty()) {
            return out;
        }
        for (String line : raw.split("\\r?\\n")) {
            String s = line == null ? "" : line.trim();
            if (s.isEmpty() || s.startsWith("#")) {
                continue;
            }
            String low = s.toLowerCase();
            boolean netUrl = low.startsWith("http://") || low.startsWith("https://");
            boolean local = low.startsWith("file://") || low.startsWith("/");
            if (!netUrl && !local) {
                continue;
            }
            if (!out.contains(s)) {
                out.add(s);
            }
        }
        return out;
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

    /** 按「分组 + 台名」认人，分组为空时退化成按名字找 */
    private Channel findByGroupName(List<Channel> list, String group, String name) {
        if (name == null) {
            return null;
        }
        for (Channel c : list) {
            if (!c.name.equals(name)) {
                continue;
            }
            if (group == null || group.isEmpty()) {
                return null;
            }
            if (group.equals(c.group)) {
                return c;
            }
        }
        return null;
    }

    private Channel findByName(List<Channel> list, String name) {
        Channel exact = findByNameExact(list, name);
        if (exact != null) {
            return exact;
        }
        // 语音给的名字往往不全：「CCTV1」对「CCTV1综合」、「中央五台」对「CCTV5体育」，
        // 精确相等匹配不上，这里再走一遍归一化的模糊匹配
        return findByNameFuzzy(list, name);
    }

    /** 语音/口语频道名归一化：统一小写、去符号、中央台→CCTV、一套→1、去画质后缀 */
    private static String voiceKey(String s) {
        if (s == null) {
            return "";
        }
        String t = s.toLowerCase().trim();
        t = t.replaceAll("[\\s\\-_·—()（）\\[\\]【】]", "");
        // 语音识别常见的同音误听，先纠正再匹配
        t = t.replace("舞台", "五台").replace("五太", "五台").replace("无台", "五台")
                .replace("体育台", "体育").replace("教育台", "教育");
        t = t.replace("中央电视台", "").replace("中央", "").replace("央视", "");
        // 中文数字的「套/台」→ 阿拉伯数字，从大到小替换，
        // 免得「十一套」被「一套」先吃掉
        String[] d = {"零", "一", "二", "三", "四", "五", "六", "七", "八", "九"};
        for (int i = 17; i >= 1; i--) {
            String zh = i <= 10 ? (i == 10 ? "十" : d[i]) : ("十" + d[i - 10]);
            t = t.replace(zh + "套", String.valueOf(i)).replace(zh + "台", String.valueOf(i));
        }
        if (t.equals("台") || t.equals("套")) {
            t = "1";
        }
        if (t.matches("^\\d+$")) {
            t = "cctv" + t;
        }
        t = t.replace("高清", "").replace("标清", "").replace("超清", "")
                .replace("蓝光", "").replace("4k", "").replace("hd", "");
        return t;
    }

    private Channel findByNameFuzzy(List<Channel> list, String name) {
        String q = voiceKey(name);
        if (q.isEmpty()) {
            return null;
        }
        Channel hit = null;
        int bestScore = 0;
        for (Channel c : list) {
            String n = voiceKey(c.name);
            if (n.isEmpty()) {
                continue;
            }
            int score = 0;
            if (n.equals(q)) {
                score = 100;
            } else if (n.startsWith(q)) {
                score = 80 - Math.min(20, n.length() - q.length());
            } else if (n.contains(q)) {
                score = 60 - Math.min(20, n.length() - q.length());
            } else if (q.contains(n) && n.length() >= 2) {
                score = 40 - Math.min(20, q.length() - n.length());
            }
            if (score > bestScore) {
                bestScore = score;
                hit = c;
            }
        }
        return hit;
    }

    private Channel findByNameExact(List<Channel> list, String name) {
        if (name == null) {
            return null;
        }
        // 同名台在不同分组里各有一条时，选同组里地址最多的那份：
        // 一般就是源里给得最全、真正能播的那份
        Channel best = null;
        int bestN = -1;
        for (Channel c : list) {
            if (!c.name.equals(name)) {
                continue;
            }
            int n = 0;
            for (Channel o : list) {
                if (o.name.equals(name)
                        && (o.group == null ? c.group == null : o.group.equals(c.group))) {
                    n++;
                }
            }
            if (n > bestN) {
                best = c;
                bestN = n;
            }
        }
        return best;
    }

    private String httpGet(String urlStr) throws Exception {
        String u = urlStr == null ? "" : urlStr.trim();
        // 盒子/模拟器本地文件：/sdcard/xxx.txt、file:///sdcard/…，或者直接写文件名（去 App 自己的目录里找）
        if (u.startsWith("file://")) {
            u = u.substring(7);
        }
        if (u.startsWith("/")) {
            return readLocalText(new java.io.File(u));
        }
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

    /**
     * 读本机的频道 txt。文件不存在时再到 App 自己的目录（Android/data/包名/files）里按名字找一遍，
     * 这样把 txt 拷到 App 文件夹里、源地址只写文件名也能用。
     * 编码先按 UTF-8 解，解出一堆乱码（问号/替换符）再按 GBK 解一次，老盒子上的 txt 多半是 GBK。
     */
    private String readLocalText(java.io.File f) throws Exception {
        if (f == null || !f.exists() || f.isDirectory()) {
            java.io.File dir = getExternalFilesDir(null);
            if (f != null && dir != null) {
                java.io.File alt = new java.io.File(dir, f.getName());
                if (alt.exists()) {
                    f = alt;
                }
            }
        }
        if (f == null || !f.exists() || f.isDirectory()) {
            throw new java.io.FileNotFoundException("本地文件不存在：" + (f == null ? "" : f.getAbsolutePath()));
        }
        byte[] buf = new byte[(int) f.length()];
        try (java.io.FileInputStream in = new java.io.FileInputStream(f)) {
            int off = 0;
            while (off < buf.length) {
                int n = in.read(buf, off, buf.length - off);
                if (n < 0) {
                    break;
                }
                off += n;
            }
        }
        String s = new String(buf, "UTF-8");
        int bad = 0;
        for (int i = 0; i < s.length(); i++) {
            if (s.charAt(i) == '\uFFFD') {
                bad++;
            }
        }
        if (bad > 0) {
            try {
                String gbk = new String(buf, "GBK");
                if (gbk.indexOf('\uFFFD') < 0) {
                    s = gbk;
                }
            } catch (Throwable ignored) {
            }
        }
        android.util.Log.i("PLAY", "读本地频道文件 " + f.getAbsolutePath() + "（" + buf.length + " 字节）");
        return s;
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
        // 每次用户切台记一笔内存账：盒子只有 2G，网页档一实例就吃 150–200MB，
        // 长跑会不会往上爬、切到第几台开始吃紧，全靠这串数看。自动重连不记，免得刷屏
        if (!silent) {
            logMem("切台#" + (++webSwitchCount) + " " + (ch.name != null ? ch.name : "?"));
        }
        firstFrameShown = false;    // 新线路重新等首帧
        lastWebStallAt = 0;         // 新的一次播放，卡住判定的冷却重新算
        ui.removeCallbacks(webPollTask);
        if (srcTag != null) {
            ui.removeCallbacks(hideSrcTagTask);
            srcTag.animate().cancel();
            srcTag.setVisibility(View.GONE);   // 换线路/换台期间先收掉，避免显示上一条的残留
        }
        tsPaused = false;           // 换台/换线路都是重新播，别把时移暂停状态带过去
        if (!silent) {
            // 用户主动切台才算全新开始；自动重连不能清重试计数，
            // 否则「失败 → 重连 → 计数归零 → 再失败 → 再重连」会死循环
            retryCount = 0;
            autoLevel = 0;
            webToSmart = false;        // 换了台，网页档再从头试一次
            // 连官网直播页的失败记录也清掉：用户切走再切回来，要重新走「网页 → 智能」整套
            webPageFailed = false;
            webPageFailedFor = null;
            cooldownRetry = 0;      // 用户主动换台，冷却重试次数重新算
            useOfficial = true;     // 换台从头开始：有官网直播页就先播它
        }
        // 同名频道算同一个台的不同源，切源时不要把地址列表洗掉
        boolean sameChannel = current != null && current.name.equals(ch.name);
        // 这一趟是不是"先走线路、自有源后台再切"
        boolean rf = routeFirst;
        routeFirst = false;
        // 换到新台：源列表第 0 条（官网直播页）重新排在最前面。
        // 放在这里而不是上面的 !silent 块里，是因为开机自动播上一台、语音换台
        // 这些路径都是 silent=true，漏掉就会出现「明明有官网页却直接上 m3u」
        if (!sameChannel) {
            // 扫台判定：20 秒内又换台 → 这一台先当临时落脚，走路由线路，不占签名配额
            long nowSw = android.os.SystemClock.uptimeMillis();
            boolean sweeping = lastSwitchAt > 0 && (nowSw - lastSwitchAt) < SWEEP_WIN_MS;
            if (sweeping) {
                android.util.Log.i("PLAY", "扫台中（上次换台 " + ((nowSw - lastSwitchAt) / 1000L)
                        + " 秒前），这台先走路由线路：" + ch.name);
            }
            lastSwitchAt = nowSw;
            yspUpTries = 0;
            sweepSkipYsp = sweeping && ownSrc && ch.name != null && YspSource.has(ch.name);
            ui.removeCallbacks(sweepSettle);   // 这台还没停稳，上一次挂的"自动切回"作废
            if (ownSrc && !ch.ysp && ch.name != null && YspSource.has(ch.name)) {
                // 停稳 SWEEP_WIN_MS 没再换台，再切自有源（见 sweepSettle）
                ui.postDelayed(sweepSettle, SWEEP_WIN_MS);
            }
            webAltUsed = false;   // 换了台，官网页又可以从首选那套试起
            webPageSlot = 0;
            yspOffForNow = false; // 换了台，自有源重新允许试一次（失败冷静期由时间戳管）
            // 记住这个台上次能播的是哪一套官网页（0 央视频 / 1 央视网）：
            // 下次换回同台直接开那一套，不用再对着放不出来的那套干等十几秒
            if (webSlotMem && ch.name != null) {
                int want = getSharedPreferences(PREF, MODE_PRIVATE)
                        .getInt("webslot_" + ch.name, 0);
                int pages = pageCount(ch.name);
                if (want > 0 && want < pages) {
                    webPageSlot = want;
                    webAltUsed = true;
                    android.util.Log.i("PLAY", "官网页这套上次能播（" + (want + 1) + "/"
                            + pages + "），这次直接用");
                }
            }
            // 这台官网页刚失败过（有的台官网在盒子上就是放不出来，比如甘肃、宁夏那批，
            // 有的只是这一次超时）：失败后 10 分钟内先不抢着上，直接从源里的线路开始；
            // 过了冷静期就自动再试一次，不用等重启、也不用人工清。官网页仍然留在列表第 0 条，
            // 手动按左键随时能立刻再试。
            boolean cooling = webFailCooling(ch.name);
            useOfficial = !cooling;
            if (cooling) {
                android.util.Log.i("PLAY", "官网页这台 " + webFailMinutes(ch.name) + " 分钟前失败过，"
                        + "冷静期内直接走线路 " + (srcIndex + 1));
            }
        }
        if (directUrlOnly) {
            // 直连签出的本地清单就是唯一线路：别按台名把源里的旧地址（8767 那套）合并回来，
            // 否则同名地址会顶掉它，又触发一次直连，形成无限重播
            srcList.clear();
            srcList.add(ch);
            srcIndex = 0;
            triedIdx.clear();
            timeoutTries = 0;
            directUrlOnly = false;
        } else if (sameChannel && srcList.indexOf(ch) >= 0) {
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
            // 记着的线路是 relay（路由器中继自己去官方拉，上游一限流就只剩一段文字），
            // 而这个台已经有直连 CDN 线路时，直接走直连：relay 留作兜底。
            // 只在「自动挑线」打开时这么做，否则严格按源里写的走
            if (smartPick && ch.url != null && ch.url.contains("/relay/")) {
                for (int i = 0; i < srcList.size(); i++) {
                    String u = srcList.get(i).url == null ? "" : srcList.get(i).url;
                    if (!u.contains("/relay/") && !u.contains("/proxy/")
                            && !isGuessedOnly(u) && u.startsWith("http")) {
                        srcIndex = i;
                        ch = srcList.get(i);
                        break;
                    }
                }
            }
            // 有 proxy 线路就先走 proxy：relay 遇到上游限流只会甩一段文字回来。
            // 这一步必须真的换掉 ch，否则排序只是显示顺序变了，播放的还是原来那条。
            // 但如果这个台记着上次能播的线路，就别再从第 1 条重新试一遍
            if (smartPick && !remembered && srcList.size() > 1 && srcList.get(0).url != null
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
                .putString("lastChannel", ch.name)
                .putString("lastGroup", ch.group == null ? "" : ch.group).apply();

        // 源列表按「官网页 + m3u 线路」统一编号看待：
        //   第 0 条 = 官网直播页（这个台有的话），第 1..N 条 = 源里的 m3u 地址。
        // useOfficial 就是"现在轮到第 0 条"。官网失败/超时/手动切都会把它关掉，
        // 关掉之后就走下面按档位的 m3u 解码。
        // 自有源（央视频直连）：这台认得就在进程内签名，换出明文 m3u8 再播；
        // 签不出/播不了由 playYsp 退回来，走下面原来的官网页 / m3u 线路
        String yspSpec = null;
        if (ownSrc && !ch.ysp && !yspOffForNow && !rf && !sweepSkipYsp && ch.name != null
                && YspSource.has(ch.name) && !yspCooling(ch.name)) {
            yspSpec = YspSource.spec(ch.name);
        }
        String page = (useOfficial && webOfficial && !webPageFailed
                && webViewUsable && ch.name != null) ? pickPage(ch.name) : null;
        if (page == null) {
            useOfficial = false;   // 这个台没有官网页，源列表里就只剩 m3u
        }
        android.util.Log.i("PLAY", "源列表：官网=" + (useOfficial ? "当前 " + (webPageSlot + 1)
                + "/" + pageCount(ch.name) : "否")
                + (page != null ? " 页面=" + page : "")
                + " m3u=" + srcIndex + "/" + srcList.size()
                + " silent=" + silent);
        // 网页档只认「有官网直播页」的台。卫视、地方台这种只有 m3u 的，
        // 扔进 WebView 就是停在 Chromium 那个灰色大播放按钮上，白等八秒。
        // 所以直接按智能那条链走（Exo → 系统 → IJK），这才是 m3u 该走的路
        if (page == null && engine == 3 && !webToSmart) {
            webToSmart = true;
            autoLevel = 0;
        }
        // 网页档播不了：临时改走智能解码那条链（Exo → 系统 → IJK），
        // 走的是和「智能」完全一样的逐级降级，只是不改用户选的档位
        int eff = engine;
        if (engine == 3 && webToSmart) {
            eff = autoLevel >= 2 ? 2 : (autoLevel == 1 ? 1 : 0);
        }
        if (yspSpec != null) {
            // 有预签好的地址就直接用：省掉现场签名，换台离家即播的手感更近
            String pre = preSign ? cachedYspUrl(ch.name) : null;
            if (pre != null) {
                android.util.Log.i("PLAY", "预签命中 " + ch.name);
                playYspCached(ch, yspSpec, pre, silent);
                return;
            }
            // 先把路由线路放起来（通常 1 秒出画），自有源在后台签；
            // 签通 + 首片自检过，yspRetryWin 再一次性切过去
            routeFirst = true;
            // 后台签名全程静默：前台只放原线路画面，签通后 yspRetryWin 自己切过去
            yspRetryName = ch.name;
            ui.removeCallbacks(yspRetryWin);
            ui.postDelayed(yspRetryWin, 6000L);
            android.util.Log.i("PLAY", "先播原线路，自有源后台签名：" + ch.name);
            play(ch, silent);
            return;
        } else if (ch.ysp) {
            // 已经签好名的本地清单：按所选档位放，默认 Exo 硬解
            android.util.Log.i("PLAY", "自有源播本地清单 eff=" + eff + " " + ch.url);
            if (eff == 2) {
                playIjk(ch);
            } else if (eff == 1) {
                playSystem(ch);
            } else {
                playerView.setVisibility(View.VISIBLE);
                if (sysView != null) {
                    sysView.setVisibility(View.GONE);
                }
                if (ijkView != null) {
                    ijkView.setVisibility(View.GONE);
                }
                if (webView != null) {
                    webView.setVisibility(View.GONE);
                }
                playExo(ch);
            }
        } else if (page != null || (webViewUsable && (autoLevel == 3 || eff == 3))) {
            playWeb(ch, page);
        } else if (autoLevel == 2 || eff == 2) {
            playIjk(ch);
        } else if (autoLevel == 1 || eff == 1) {
            playSystem(ch);
        } else {
            playerView.setVisibility(View.VISIBLE);
            if (sysView != null) {
                sysView.setVisibility(View.GONE);
            }
            if (ijkView != null) {
                ijkView.setVisibility(View.GONE);
            }
            if (webView != null) {
                webView.setVisibility(View.GONE);
            }
            playExo(ch);
        }

        ui.removeCallbacks(srcTimeoutTask);
        if (timeoutSec > 0) {
            // 官网直播页比 m3u 慢得多：页面要加载、播放器要初始化、还要拿 token。
            // 「我的電視·一」在真机上也是等十几秒才出画面，之前卡 8 秒会把能播的台误杀，
            // 现在给到 WEB_WAIT_SEC；页面里压根没有 video 的情况由脚本 8 秒快速判死，不会傻等
            long wait;
            if (yspSpec != null || ch.ysp) {
                // 签名 + 取清单 + 首片 2~3MB；签名窗口最多还要排 15 秒，给到 45 秒
                wait = 45;
            } else if (page != null) {
                // 第一次给足 45 秒；但这台刚失败过（还在 10 分钟冷静期里），就只给 12 秒，别每次都干等。
                // 例外：用户自己按左右键切回来的，说明他就想看网页档，给满时间
                wait = (webFailCooling(ch.name) && !webManualPick) ? 12 : WEB_WAIT_SEC;
                android.util.Log.i("PLAY", "官网页本次等待 " + wait + "s（"
                        + (webFailCooling(ch.name) ? "刚失败过，冷却中" : "正常")
                        + (webManualPick ? "，手动切回" : "") + "）");
                webManualPick = false;
            } else {
                wait = timeoutSec;
            }
            ui.postDelayed(srcTimeoutTask, wait * 1000L);
        }
        if (!silent) {
            showOsd(ch);
            // 等待首帧期间挂一条提示，网页档和直播源分开说，
            // 各引擎出画面时会自己收掉（hideHintSticky）
            if (!firstFrameShown) {
                boolean willWeb = yspSpec == null && !ch.ysp
                        && (page != null || (webViewUsable && (autoLevel == 3 || eff == 3)));
                showHintSticky((yspSpec != null || ch.ysp) ? "央视频直连中…"
                        : (willWeb ? "网页连接中…（官网较慢，最多等 45 秒）" : "直播源连接中…"));
            }
        }
    }

    /* ---------------- 自有源：央视频直连（ysp） ---------------- */

    /**
     * 扫台停下后自动升级：用户在这台停满 20 秒没再换，说明不是翻台而是真要看这个台，
     * 这时才动签名配额，把线路从路由换成 App 自有源。签名窗口没到就接着等，不干耗。
     */
    private final Runnable sweepSettle = new Runnable() {
        @Override
        public void run() {
            Channel ch = current;
            if (ch == null || ch.ysp || useOfficial) {
                return;   // 已经上了自有源，或者正在放官网页，都不抢
            }
            if (!ownSrc || yspOffForNow) {
                return;
            }
            if (ch.name == null || !YspSource.has(ch.name) || yspCooling(ch.name)) {
                return;
            }
            long left = YspProxy.waitNeeded();
            if (left > 2000L) {
                android.util.Log.i("PLAY", "扫台停稳，签名窗口还要等 " + (left / 1000L) + " 秒");
                ui.postDelayed(this, left + 500L);
                return;
            }
            android.util.Log.i("PLAY", "扫台停稳 " + (SWEEP_WIN_MS / 1000L) + " 秒，切回自有源 " + ch.name);
            playYsp(ch, YspSource.spec(ch.name), true);
        }
    };

    /**
     * 换台正好撞上签名窗口（排队太久的兜底）：先播原地址，窗口一过自己再切回自有源。
     * 不这么做的话，非扫台的换台一旦被排队挡掉，就只能等下一次换台才有机会再签。
     */
    private String yspRetryName = null;
    /** 升级到自有源连续失败了几次：最多两次，免得后台无限重试把签名配额又打光 */
    private int yspUpTries = 0;
    private final Runnable yspRetryWin = new Runnable() {
        @Override
        public void run() {
            Channel ch = current;
            if (ch == null || ch.ysp || !ownSrc || ch.name == null) {
                return;
            }
            if (yspRetryName == null || !yspRetryName.equals(ch.name)) {
                return;   // 用户已经换到别的台了，这次重试作废
            }
            if (!YspSource.has(ch.name) || yspCooling(ch.name)) {
                return;
            }
            if (useOfficial) {
                ui.postDelayed(this, 2000L);   // 官网页还在试，等它这趟走完
                return;
            }
            long left = YspProxy.waitNeeded();
            if (left > 2000L) {
                ui.postDelayed(this, left + 1000L);
                return;
            }
            yspOffForNow = false;
            android.util.Log.i("PLAY", "签名窗口到了，自动切回自有源 " + ch.name);
            playYsp(ch, YspSource.spec(ch.name), true);
        }
    };

    /**
     * 央视频 1080p 直连：子线程算 cKey → 换出明文 m3u8 → 建本地转发层 → 拿真地址重播（Exo 硬解）。
     * 只发签名请求，不建 WebView，也不拉外部网关进程；签不出就退回原地址。
     */
    private void playYsp(final Channel ch, final String spec, final boolean silent) {
        final int seq = playSeq;
        final String name = ch.name;
        // 签名过程不挂提示：起播时的「央视频直连中…」由 play() 统一负责，后台切回则完全静默
        android.util.Log.i("PLAY", "央视频直连：开始签名 " + name);
        new Thread(new Runnable() {
            @Override
            public void run() {
                String url = null;
                String why = "";
                try {
                    // 同一个台的重连：转发层还活着就直接用它，别再重建 + 再签名
                    String reused = YspProxy.reuse(spec);
                    if (reused != null) {
                        url = reused;
                        android.util.Log.i("PLAY", "央视频直连 复用转发层 " + spec);
                    } else {
                        // 签名接口按 IP 45 秒才放一次。排队还很久就先播原地址，
                        // 别让人对着一块黑屏干等 40 秒；窗口到了下次切台再走直连
                        long waitMs = YspProxy.waitNeeded();
                        if (waitMs > 15000) {
                            why = "签名排队 " + (waitMs / 1000) + " 秒";
                        } else {
                            // 签名地址一次有效、还只认 IPv6 分片，清单要周期重签，
                            // 所以交给本地转发层代取，播放器只连 127.0.0.1
                            YspProxy.setChannel(spec);
                            String u0 = YspProxy.start();
                            try {
                                // 预热：先把首版清单刷进缓存。不做这一步，播放器第一个请求
                                // 就要自己签，正好撞上刚热身用掉的 45 秒窗口 → 卡到超时回落
                                YspProxy.warmup();
                                // 再验一次首片：清单到手不等于 CDN 真给片，验过了才切过去，
                                // 免得“切到自有源 → 黑一下 → 又退回路由”来回闪
                                if (!YspProxy.precheck()) {
                                    throw new java.io.IOException("首片自检没过");
                                }
                                url = u0;
                            } catch (Throwable we) {
                                String m = we.getMessage() == null ? we.toString() : we.getMessage();
                                why = m.contains("节流") ? "签名排队 45 秒" : "预热失败：" + m;
                            }
                        }
                    }
                } catch (Throwable t) {
                    why = t.getMessage() == null ? t.toString() : t.getMessage();
                }
                final String u = url;
                final String w = why;
                ui.post(new Runnable() {
                    @Override
                    public void run() {
                        if (seq != playSeq) {
                            // 期间自动重连/换线路把序号刷了：只要还是同一个台，
                            // 这次签名照样能接上，别让排队的重试白签一次
                            Channel cur = current;
                            if (cur == null || cur.name == null || !cur.name.equals(name)) {
                                return;
                            }
                        }
                        hideHintSticky();
                        Channel cur = current;
                        // 升级场景：原线路还在放着同一个台，只是后台想把线路换成自有源
                        boolean upgrading = cur != null && cur.name != null
                                && cur.name.equals(name) && !cur.ysp;
                        if (u == null) {
                            android.util.Log.i("PLAY", "央视频直连签不出 " + name + "：" + w);
                            if (w.startsWith("签名排队")) {
                                // 撞上 45 秒窗口：画面还在原线路，不打断，窗口到了再试
                                yspOffForNow = true;
                                // 排队原因只写日志：画面本来就在原线路上，不用提示
                                android.util.Log.i("PLAY", w + "，先继续原线路 " + name);
                                yspRetryName = name;
                                ui.removeCallbacks(yspRetryWin);
                                ui.postDelayed(yspRetryWin, YspProxy.waitNeeded() + 1000L);
                                if (!upgrading) {
                                    play(ch, true);   // 手里还没画面，先上原线路，别干等签名
                                }
                            } else if (upgrading) {
                                // 后台签名/首片自检没过：原地别动，绝不为切自有源把正在播的画面掐掉
                                yspOffForNow = true;
                                if (++yspUpTries >= 2) {
                                    markYspFail(name);
                                    showHint("这台直连没签上，先用路由线路，稍后重试");
                                } else {
                                    // 首次升级失败只记日志：60 秒后还会自己再试一次，
                                    // 前台不弹字，画面一直是原线路
                                    android.util.Log.i("PLAY", "自有源首次没准备好，60 秒后再试 " + name);
                                    yspRetryName = name;
                                    ui.removeCallbacks(yspRetryWin);
                                    ui.postDelayed(yspRetryWin, 60000L);
                                }
                            } else {
                                markYspFail(name);
                                yspOffForNow = true;
                                showHint("直连没签上，先用路由线路…");
                                play(ch, true);
                            }
                            return;
                        }
                        android.util.Log.i("PLAY", "央视频直连 OK " + name + " → " + u);
                        // 签通了就清掉这台的历史失败记录，别让一次网络抖动封它 90 秒
                        getSharedPreferences(PREF, MODE_PRIVATE).edit()
                                .remove("yspfailts_" + name).apply();
                        Channel real = new Channel(ch.name, ch.logo, ch.group, u);
                        real.no = ch.no;
                        real.ysp = true;
                        // 本地清单就是唯一线路：不置这个，play(real) 会按台名把源里的
                        // 8767 地址重新收集回来 → 再触发一次直连 → 无限重播
                        directUrlOnly = true;
                        play(real, silent);
                    }
                });
            }
        }, "ysp-ckey").start();
    }

    /* ---------------- 遥控原始按键探针：直接读 /dev/input/event* ---------------- */

    /**
     * 盒子上的遥控是讯飞 USB 无线（0416:0602），按语音键时设备会重新枚举，
     * 而且事件不进 onKeyDown。这里绕过输入框架直接读 16 字节 input_event，
     * 用来把扫描码打出来（type=1 code=xxx value=1/0）。
     */
    private void startKeyTrace() {
        String[] paths = {"/dev/input/event4", "/dev/input/event6", "/dev/input/event0"};
        for (String path : paths) {
            new Thread(() -> {
                try {
                    java.io.FileInputStream in = new java.io.FileInputStream(path);
                    byte[] buf = new byte[64];
                    int have = 0;
                    android.util.Log.i("KEYIN", "开始读 " + path);
                    while (true) {
                        int n = in.read(buf, have, buf.length - have);
                        if (n <= 0) {
                            break;
                        }
                        have += n;
                        while (have >= 16) {
                            int type = (buf[8] & 0xff) | ((buf[9] & 0xff) << 8);
                            int code = (buf[10] & 0xff) | ((buf[11] & 0xff) << 8);
                            int value = (buf[12] & 0xff) | ((buf[13] & 0xff) << 8)
                                    | ((buf[14] & 0xff) << 16) | ((buf[15] & 0xff) << 24);
                            android.util.Log.i("KEYIN", path + " type=" + type + " code=" + code + " value=" + value);
                            System.arraycopy(buf, 16, buf, 0, have - 16);
                            have -= 16;
                        }
                    }
                } catch (Throwable t) {
                    android.util.Log.i("KEYIN", path + " 打不开 " + t);
                }
            }, "keytrace-" + path).start();
        }
    }

    /* ---------------- 后台预签：常用台先签好，换台直接命中 ---------------- */

    /** 启动后调一次：3 小时内不重复跑，免得把签名接口打热 */
    private void startPresign() {
        if (!preSign || !ownSrc || presignRunning) {
            return;
        }
        long last = getSharedPreferences(PREF, MODE_PRIVATE).getLong("presign_at", 0);
        if (System.currentTimeMillis() - last < 3L * 3600 * 1000) {
            return;
        }
        presignRunning = true;
        presignIdx = 0;
        android.util.Log.i("PLAY", "后台预签：开始");
        presignNext();
    }

    private void presignNext() {
        if (!preSign || !ownSrc) {
            presignRunning = false;
            return;
        }
        if (presignIdx >= PRESIGN_LIST.length) {
            presignRunning = false;
            getSharedPreferences(PREF, MODE_PRIVATE).edit()
                    .putLong("presign_at", System.currentTimeMillis()).apply();
            android.util.Log.i("PLAY", "后台预签：本轮结束");
            return;
        }
        final String name = PRESIGN_LIST[presignIdx];
        if (!YspSource.has(name)) {
            presignIdx++;
            ui.postDelayed(new Runnable() {
                @Override
                public void run() {
                    presignNext();
                }
            }, 800L);
            return;
        }
        long left = YspProxy.waitNeeded();
        if (left > 3000L) {
            // 撞上签名窗口：等窗口过了再签，不硬撞
            ui.postDelayed(new Runnable() {
                @Override
                public void run() {
                    presignNext();
                }
            }, left + 500L);
            return;
        }
        presignIdx++;
        new Thread(new Runnable() {
            @Override
            public void run() {
                boolean ok = false;
                try {
                    String spec = YspSource.spec(name);
                    if (spec != null) {
                        String[] p = spec.substring(6).split("/");
                        String url = YspSource.freshUrl(p[0], p[1], p[2]);
                        String txt = YspSource.fetchText(url);
                        ok = txt != null && txt.contains("#EXTM3U");
                        if (ok) {
                            getSharedPreferences(PREF, MODE_PRIVATE).edit()
                                    .putString("yspc_" + name, url + "|" + System.currentTimeMillis())
                                    .apply();
                            android.util.Log.i("PLAY", "后台预签 OK " + name);
                        } else {
                            android.util.Log.i("PLAY", "后台预签 清单无效 " + name);
                        }
                    }
                } catch (Throwable t) {
                    android.util.Log.i("PLAY", "后台预签 失败 " + name + "："
                            + (t.getMessage() == null ? t.toString() : t.getMessage()));
                }
                final boolean okf = ok;
                ui.post(new Runnable() {
                    @Override
                    public void run() {
                        if (!okf) {
                            // 一次不成就收手：连着失败说明 IP 已经被打热，再打只会更糟
                            presignRunning = false;
                            android.util.Log.i("PLAY", "后台预签中止（防打热）");
                            return;
                        }
                        ui.postDelayed(new Runnable() {
                            @Override
                            public void run() {
                                presignNext();
                            }
                        }, 12000L);
                    }
                });
            }
        }, "presign").start();
    }

    /** 取某台的预签地址：超过 3 小时就当没有 */
    private String cachedYspUrl(String name) {
        if (name == null) {
            return null;
        }
        String v = getSharedPreferences(PREF, MODE_PRIVATE).getString("yspc_" + name, null);
        if (v == null) {
            return null;
        }
        int i = v.lastIndexOf('|');
        if (i <= 0) {
            return null;
        }
        try {
            long ts = Long.parseLong(v.substring(i + 1));
            if (System.currentTimeMillis() - ts > 3L * 3600 * 1000) {
                return null;
            }
        } catch (NumberFormatException e) {
            return null;
        }
        return v.substring(0, i);
    }

    private void clearPresignCache() {
        android.content.SharedPreferences sp = getSharedPreferences(PREF, MODE_PRIVATE);
        android.content.SharedPreferences.Editor ed = sp.edit();
        for (String k : sp.getAll().keySet()) {
            if (k.startsWith("yspc_")) {
                ed.remove(k);
            }
        }
        ed.remove("presign_at").apply();
    }

    /** 用预签地址直接起转发层：地址可用 + 首片自检过才切；不行就删缓存、退回现签 */
    private void playYspCached(final Channel ch, final String spec, final String preUrl,
                               final boolean silent) {
        final String name = ch.name;
        // 预签命中就是一条本地地址，接通通常不到两秒，不挂提示免得画面一闪一闪
        android.util.Log.i("PLAY", "预签地址起播 " + name);
        new Thread(new Runnable() {
            @Override
            public void run() {
                String u = null;
                String why = "";
                try {
                    YspProxy.setChannel(spec);
                    YspProxy.pin(preUrl);
                    String u0 = YspProxy.start();
                    YspProxy.warmup();
                    if (!YspProxy.precheck()) {
                        throw new java.io.IOException("首片自检没过");
                    }
                    u = u0;
                } catch (Throwable t) {
                    why = t.getMessage() == null ? t.toString() : t.getMessage();
                }
                final String uu = u;
                final String w = why;
                ui.post(new Runnable() {
                    @Override
                    public void run() {
                        hideHintSticky();
                        if (uu == null) {
                            android.util.Log.i("PLAY", "预签地址不能用 " + name + "：" + w + "，改现签");
                            getSharedPreferences(PREF, MODE_PRIVATE).edit()
                                    .remove("yspc_" + name).apply();
                            routeFirst = true;
                            yspRetryName = name;
                            ui.removeCallbacks(yspRetryWin);
                            ui.postDelayed(yspRetryWin, 6000L);
                            play(ch, silent);
                            return;
                        }
                        android.util.Log.i("PLAY", "自有源（预签命中）" + name + " → " + uu);
                        Channel real = new Channel(ch.name, ch.logo, ch.group, uu);
                        real.no = ch.no;
                        real.ysp = true;
                        directUrlOnly = true;
                        play(real, silent);
                    }
                });
            }
        }, "ysp-cache").start();
    }

    private void markYspFail(String name) {
        if (name == null || name.isEmpty()) {
            return;
        }
        getSharedPreferences(PREF, MODE_PRIVATE).edit()
                .putLong("yspfailts_" + name, System.currentTimeMillis()).apply();
    }

    private boolean yspCooling(String name) {
        if (name == null || name.isEmpty()) {
            return false;
        }
        long ts = getSharedPreferences(PREF, MODE_PRIVATE).getLong("yspfailts_" + name, 0);
        return ts > 0 && System.currentTimeMillis() - ts < YSP_COOLDOWN_MS;
    }

    /** 按台名从清单里找回「真线路」条目：关掉自有源、直连失败时靠它回原地址 */
    private Channel findChannelByName(String name) {
        if (name == null) {
            return null;
        }
        for (Channel c : all) {
            if (!c.ysp && name.equals(c.name)) {
                return c;
            }
        }
        return null;
    }

    /** 换台时底部闪一条：频道号、频道名、这有几条线路 */
    private void showOsd(Channel ch) {
        if (osdBar == null || ch == null) {
            return;
        }
        if (osdNumber != null) {
            if (ch.no > 0) {
                // 全局台号，和列表左侧、数字键用的是同一个号
                osdNumber.setText(String.valueOf(ch.no));
            } else {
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
                osdNumber.setText(idx >= 0 ? String.valueOf(idx + 1) : "");
            }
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
        // 猜出来的地址算是「智能兜底」：只在打开「自动挑线」时用。
        // 默认关，源里写了几条就是几条，线路数不会因为猜而变多
        if (!smartPick) {
            return false;
        }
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
            // 不去重：清单里这个台写了几条就是几条（1/3、2/3、3/3），
            // 哪怕两条 URL 一模一样也各占一位，跟其它播放器的条数对得上
            srcList.add(c);
        }
        if (srcList.isEmpty()) {
            srcList.add(ch);
        }
        // 补充线路（来自同服务的 txt 端点）。
        // 这些通常是别的分组/别的端口上的同名台，跟「合并同名台线路」是同一件事，
        // 所以跟着开关走：关掉就只用当前分组里写的那几条
        List<String> extra = extraLines.get(ch.name);
        if (extra != null && (mergeAllLines || borrowSrc)) {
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
        // 默认完全按清单里的顺序播（1/3、2/3、3/3 就是清单顺序）。
        // 只有打开「自动挑线」才重排：代理线路最前，直连其次，中继(relay)最后
        if (smartPick) {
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
        }
        // 定位「现在用的是第几条」：先按对象认（同一份清单里的引用），
        // 认不回来（换源、刷新后重新解析）再按 URL 认，而且只认第一条，
        // 免得清单里同一地址写了两行时，标记被顶到最后那一行去
        int pos = srcList.indexOf(ch);
        if (pos < 0 && ch.url != null && !ch.url.isEmpty()) {
            for (int k = 0; k < srcList.size(); k++) {
                if (ch.url.equals(srcList.get(k).url)) {
                    pos = k;
                    break;
                }
            }
        }
        if (pos >= 0) {
            srcIndex = pos;
        }
        // 关了「跨组合并同名台线路」时，别的分组里的同名台不并进线路列表，
        // 但那边如果写着直连 CDN 地址就留作兜底：本组线路全挂了还能救回来。
        // 列表显示和开关都不动，只是多一次兜底尝试
        // （典型：湖南卫视「央视频」组只有一条 relay，「卫视」组有 3 条芒果直连）
        if (!mergeAllLines && borrowGroup) {
            List<String> pb = probeLines.get(ch.name);
            if (pb == null) {
                pb = new ArrayList<>();
                probeLines.put(ch.name, pb);
            }
            for (Channel c : all) {
                if (c.name == null || !c.name.equals(ch.name) || sameGroup(ch.group, c.group)) {
                    continue;
                }
                String u = c.url == null ? "" : c.url;
                if (!u.startsWith("http") || u.contains("/relay/") || u.contains("/proxy/")) {
                    continue;
                }
                boolean dup = false;
                for (Channel s : srcList) {
                    if (u.equals(s.url)) {
                        dup = true;
                        break;
                    }
                }
                if (!dup && !pb.contains(u)) {
                    pb.add(u);
                }
            }
            if (pb.isEmpty()) {
                probeLines.remove(ch.name);
            }
        }
        // 排查用：这个台到底收进几条线路、分别是什么，一行日志全出来
        try {
            StringBuilder sb = new StringBuilder();
            sb.append("台=").append(ch.name).append(" 组=").append(ch.group)
                    .append(" 线路数=").append(srcList.size())
                    .append(" merge=").append(mergeAllLines)
                    .append(" smart=").append(smartPick)
                    .append(" 命中=").append(srcIndex);
            for (int k = 0; k < srcList.size(); k++) {
                String u = srcList.get(k).url == null ? "" : srcList.get(k).url;
                sb.append("\n  [").append(k + 1).append("] 组=")
                        .append(srcList.get(k).group)
                        .append(" 猜=").append(isGuessedOnly(u))
                        .append(" ").append(u.length() > 90 ? u.substring(0, 90) + "..." : u);
            }
            android.util.Log.i("LINE", sb.toString());
        } catch (Throwable ignored) {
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

    /** 左右键切线路：官网网页 1..P 排在最前，后面跟源里的 m3u；只有一条就返回 false 让按键走时移 */
    private boolean switchSource(int dir) {
        if (current == null) {
            return false;
        }
        // 列表可能因为换源、刷新而和当前台脱节，先按当前台重算一次，保证线路是全的
        collectSources(current);
        int pages = pageCount(current.name);
        int m3uCount = srcList.size();
        int total = m3uCount + pages;
        if (total <= 1) {
            return false;
        }
        // 统一编号：0..P-1 = 官网网页（0 首选央视频，1 备选央视网），P..N = 源里的线路
        int cur = useOfficial ? webPageSlot : (pages + srcIndex);
        int next = (cur + dir + total) % total;
        if (next == cur) {
            return false;
        }
        timeoutTries = 0;   // 手动换的线路，超时计数重新算
        if (next < pages) {
            // 转回官网网页：手动操作，给它重新试一次的机会
            useOfficial = true;
            webPageSlot = next;
            webAltUsed = next > 0;
            webPageFailed = false;
            webPageFailedFor = null;
            webToSmart = false;
            autoLevel = 0;
            webManualPick = true;   // 手动选的官网页，等满 45 秒
            play(current, true);
            showHint(pages > 1
                    ? "线路 官网网页 " + (next + 1) + "/" + pages
                    : "线路 官网网页");
            return true;
        }
        int idx = next - pages;
        Channel t = srcList.get(idx);
        useOfficial = false;
        srcIndex = idx;
        triedIdx.add(idx);
        // 线路要等真出画面才记（见 rememberCurrentLine），这里不写，
        // 否则随手按两下左右键就把记忆改成一条播不出来的地址
        play(t, true);
        showOsd(t);
        showHint("线路 " + (next - pages + 1) + "/" + (total - pages) + "（源）");
        return true;
    }

    /** 这个台有几套官网网页：0 没有、1 只有首选、2 首选 + 备选 */
    private int pageCount(String name) {
        if (!webOfficial || !webViewUsable || name == null) {
            return 0;
        }
        if (WebSource.pageFor(name) == null) {
            return 0;
        }
        return WebSource.altPageFor(name) != null ? 2 : 1;
    }

    private String pageUrlAt(String name, int slot) {
        if (slot == 1) {
            return WebSource.altPageFor(name);
        }
        return WebSource.pageFor(name);
    }

    /** ExoPlayer 通路 */
    private void playExo(Channel ch) {
        stopIjk();      // 从 IJK 退回来时把它的 native 播放器停干净，别在后台继续拉流
        stopWeb();
        if (webView != null) {
            webView.setVisibility(View.GONE);
        }
        // 遥控器按语音键时会重新枚举，安卓判定"键盘配置变了"会重建 Activity，
        // 重建的空窗里 player 还是 null，这里不兜住就是空指针崩溃
        if (player == null) {
            player = buildPlayer();
            if (player == null) {
                showHint("播放器还没准备好，稍后再试");
                return;
            }
        }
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

    /* ---------------- WebView 引擎（同「我的電視·一」） ---------------- */

    @android.annotation.SuppressLint("JavascriptInterface")
    public class WebBridge {
        @android.webkit.JavascriptInterface
        public void webPlaying() {
            ui.post(new Runnable() {
                @Override
                public void run() {
                    if (webPlaying) {
                        return;  // 已经算过首帧了，播放中的事件每 700ms 会来一次，不用重复处理
                    }
                    webPlaying = true;
                    firstFrameShown = true;
                    hideHintSticky();   // 出画面了，"连接中"收掉
                    ui.removeCallbacks(srcTimeoutTask);
                    rememberCurrentLine();
                    endSilentRetry();
                    if (webPageMode) {
                        markWebFail(false);   // 官网页这次真出画面了，失败计数清零
                        rememberWebSlot();    // 记住这个台能播的是哪一套（央视频 / 央视网）
                    }
                    android.util.Log.i("PLAY", webPageMode ? "官网直播页出画面" : "WebView 出画面");
                }
            });
        }

        @android.webkit.JavascriptInterface
        public void webNoVideo() {
            ui.post(new Runnable() {
                @Override
                public void run() {
                    if (webPlaying) {
                        return;
                    }
                    if (webPageMode) {
                        // 官网页迟迟没起 video（改版、地区限制、UA 被拒），
                        // 先把另一套官网页试一次，再退回直链，不要让人对着网页导航发呆
                        if (tryAltOfficialPage("没起 video")) {
                            return;
                        }
                        android.util.Log.i("PLAY", "官网直播页没起 video，回落直链");
                        webPageMode = false;
                        webPageFailed = true;
                        webPageFailedFor = current == null ? null : current.name;
                        markWebFail(true);
                        if (current != null) {
                            // 官网这条（源列表第 0 条）不行，往下走 m3u 线路。
                            // 关掉 useOfficial 再重播，play() 就会按档位播源里的地址
                            useOfficial = false;
                            if (current != null) {
                                showHint("官网直播页播不了，换到线路 1");
                                play(current, true);
                            }
                        }
                        return;
                    }
                    // 连直链在网页里都走不了时间轴，直接往下换内核，别再挨个线路耗 12 秒
                    android.util.Log.i("PLAY", "网页直链没出画面，换内核");
                    if (switchToSmartAfterWeb()) {
                        return;
                    }
                    handleFail("网页播放器没出画面");
                }
            });
        }

        /**
         * 直链 HTML 里时间轴 6 秒没往前走：流断了，但 Chromium 不会给 error 事件。
         * 官网页不在这里处理——它的播放器自己会重连，我们插手反而打断它。
         */
        /**
         * 官网页已经出过画面，但播放器自己卡死了（时间轴 8 秒不往前走）。
         * Chromium 不会给 error，只能靠脚本报上来：
         * 先换另一套官网页（央视频 ↔ 央视网），换过还不行就退到 m3u 线路。
         */
        @android.webkit.JavascriptInterface
        public void webPageStall() {
            ui.post(new Runnable() {
                @Override
                public void run() {
                    if (!webPageMode || !firstFrameShown || current == null) {
                        return;
                    }
                    long now = System.currentTimeMillis();
                    if (now - lastWebStallAt < 6000) {
                        return;   // 卡住的判定本来就有 8 秒，别连着报几次把降级链打乱
                    }
                    lastWebStallAt = now;
                    webPlaying = false;
                    firstFrameShown = false;
                    android.util.Log.i("PLAY", "官网页卡住不动（时间轴停住了）");
                    if (tryAltOfficialPage("卡住不动")) {
                        return;
                    }
                    useOfficial = false;
                    markWebFail(true);
                    showHint("官网页卡住了，换线路 1");
                    play(current, true);
                }
            });
        }

        /** 调试用：官网页面里的 video 状态定时回传，黑屏时靠它看是哪一步断的 */
        @android.webkit.JavascriptInterface
        public void webLog(final String s) {
            android.util.Log.i("PLAY", "网页状态 " + s);
        }

        /**
         * 页面身份回传：出画面时报一次「当前 URL + 标题 + 正文前若干字」。
         * 官网把无效 pid 退回首页/推荐位时，画面照样会动，但台不是那个台。
         * 这里把页面自己的说法记下来，供上层核对台标用。
         */
        @android.webkit.JavascriptInterface
        public void webIdent(final String s) {
            android.util.Log.i("PLAY", "页面身份 " + s);
            webIdentText = s;
            final String id = s;
            ui.post(new Runnable() {
                @Override
                public void run() {
                    judgeWebIdentity(id);
                }
            });
        }

        @android.webkit.JavascriptInterface
        public void webStalled() {
            ui.post(new Runnable() {
                @Override
                public void run() {
                    if (!webPlaying || webPageMode) {
                        return;
                    }
                    long now = System.currentTimeMillis();
                    if (now - lastWebStallAt < 3000) {
                        return;   // 脚本每 6 秒会再报一次，别连着触发
                    }
                    lastWebStallAt = now;
                    android.util.Log.i("PLAY", "网页直链卡住，重新播");
                    webPlaying = false;
                    firstFrameShown = false;
                    // 交给统一的失败阶梯，不要在这里直接跳引擎：
                    // 先看这个台还有没有别的线路，有就换一条 m3u 再试，
                    // 线路都用完了才退到换解码器（网页档最后会转智能）
                    handleFail("网页播放卡住不动");
                }
            });
        }

        @android.webkit.JavascriptInterface
        public void webError(final String msg) {            ui.post(new Runnable() {
                @Override
                public void run() {
                    android.util.Log.i("PLAY", "WebView 报错 " + msg);
                    if (webPageMode) {
                        // 官网页里常有广告/预告片的 video，报错不代表直播挂了，
                        // 交给首帧超时去判，别一听错就换引擎
                        return;
                    }
                    handleFail("网页播放器 " + msg);
                }
            });
        }
    }

    /** WebView 通路：把地址交给 Chromium 的 HTML5 video，和「我的電視·一」同一个内核。
     *  page 非空 = 这个台有官网直播页（网页源），只加载那个页面；
     *  page 为空 = m3u 源，把直链塞进一段只有 video 的 HTML 里播。 */
    private void playWeb(Channel ch, String page) {
        stopIjk();
        try {
            player.stop();
        } catch (Throwable ignored) {
        }
        try {
            sysView.stopPlayback();
        } catch (Throwable ignored) {
        }
        playerView.setVisibility(View.GONE);
        if (sysView != null) {
            sysView.setVisibility(View.GONE);
        }
        if (ijkView != null) {
            ijkView.setVisibility(View.GONE);
        }
        if (webView == null) {
            // WebView 内核不可用：当成一次播放失败，让失败阶梯把台切回本地解码
            webViewUsable = false;
            webPageFailed = true;
            handleFail("系统 WebView 不可用");
            return;
        }
        webView.setVisibility(View.VISIBLE);
        webPlaying = false;
        webIdentText = null;   // 换页了，上一页的台标信息作废
        // 换了台就重新给官网直播页一次机会
        if (ch.name != null && !ch.name.equals(webPageFailedFor)) {
            webPageFailed = false;
        }
        // 源的类型在 play() 里已经定好了：有官网页就走官网页，
        // 官网播放器自己拉流、自己重连，比我们拿直链扛更稳
        if (page != null) {
            webPageMode = true;
            // 网页这条路慢，先挂个常驻提示，别让人对着一片黑
            android.util.Log.i("PLAY", "网页档走官网直播页：" + page);
            logMem("  → 网页档");
            try {
                webView.loadUrl(page);
            } catch (Throwable t) {
                webPageMode = false;
            }
            if (webPageMode) {
                // 调试：探一下这套 WebView 的能力边界（WASM / MSE 的 AVC 与 HEVC / 原生 HLS）
                ui.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            webView.evaluateJavascript(
                                    "(function(){"
                                    + "var o=[];"
                                    + "o.push('WASM='+(typeof WebAssembly));"
                                    + "o.push('MSE='+(typeof MediaSource));"
                                    + "function t(x){return (window.MediaSource)?MediaSource.isTypeSupported(x):'n/a';}"
                                    + "o.push('avcMSE='+t('video/mp4;codecs=\"avc1.42E01E\"'));"
                                    + "o.push('avcHD='+t('video/mp4;codecs=\"avc1.640028\"'));"
                                    + "o.push('hevcMSE='+t('video/mp4;codecs=\"hvc1.1.6.L120.90\"'));"
                                    + "o.push('hevcTag='+(document.createElement('video').canPlayType('video/mp4;codecs=\"hvc1.1.6.L120.90\"')));"
                                    + "o.push('nativeHLS='+(document.createElement('video').canPlayType('application/vnd.apple.mpegurl')));"
                                    + "console.log('CAP '+o.join(' '));"
                                    + "})()", null);
                        } catch (Throwable ignored) {
                        }
                    }
                }, 2500);
                // 第二条保险：不指望页面里的脚本一定跑得起来（盒子上的 WebView 版本很杂），
                // Java 这边自己每 3 秒问一次时间轴，10 秒不动就当卡住
                webPollMax = -1;
                webPollAt = 0;
                ui.removeCallbacks(webPollTask);
                ui.postDelayed(webPollTask, 3000);
                webPageStartAt = System.currentTimeMillis();
                ui.removeCallbacks(webProgressTask);
                ui.postDelayed(webProgressTask, 4000);
                // 调试：--ei webfreeze 1 出画面 10 秒后把页面里的 video 掐掉（清空 src），
                // 造一个"页面还在、时间轴不动"的真卡死，验证看门狗能不能发现并换套
                if (getIntent() != null && getIntent().getIntExtra("webfreeze", 0) == 1) {
                    ui.postDelayed(new Runnable() {
                        @Override
                        public void run() {
                            try {
                                webView.evaluateJavascript(
                                        "var vs=document.querySelectorAll('video');"
                                                + "for(var i=0;i<vs.length;i++){try{"
                                                + "vs[i].pause();vs[i].removeAttribute('src');"
                                                + "vs[i].load();}catch(e){}}", null);
                                android.util.Log.i("PLAY", "调试：已掐断页面里的 video");
                            } catch (Throwable ignored) {
                            }
                        }
                    }, 10000);
                }
                // 调试：--ei webstall 1 出画面 5 秒后假装"官网页卡死"，用来验证
                // 「换另一套官网页 → 再不行退 m3u」这条链，不用真去拔网线
                if (getIntent() != null && getIntent().getIntExtra("webstall", 0) == 1) {
                    ui.postDelayed(new Runnable() {
                        @Override
                        public void run() {
                            android.util.Log.i("PLAY", "调试：假装官网页卡住（firstFrame="
                                    + firstFrameShown + "）");
                            new WebBridge().webPageStall();
                        }
                    }, 9000);
                }
                // 首帧回调仍走 WebBridge；超时由 play() 末尾统一的 srcTimeoutTask 兜着
                return;
            }
        }
        webPageMode = false;
        if (!firstFrameShown) {
            showHintSticky("网页连接中…（官网较慢，最多等 45 秒）");   // 网页档统一用这句，和直播源区分开
        }
        // 地址里可能有 & 和单引号，塞进 HTML 前把引号转掉，别把属性截断
        String url = ch.url.replace("\"", "%22");
        String html = "<!doctype html><html><head>"
                + "<meta name='viewport' content='width=device-width,initial-scale=1'>"
                + "<style>html,body{margin:0;height:100%;background:#000;overflow:hidden}"
                + "video{width:100%;height:100%;object-fit:contain;background:#000}</style>"
                + "</head><body><video id='v' src=\"" + url + "\" autoplay playsinline></video>"
                + "<script>var v=document.getElementById('v');"
                // 用时间轴判断真出画面：Chromium 在流没进来时也会显示一个"点击播放"的占位图，
                // 那时候 readyState 已经大于 0，光看事件会误判成播放成功
                + "var ok=false;"
                + "function chk(){if(!ok&&v.currentTime>0.3&&v.readyState>=2){ok=true;try{ANDROID.webPlaying();}catch(e){}}}"
                + "setInterval(chk,500);"
                // 出画面之后还得盯着：WebView 没有"断流"事件，流一断就退回灰色占位图，
                // 光靠 error 事件永远等不到。这里看时间轴，6 秒不往前就报一次卡死
                + "var lastT=0,same=0;"
                + "setInterval(function(){"
                + "if(!ok)return;"
                + "var t=v.currentTime;"
                + "if(t>lastT+0.05){lastT=t;same=0;}else{"
                + "same++;if(same>=12){same=0;try{ANDROID.webStalled();}catch(e){}}}"
                + "},500);"
                + "v.addEventListener('error',function(){try{ANDROID.webError('code='+(v.error?v.error.code:'?'));}catch(e){}});"
                // 有的盒子不给自动播放，被拦就先静音再试一次
                + "v.play().catch(function(){v.muted=true;v.play().catch(function(e){"
                + "try{ANDROID.webError('autoplay');}catch(x){}});});"
                // 8 秒还没走进时间轴就当这条地址在网页里放不了，交给上层降级
                + "setTimeout(function(){if(!ok){try{ANDROID.webNoVideo();}catch(e){}}},8000);"
                + "</script></body></html>";
        webView.loadDataWithBaseURL("http://localhost/", html, "text/html", "utf-8", null);
    }

    private void stopWeb() {
        ui.removeCallbacks(webPollTask);
        ui.removeCallbacks(webProgressTask);
        if (webView == null) {
            return;
        }
        try {
            webView.stopLoading();
            webView.loadUrl("about:blank");
            // 页面历史留在里面，每页的 DOM 快照也跟着留着；直播切台几十次后这部分不可忽略
            webView.clearHistory();
        } catch (Throwable ignored) {
        }
        webPlaying = false;
        webPageMode = false;
        hideHintSticky();
    }

    /* ---------------- IJK 引擎 ---------------- */

    private void ensureIjk() {
        if (ijk != null) {
            return;
        }
        tv.danmaku.ijk.media.player.IjkMediaPlayer mp =
                new tv.danmaku.ijk.media.player.IjkMediaPlayer();
        // 直播要的就是"接得住烂流"：网络断了让 ffmpeg 自己重连，别整条断掉
        mp.setOption(tv.danmaku.ijk.media.player.IjkMediaPlayer.OPT_CATEGORY_FORMAT,
                "reconnect", 1L);
        mp.setOption(tv.danmaku.ijk.media.player.IjkMediaPlayer.OPT_CATEGORY_FORMAT,
                "reconnect_streamed", 1L);
        mp.setOption(tv.danmaku.ijk.media.player.IjkMediaPlayer.OPT_CATEGORY_FORMAT,
                "reconnect_delay_max", 5L);
        // 10 秒还没数据就当这次失败，交给上层换线路
        mp.setOption(tv.danmaku.ijk.media.player.IjkMediaPlayer.OPT_CATEGORY_FORMAT,
                "timeout", 10000000L);
        // 一部分 CDN 按 UA 拦，跟前面对齐
        mp.setOption(tv.danmaku.ijk.media.player.IjkMediaPlayer.OPT_CATEGORY_FORMAT,
                "user_agent", "Lavf/58.29.100");
        // 解不过来就丢帧，不要卡住整条时间线
        mp.setOption(tv.danmaku.ijk.media.player.IjkMediaPlayer.OPT_CATEGORY_PLAYER,
                "framedrop", 1L);
        mp.setOption(tv.danmaku.ijk.media.player.IjkMediaPlayer.OPT_CATEGORY_PLAYER,
                "max-fps-drop", 5L);
        // 直播缓冲别堆太大，堆多了画面会越来越落后
        mp.setOption(tv.danmaku.ijk.media.player.IjkMediaPlayer.OPT_CATEGORY_PLAYER,
                "max-buffer-size", 4L * 1024 * 1024);
        mp.setOption(tv.danmaku.ijk.media.player.IjkMediaPlayer.OPT_CATEGORY_PLAYER,
                "packet-buffering", 1L);
        mp.setOption(tv.danmaku.ijk.media.player.IjkMediaPlayer.OPT_CATEGORY_PLAYER,
                "start-on-prepared", 1L);
        // 硬解优先，盒子上 S905 系列解 1080p 没问题；解不了 ffmpeg 会自动回落软解
        mp.setOption(tv.danmaku.ijk.media.player.IjkMediaPlayer.OPT_CATEGORY_PLAYER,
                "mediacodec", 1L);
        mp.setOption(tv.danmaku.ijk.media.player.IjkMediaPlayer.OPT_CATEGORY_PLAYER,
                "mediacodec-auto-rotate", 1L);
        mp.setOption(tv.danmaku.ijk.media.player.IjkMediaPlayer.OPT_CATEGORY_PLAYER,
                "opensles", 1L);

        mp.setOnPreparedListener(new tv.danmaku.ijk.media.player.IMediaPlayer.OnPreparedListener() {
            @Override
            public void onPrepared(tv.danmaku.ijk.media.player.IMediaPlayer mp) {
                try {
                    mp.setVolume(volume, volume);   // 接住记住的音量
                    mp.start();
                } catch (Throwable ignored) {
                }
            }
        });
        mp.setOnInfoListener(new tv.danmaku.ijk.media.player.IMediaPlayer.OnInfoListener() {
            @Override
            public boolean onInfo(tv.danmaku.ijk.media.player.IMediaPlayer mp, int what, int extra) {
                if (what == tv.danmaku.ijk.media.player.IMediaPlayer.MEDIA_INFO_VIDEO_RENDERING_START) {
                    firstFrameShown = true;
                    hideHintSticky();   // 出画面了，"连接中"收掉
                    ui.removeCallbacks(srcTimeoutTask);
                    rememberCurrentLine();
                    endSilentRetry();
                }
                return false;
            }
        });
        mp.setOnErrorListener(new tv.danmaku.ijk.media.player.IMediaPlayer.OnErrorListener() {
            @Override
            public boolean onError(tv.danmaku.ijk.media.player.IMediaPlayer mp, int what, int extra) {
                handleFail("IJK what=" + what + " extra=" + extra);
                return true;
            }
        });
        ijk = mp;
    }

    /** IJK 通路：ffmpeg 内核，烂流丢帧接着播，不像 Exo 直接整条报错 */
    private void playIjk(Channel ch) {
        // 另外两个引擎先停干净，别让它们在后台继续抢带宽
        try {
            player.stop();
        } catch (Throwable ignored) {
        }
        try {
            sysView.stopPlayback();
        } catch (Throwable ignored) {
        }
        playerView.setVisibility(View.GONE);
        if (sysView != null) {
            sysView.setVisibility(View.GONE);
        }
        ijkView.setVisibility(View.VISIBLE);
        stopWeb();
        if (webView != null) {
            webView.setVisibility(View.GONE);
        }
        ensureIjk();
        try {
            ijk.reset();
            ijk.setDisplay(ijkView.getHolder());
            ijk.setVolume(volume, volume);
            ijk.setDataSource(ch.url);
            ijk.prepareAsync();
        } catch (Throwable t) {
            handleFail("IJK 启动失败：" + t);
        }
    }

    /** 停掉 IJK（切到别的引擎、退出时调用） */
    private void stopIjk() {
        if (ijk == null) {
            return;
        }
        try {
            ijk.stop();
        } catch (Throwable ignored) {
        }
        try {
            ijk.reset();
        } catch (Throwable ignored) {
        }
    }

    private void releaseIjk() {
        if (ijk == null) {
            return;
        }
        try {
            ijk.release();
        } catch (Throwable ignored) {
        }
        ijk = null;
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
        if (ijkView != null) {
            ijkView.setVisibility(View.GONE);
        }
        stopIjk();
        stopWeb();
        if (webView != null) {
            webView.setVisibility(View.GONE);
        }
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
                    hideHintSticky();   // 出画面了，"连接中"收掉
                    ui.removeCallbacks(srcTimeoutTask);
                    rememberCurrentLine();
                    endSilentRetry();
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
    /**
     * 网页档播不了时，切进「智能解码」：从 Exo 开始按智能链逐级降级，
     * 而不是固定先上 IJK。返回 true 表示已经安排重播。
     */
    private boolean switchToSmartAfterWeb() {
        if (engine != 3 || autoFallback || webToSmart) {
            return false;
        }
        webToSmart = true;
        autoLevel = 0;
        showHint("网页播不了，改用智能解码…");
        retryCount = 0;
        webPageFailed = true;
        webPageFailedFor = current == null ? null : current.name;
        markWebFail(true);
        final int seq = playSeq;
        ui.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (current != null && seq == playSeq) {
                    play(current, true);
                }
            }
        }, 600);
        return true;
    }

    private void handleFail(String detail) {
        // 只要重新出画面就说明本次失败已翻篇，别让静默重连继续跑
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
        // 「智能」才会逐级退引擎：Exo → 系统播放器 → IJK → 网页。
        // 网页档播不了转进来的那条链只退到 IJK，不再绕回网页（免得死循环）
        int maxLevel = webToSmart ? 2 : 3;
        if ((autoFallback || webToSmart) && autoLevel < maxLevel) {
            autoLevel++;
            String to = autoLevel == 1 ? "系统播放器"
                    : (autoLevel == 2 ? "IJK 内核" : "网页播放器（和我的电视一样）");
            showHint("这个源播不了，自动换" + to + "…");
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
        // 网页档一路走不通：转去智能解码，从 Exo 开始按智能链重新试一遍
        if (switchToSmartAfterWeb()) {
            return;
        }
        // 全都试过了，把真实原因显示出来。
        // 有些线路失败不是播放器的问题，是源站直接回了一段文字（比如「官方 CDN 刚回 403」），
        // 那就把源站原话捞出来给用户看，比 what=1 extra=-1004 有用得多
        explainFailure(current, detail);
    }

    /* ---------------- 断流后台重连 ---------------- */

    /** 每轮间隔，太密会被源站当攻击 */
    private static final long SILENT_INTERVAL = 8000;
    /** 最多重试多少轮（约 2 分钟）。再多就没意义了，源真挂了 */
    private static final int SILENT_MAX = 15;

    private int silentRound = 0;
    private boolean silentOn = false;
    private String silentTarget = null;

    private final Runnable silentRetryTask = new Runnable() {
        @Override
        public void run() {
            if (!silentOn || current == null) {
                silentOn = false;
                return;
            }
            // 用户已经换台了，这个重连任务就作废，别把人家刚换的台又抢回去
            if (silentTarget != null && !silentTarget.equals(current.name)) {
                android.util.Log.i("PLAY", "换台了，后台重连作废");
                silentOn = false;
                return;
            }
            if (silentRound >= SILENT_MAX) {
                android.util.Log.i("PLAY", "后台重连 " + silentRound + " 轮仍失败，停下");
                silentOn = false;
                return;
            }
            silentRound++;
            // 每轮都重新走完整条链路：原地重连 → 换线路 → 备用源 → 换引擎
            triedIdx.clear();
            retryCount = 0;
            autoLevel = 0;
            timeoutTries = 0;
            android.util.Log.i("PLAY", "后台重连第 " + silentRound + " 轮：" + current.name);
            play(current, true);
            // 间隔逐轮拉长，别把源站撞得更严
            ui.postDelayed(this, SILENT_INTERVAL + Math.min(silentRound, 6) * 2000L);
        }
    };

    private void startSilentRetry(long firstDelay) {
        if (current == null) {
            return;
        }
        if (silentOn) {
            return;
        }
        silentOn = true;
        silentRound = 0;
        silentTarget = current.name;
        ui.postDelayed(silentRetryTask, Math.max(2000L, firstDelay));
    }

    /** 画面回来了：停掉后台重连 */
    private void endSilentRetry() {
        if (silentOn) {
            android.util.Log.i("PLAY", "画面已恢复，停止后台重连");
        }
        silentOn = false;
        silentRound = 0;
        silentTarget = null;
        ui.removeCallbacks(silentRetryTask);
    }

    private void explainFailure(final Channel ch, final String detail) {
        if (ch == null || ch.url == null) {
            showFail(detail);
            // 没有可探测的地址也不躺平，照常后台重连
            startSilentRetry(SILENT_INTERVAL);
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
                        // 走到这里说明这个台的线路已经全试过了，源站还在冷却就没什么可等，
                        // 直接把源站原话摆出来，别让用户干等
                        showFail(r == null ? detail : r);
                        // 源站自己会说「30 秒后再向官方请求」，按它给的节奏回来，
                        // 比固定 8 秒一轮瞎撞强：撞太密反而延长冷却
                        long wait = SILENT_INTERVAL;
                        if (r != null) {
                            java.util.regex.Matcher m = java.util.regex.Pattern
                                    .compile("(\\d+)\\s*秒后").matcher(r);
                            if (m.find()) {
                                try {
                                    wait = Math.min(Long.parseLong(m.group(1)) * 1000L + 2000L, 90000L);
                                } catch (Throwable ignored) {
                                }
                            }
                        }
                        startSilentRetry(wait);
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
        // 在收藏视图里不跳组：收藏本来就没分组顺序
        if (groupAdapter == null || currentGroup == null) {
            return false;
        }
        int n = groupAdapter.getItemCount();
        if (n <= 1) {
            return false;
        }
        int gi = -1;
        for (int i = 0; i < n; i++) {
            if (currentGroup.equals(groupAdapter.groupAt(i))) {
                gi = i;
                break;
            }
        }
        if (gi < 0) {
            return false;
        }
        // 顺着方向找下一个非空分组；空组/全隐藏的直接跳过
        for (int k = 1; k < n; k++) {
            int next = ((gi + delta * k) % n + n) % n;
            if (next == gi) {
                break;
            }
            String g = groupAdapter.groupAt(next);
            if (g == null || FAV.equals(g)) {
                continue;   // 第 0 项是「收藏」，不算相邻分组
            }
            // 走分组栏自己的选中逻辑：蓝底高亮、右侧过滤一起换
            String prev = currentGroup;
            groupAdapter.pickAt(next);
            List<Channel> list = adapter.getData();
            if (list.isEmpty()) {
                continue;
            }
            int idx = delta > 0 ? 0 : list.size() - 1;
            android.util.Log.i("PLAY", "跨选分类：" + prev + " → " + g + "（第 "
                    + (idx + 1) + " 台）");
            play(list.get(idx), false);
            listView.scrollToPosition(idx);
            return true;
        }
        return false;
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
        Channel hit = findByNumber(n);
        String name = hit != null ? hit.name : null;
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
            Channel hit = findByNumber(n);
            if (hit == null) {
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
            // 这台可能在别的分组里，先把左侧分组切过去，菜单打开时焦点才对得上
            if (currentGroup != null && groupAdapter != null && hit.group != null
                    && !currentGroup.equals(hit.group) && !hiddenGroups.contains(hit.group)) {
                int cnt = groupAdapter.getItemCount();
                for (int i = 0; i < cnt; i++) {
                    if (hit.group.equals(groupAdapter.groupAt(i))) {
                        groupAdapter.pickAt(i);
                        break;
                    }
                }
            }
            play(hit, false);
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
        if (ijk != null) {
            try {
                ijk.setVolume(volume, volume);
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
        updateSrcTag();   // 菜单收了，源标记回来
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
        // 每次打开菜单都按当前台重算一遍：和左右键切线路用的是同一份 srcList，
        // 菜单里看到的条数、顺序，跟按左右键能切到的一模一样
        if (current != null) {
            collectSources(current);
        }
        if (srcList.isEmpty()) {
            l.add("（这个台没有可用线路）");
            return l;
        }
        // 清单里这个台写了几行，这里就列几行：不合并、不按 URL 去重。
        // 哪条能播由播放器自己试，用户想手挑就点这一条
        for (int i = 0; i < srcList.size(); i++) {
            Channel c = srcList.get(i);
            String u = c.url == null ? "" : c.url;
            String kind = u.contains("/relay/") ? "中继"
                    : u.contains("/proxy/") ? "内网代理"
                    : u.startsWith("http") ? "直连" : "其他";
            StringBuilder sb = new StringBuilder();
            sb.append(i + 1).append('/').append(srcList.size()).append("  ");
            if (c.group != null && !c.group.isEmpty()) {
                sb.append("[").append(c.group).append("] ");
            }
            sb.append(kind);
            if (i == srcIndex) {
                sb.append("  ◀ 正在用");
            }
            l.add(sb.toString());
        }
        // 顺手把主/备源切换放在最后，临时换源不用钻设置页
        l.add((usingBackup ? "切换：主源 " : "✓ 主源 ") + shortAddr(srcMain));
        if (srcBak != null && !srcBak.isEmpty()) {
            l.add((usingBackup ? "✓ 备用源 " : "切换：备用源 ") + shortAddr(srcBak));
        }
        return l;
    }

    @Override
    public int lineIndex() {
        return srcIndex;
    }

    @Override
    public void chooseLine(int index) {
        if (index >= 0 && index < srcList.size()) {
            Channel t = srcList.get(index);
            srcIndex = index;
            triedIdx.add(index);
            timeoutTries = 0;
            play(t, true);
            showOsd(t);
            return;
        }
        // 排在线路后面的两项是数据源
        int p = index - srcList.size();
        if (p == 0 && usingBackup) {
            usingBackup = false;
            loadPlaylist(srcMain, srcBak, false);
        } else if (p == 1 && srcBak != null && !srcBak.isEmpty() && !usingBackup) {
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
        if (decoderMode == 7) {
            engine = 2;                                            // IJK
        } else if (decoderMode == 8) {
            engine = 3;                                            // WebView
        } else {
            engine = (decoderMode == 2 || decoderMode == 3) ? 1 : 0;  // 原生 / 内置走系统播放器
        }
        softDecode = (decoderMode == 0 || decoderMode == 6);      // 软解、兼容：优先软解
        autoFallback = decoderMode == 4;                          // 只有「智能」会自动降级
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
        l.add("IJK（最抗断）");
        l.add("网页（官网直播页·最稳）");
        return l;
    }

    /** 这一路视频真正在跑的引擎：网页档碰到没有官网直播页的台（卫视/地方台）
     *  会被 webToSmart 临时改走 Exo → 系统 → IJK，此时 engine 字段还停在 3，不能直接拿来显示 */
    private int effEngine() {
        if (engine == 3 && webToSmart) {
            return autoLevel >= 2 ? 2 : (autoLevel == 1 ? 1 : 0);
        }
        return engine;
    }

    /** 这一路视频实际在跑的引擎名，左下角源标记第二行和菜单里的「在用」都用它 */
    private String engineNowLabel() {
        switch (effEngine()) {
            case 1:
                return "系统";
            case 2:
                return "IJK";
            case 3:
                return "网页";
            default:
                return softDecode ? "Exo软解" : "Exo硬解";
        }
    }

    /** 设置项按档位对应的引擎名，用来判断「在用」跟设置是否一致 */
    private String decoderSetLabel() {
        switch (decoderMode) {
            case 0:
                return "Exo软解";
            case 2:
            case 3:
                return "系统";
            case 6:
                return "Exo软解";
            case 7:
                return "IJK";
            case 8:
                return "网页";
            case 4:
            case 5:
                return "Exo硬解";   // 智能/自动都从 ExoPlayer 硬解起步
            default:
                return "Exo硬解";
        }
    }

    @Override
    public String engineNowName() {
        // 设置项是「希望用哪档」，这里给的是这一路视频实际在跑的引擎。
        // 智能/自动会往下退（Exo → 系统 → IJK），网页档放不出来也会临时改走这条链，
        // 两者不一致时才把「在用」写出来，一致就不重复占地方。
        String now = useOfficial ? "网页" : engineNowLabel();
        return now.equals(decoderSetLabel()) ? "" : now;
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
        autoLevel = 0;
        webToSmart = false;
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
            stopIjk();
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
        gs.add(FAV);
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
     * 给全部频道编台号：按分组栏的顺序（收藏以后、央视、卫视……），
     * 组内按清单里的先后，从 1 连续往下排，一个体系排到底，不分组各排一套。
     * 隐藏的分组不占号；同名台只占一个号（和列表里只留一行口径一致）。
     */
    private void assignNumbers() {
        // 一个体系从头排到尾：先按分组栏的顺序，每组内部按清单先后，
        // 组内同名台（同一台写了几条地址）共用一个号，所以组里一定是 1、2、3… 往上走的
        java.util.HashMap<String, Integer> noOf = new java.util.HashMap<>();
        List<String> order = new ArrayList<>();
        for (Channel c : all) {
            if (c.group != null && !c.group.isEmpty()
                    && !hiddenGroups.contains(c.group) && !order.contains(c.group)) {
                order.add(c.group);
            }
        }
        int n = 0;
        nameNo.clear();
        for (String g : order) {
            for (Channel c : all) {
                if (c.name == null || !g.equals(c.group)) {
                    continue;
                }
                String key = g + "\u0001" + c.name;
                if (!noOf.containsKey(key)) {
                    noOf.put(key, ++n);
                }
                if (!nameNo.containsKey(c.name)) {
                    nameNo.put(c.name, noOf.get(key));
                }
            }
        }
        for (Channel c : all) {
            if (c.name == null) {
                continue;
            }
            boolean ungrouped = c.group == null || c.group.isEmpty();
            boolean hidden = c.group != null && hiddenGroups.contains(c.group);
            String key = (c.group == null ? "" : c.group) + "\u0001" + c.name;
            if (ungrouped && !hidden && !noOf.containsKey(key)) {
                noOf.put(key, ++n);   // 没分组的零散台排在最后
                if (!nameNo.containsKey(c.name)) {
                    nameNo.put(c.name, n);
                }
            }
        }
        for (Channel c : all) {
            Integer v = c.name == null ? null
                    : noOf.get((c.group == null ? "" : c.group) + "\u0001" + c.name);
            if (v == null && c.name != null) {
                v = nameNo.get(c.name);   // 本组没编上号（比如收藏视图里的），按名字找
            }
            c.no = v == null ? 0 : v;
        }
    }

    /** 收藏 / 取消收藏某个台（同名台算一个，跨分组通用） */
    private void toggleFav(String name) {
        if (name == null || name.isEmpty()) {
            return;
        }
        boolean on;
        if (!favs.remove(name)) {
            favs.add(name);
            on = true;
        } else {
            on = false;
        }
        saveFavs();
        android.util.Log.i("PLAY", (on ? "收藏 " : "取消收藏 ") + name
                + "（共 " + favs.size() + " 个）");
        if (adapter != null) {
            adapter.setFavs(favs);
        }
        refreshList();
        android.widget.Toast.makeText(this, on ? "已收藏：" + name : "已取消收藏：" + name,
                android.widget.Toast.LENGTH_SHORT).show();
    }

    private void saveFavs() {
        StringBuilder sb = new StringBuilder();
        for (String s : favs) {
            sb.append(s).append('\n');
        }
        getSharedPreferences(PREF, MODE_PRIVATE).edit()
                .putString("favs", sb.toString()).apply();
    }

    private void loadFavs() {
        favs.clear();
        String s = getSharedPreferences(PREF, MODE_PRIVATE).getString("favs", "");
        if (s != null) {
            for (String line : s.split("\n")) {
                if (!line.trim().isEmpty()) {
                    favs.add(line.trim());
                }
            }
        }
        if (adapter != null) {
            adapter.setFavs(favs);
        }
    }

    /** 按台号找频道（台号是所有分组统一排的一套号，切分组不变），找不到返回 null */
    private Channel findByNumber(int n) {
        if (n <= 0) {
            return null;
        }
        for (Channel c : all) {
            if (c.no == n) {
                return c;
            }
        }
        return null;
    }

    /**
     * 只按当前分组过滤右侧频道列表，不重建左侧分组栏
     * （分组栏一重建焦点就没了，光标在分组上移动时不能碰它）
     */
    /** 同一个分组里同名台写了几条地址 */
    private int lineCountOf(String name, String group) {
        int n = 0;
        for (Channel c : all) {
            if (name != null && name.equals(c.name)
                    && (group == null ? c.group == null : group.equals(c.group))) {
                n++;
            }
        }
        return n;
    }

    private void filterChannels() {
        assignNumbers();
        List<Channel> visible = new ArrayList<>();
        // 同一个频道名写了多条地址时，列表里只留一行（和 主流播放器 一样），
        // 那几条地址不丢，仍在 all 里，播放时按同名聚合成左右键的线路
        java.util.HashSet<String> seen = new java.util.HashSet<>();
        java.util.Map<String, Integer> pos = new java.util.HashMap<>();
        int lineTotal = 0;
        for (Channel c : all) {
            if (c.group != null && hiddenGroups.contains(c.group)) {
                continue;
            }
            boolean wanted = currentGroup == null
                    ? favs.contains(c.name)                 // 收藏视图
                    : currentGroup.equals(c.group);
            if (wanted) {
                lineTotal++;
                // 口径按偏好走：按分组时 key 带上分组，不同组的同名台各占一行
                String key;
                if (currentGroup == null) {
                    // 收藏视图里同名台只占一行：同一个台在不同分组写法不一样时
                    // （湖南卫视在「央视频」只有一条坏的中继，在「卫视」有三条直连），
                    // 留线路最多的那份，点进去才是能播的那个
                    key = String.valueOf(c.name);
                } else {
                    key = mergeAllLines
                            ? String.valueOf(c.name)
                            : c.group + "\u0001" + c.name;
                }
                if (!seen.add(key)) {
                    if (currentGroup == null) {
                        Integer pi = pos.get(key);
                        if (pi != null && lineCountOf(c.name, c.group)
                                > lineCountOf(visible.get(pi).name, visible.get(pi).group)) {
                            visible.set(pi, c);
                        }
                    }
                    continue;
                }
                pos.put(key, visible.size());
                visible.add(c);
            }
        }
        adapter.submit(visible);
        String base = (usingBak2 ? "备用源 2" : (usingBackup ? "备用源" : "主源"))
                + " · " + visible.size() + " 个频道";
        if (currentGroup == null && visible.isEmpty()) {
            base = "收藏夹是空的 · 在频道上长按 OK 就能收藏";
        }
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
    /**
     * 条目里除了字之外占掉的宽度（dp）：
     * logo 44 + 文字左边距 10 + 条目左右内边距 16
     * + 侧栏内边距 20 + 分隔线 1 + 列表左边距 4 + 列表右边距 12 + 右侧滚动条 14
     * + 收起余量 8
     */
    static final int CHROME_DP = 44 + 10 + 16 + 20 + 1 + 4 + 12 + 14 + 8;

    private void fitSidebarWidth() {
        if (sidebar == null || groupView == null || adapter == null || listView == null) {
            return;
        }
        float dm = getResources().getDisplayMetrics().density;
        float sd = getResources().getDisplayMetrics().scaledDensity;
        android.graphics.Paint p = new android.graphics.Paint(android.graphics.Paint.ANTI_ALIAS_FLAG);

        // 台号列按最长的号量（现在是 1..几百），别用固定 42dp 白占地方
        android.graphics.Paint pn = new android.graphics.Paint(android.graphics.Paint.ANTI_ALIAS_FLAG);
        pn.setTextSize(18f * sd);
        pn.setTypeface(android.graphics.Typeface.MONOSPACE);
        float noMax = pn.measureText("8888");
        int noCol = (int) Math.max(noMax, 18 * dm) + (int) (6 * dm);

        // 频道名 15sp；条目里还有 台号列、logo 44dp、内边距 16dp、间隔 10dp、右侧滑块 14dp
        p.setTextSize(15f * sd);
        float nameMax = 0;
        List<Channel> data = adapter.getData();
        if (data != null) {
            for (Channel c : data) {
                nameMax = Math.max(nameMax, p.measureText(c.name == null ? "" : c.name));
            }
        }
        // 多留一点余量：字宽量出来总比实际排出来紧一点，不留就会剩个「…」
        int chW = (int) (nameMax * 1.04f + noCol + (CHROME_DP) * dm) + (int) (8 * dm);

        // 分组名 15sp，条目内边距 16dp，右侧留白 10dp
        float gMax = 0;
        for (String g : groupLabels) {
            gMax = Math.max(gMax, p.measureText(g));
        }
        int gW = (int) (gMax + 26 * dm);
        int gMin = (int) (72 * dm);
        if (gW < gMin) {
            gW = gMin;
        }

        int div = Math.max(1, (int) dm);
        int total = gW + div + chW;

        int screenW = getResources().getDisplayMetrics().widthPixels;

        adapter.setNameLines(1);
        adapter.setShowLogo(true);
        adapter.setShowNo(true);

        // 名字长的时候容易只剩「…」，上限放宽到屏幕一半多一点
        int maxW = Math.min((int) (screenW * 0.56f), (int) (620 * dm));
        int minW = Math.min((int) (262 * dm), (int) (screenW * 0.7f));
        // 窄屏（手机）上 minW 反而比 maxW 大，最终宽度是按大的那个算的，
        // 所以判断"装不装得下"要用这个真实预算，不能只看 maxW
        int budget = Math.max(maxW, minW);
        if (budget > screenW * 0.84f) {
            budget = (int) (screenW * 0.84f);
        }
        if (minW > budget) {
            minW = budget;
        }

        // 窄屏（手机/小屏盒子）先藏台标，腾出 44dp 给名字
        final boolean showLogo = screenW / dm >= 480f;
        adapter.setShowLogo(showLogo);
        final int chromeDp = showLogo ? CHROME_DP : CHROME_DP - 44;

        // 屏窄、名字长的时候光靠加宽是不够的（宽度到顶还是「CCT…」）：
        // 到顶就按缺口把频道名字号缩小，最少缩到 10.5sp，保证整名能露出来
        if (total > budget) {
            int availForName = budget - gW - div - noCol - (int) (chromeDp * dm) - (int) (8 * dm);
            if (availForName > 0 && nameMax > 0) {
                float scale = availForName / (nameMax * 1.04f);
                if (scale < 1f) {
                    float sp = Math.max(10.5f, 15f * scale);
                    adapter.setNameSp(sp);
                    p.setTextSize(sp * sd);
                    float nm2 = 0;
                    for (Channel c : data) {
                        nm2 = Math.max(nm2, p.measureText(c.name == null ? "" : c.name));
                    }
                    nameMax = nm2;
                    chW = (int) (nameMax * 1.04f + noCol + chromeDp * dm) + (int) (8 * dm);
                    total = gW + div + chW;
                }
            }
        }

        if (total > budget) {
            total = budget;
        }
        if (total < minW) {
            total = minW;
        }
        chW = total - gW - div;
        int chMin = Math.min((int) (150 * dm), budget - gW - div);
        if (chW < chMin) {
            chW = chMin;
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

        // 量得再准也可能差几像素（不同系统字体、缩放），排完再看一眼：
        // 列表真实宽度还装不下最长的名字，就按差值把侧栏补宽，补到上限为止
        final float needName = nameMax * 1.04f;
        final int needPx = (int) (needName + noCol + ((showLogo ? 44 : 0) + 10 + 16 + 14) * dm);
        final int capW = budget;
        listView.post(new Runnable() {
            @Override
            public void run() {
                int have = listView.getWidth();
                if (have <= 0 || have >= needPx) {
                    return;
                }
                int deficit = needPx - have;
                android.view.ViewGroup.LayoutParams p2 = sidebar.getLayoutParams();
                if (p2 == null) {
                    return;
                }
                int want = Math.min(p2.width + deficit + (int) (4 * dm), capW);
                if (want > p2.width) {
                    p2.width = want;
                    sidebar.setLayoutParams(p2);
                }
            }
        });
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
        l.add((mergeAllLines ? "✓ 合并同名台线路（不同分组也当一个台）" : "✕ 合并同名台线路（不同分组也当一个台）"));
        l.add((smartPick ? "✓ 自动挑线（直连优先、中继垫底）" : "✕ 自动挑线（直连优先、中继垫底）"));
        l.add((borrowGroup ? "✓ 跨组借线（本组线路全挂了，再借别组的同名台）"
                : "✕ 跨组借线（本组线路全挂了，再借别组的同名台）"));
        l.add((borrowSrc ? "✓ 跨源借线（借同一服务 txt 和备用源的同名台）"
                : "✕ 跨源借线（借同一服务 txt 和备用源的同名台）"));
        l.add((offlineVoice ? "✓ 离线语音（本机模型，盒子慢可以先关掉）"
                : "✕ 离线语音（关掉后不加载本机模型，语音键交夏杰）"));
        l.add((rememberLine ? "✓ 记忆多源（记住每个台用第几条线路、哪套官网页）" : "✕ 记忆多源（记住每个台用第几条线路、哪套官网页）"));
        l.add((timeshift ? "✓ 开启时移（确认键暂停；暂停后左右键 30 秒快退/快进，直播时左右键仍是切线路）"
                : "✕ 开启时移（确认键暂停；暂停后左右键 30 秒快退/快进，直播时左右键仍是切线路）"));
        l.add((autoBoot() ? "✓ 开机自动启动" : "✕ 开机自动启动"));
        l.add((voiceBySharjeck ? "✓ 语音识别：夏杰（云端，识别准）"
                : "✕ 语音识别：本地（离线，不联网也能用）"));
        l.add((webOfficial ? "✓ 官网直播页（网页档走央视官网，流自己重连，最稳）"
                : "✕ 官网直播页（网页档直接播线路地址）"));
        l.add((ownSrc ? "✓ 自有源（央视/卫视由 App 自己签名直连，不依赖外部网关）"
                : "✕ 自有源（关掉后严格按清单里的地址播）"));
        l.add((preSign ? "✓ 后台预签（启动后先把常用台签好，换台直接命中）"
                : "✕ 后台预签（换台时再现场签）"));
        boolean curFav = current != null && favs.contains(current.name);
        l.add(curFav ? "★ 取消收藏当前台（" + current.name + "）"
                : "☆ 收藏当前台" + (current == null ? "" : "（" + current.name + "）")
                + " · 频道列表里长按 OK 也可以");
        l.add("清除数据（恢复默认设置）");
        return l;
    }

    @Override
    public int prefIndex() {
        return -1;
    }

    @Override
    public void choosePref(int index) {
        // 「收藏当前台」这一条是动作用，不是开关：它固定排在「清除数据」前面
        if (index == prefLabels().size() - 2) {
            if (current != null) {
                toggleFav(current.name);
            }
            return;
        }
        if (index == prefLabels().size() - 1) {
            confirmClearData();
            return;
        }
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
                smartPick = !smartPick;
                if (current != null) {
                    play(current, true);
                }
                break;
            case 5:
                borrowGroup = !borrowGroup;
                break;
            case 6:
                borrowSrc = !borrowSrc;
                break;
            case 7: {
                // 排在第 8 行：小屏/手机上偏好列表只露出前几行，这一条必须一屏就能按到
                offlineVoice = !offlineVoice;
                if (!offlineVoice) {
                    // 关掉：立刻放掉本机模型，别让它继续占内存和 CPU
                    asrKeyword = false;
                    asrHighAcc = false;
                    autoMic = false;
                    MicRoute.setEnabled(false);
                    // 正听到一半关掉总闸时，标志要一起清，否则之后按语音键全被这条挡掉
                    voiceEntryActive = false;
                    voiceDone = true;
                    duckForVoice(false);
                    hideHint();
                    if (asr != null) {
                        try {
                            asr.shutdown();
                        } catch (Throwable ignored) {
                        }
                        asr = null;
                    }
                    setAsrState("离线语音已关闭");
                    showHint("离线语音已关，不再加载本机模型");
                } else {
                    asrKeyword = true;
                    asrHighAcc = true;
                    autoMic = true;
                    if (!bridgeInstalled()) {
                        showHint("离线语音需要语音麦桥，未安装时语音键不生效");
                    } else {
                        MicRoute.setEnabled(true);
                        showHint("离线语音已开，正在加载关键词模型");
                        initOfflineAsr();
                    }
                }
                break;
            }
            case 8:
                rememberLine = !rememberLine;
                if (!rememberLine) {
                    // 关掉就把记住的线路清干净，免得下次又跳回去
                    android.content.SharedPreferences sp = getSharedPreferences(PREF, MODE_PRIVATE);
                    android.content.SharedPreferences.Editor ed = sp.edit();
                    for (String k : sp.getAll().keySet()) {
                        if (k.startsWith("line_") || k.startsWith("webslot_")) {
                            ed.remove(k);
                        }
                    }
                    ed.apply();
                }
                break;
            case 9:
                timeshift = !timeshift;
                if (!timeshift) {
                    resumePlayback();
                }
                break;
            case 10: {
                boolean on = !autoBoot();
                getSharedPreferences(PREF, MODE_PRIVATE).edit()
                        .putBoolean("autoBoot", on).apply();
                // Android 10 以后开机后台拉界面必须有「显示在其他应用上层」，没有就当场引导
                if (on && !android.provider.Settings.canDrawOverlays(this)) {
                    showHint("开机自启需要「显示在其他应用上层」权限，正在打开设置");
                    try {
                        Intent ov = new Intent(
                                android.provider.Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                                android.net.Uri.parse("package:" + getPackageName()));
                        startActivity(ov);
                    } catch (Throwable t) {
                        showHint("请在系统设置里给本应用打开「显示在其他应用上层」");
                    }
                }
                break;
            }
            case 11:
                // 语音识别只用两种：夏杰（云端） / 本地（离线）
                voiceBySharjeck = !voiceBySharjeck;
                if (voiceBySharjeck) {
                    // 切夏杰：本地引擎整个退出——停录音、放模型、撤掉那条「正在准备语音引擎…」
                    voiceCmd = true;
                    autoMic = false;
                    asrKeyword = false;
                    asrHighAcc = false;
                    MicRoute.setEnabled(false);
                    hideHint();
                    if (asr != null) {
                        try {
                            asr.shutdown();
                        } catch (Throwable ignored) {
                        }
                        asr = null;
                    }
                    setAsrState("已交给夏杰");
                    showHint("语音已切到夏杰（云端识别）");
                } else {
                    voiceCmd = true;
                    autoMic = true;
                    if (!offlineVoice) {
                        showHint("先把「离线语音」那条打开，本地引擎才会加载");
                    } else if (!bridgeInstalled()) {
                        showHint("本地语音需要语音麦桥，未安装时语音键不生效");
                    } else {
                        showHint("语音已切到本地识别，正在加载模型");
                        pushBridgeState();
                    }
                    new Thread(new Runnable() {
                        @Override
                        public void run() {
                            SenseAsr.warmup(MainActivity.this);
                            runOnUiThread(new Runnable() {
                                @Override
                                public void run() {
                                    if (!localAsrNeeded()) {
                                        return;
                                    }
                                    MicRoute.setEnabled(true);
                                    initOfflineAsr();
                                }
                            });
                        }
                    }).start();
                }
                break;
            case 12:
                webOfficial = !webOfficial;
                showHint(webOfficial ? "网页档将优先走电视台官网直播页" : "网页档改为直接播线路地址");
                if (current != null && (engine == 3 || autoLevel >= 3)) {
                    play(current, true);
                }
                break;
            case 13:
                ownSrc = !ownSrc;
                showHint(ownSrc ? "自有源已开：央视/卫视先由 App 自己签名直连"
                        : "自有源已关：按清单里的地址播");
                if (current != null) {
                    // 正播着直连清单（current 是临时对象）：按台名找回清单里的真线路再重播
                    Channel base = findChannelByName(current.name);
                    play(base != null ? base : current, true);
                }
                break;
            case 14:
                preSign = !preSign;
                showHint(preSign ? "后台预签已开：启动后会把常用台先签好再切"
                        : "后台预签已关：换台时再现场签，便于对比");
                if (preSign) {
                    startPresign();
                } else {
                    clearPresignCache();
                }
                break;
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
            // 0) 现在播的是源列表第 0 条（官网直播页）：超时了就先往下走 m3u，
            //    不要在这里直接换引擎——官网页面慢是常态，m3u 往往几秒就有画面
            if (useOfficial) {
                if (tryAltOfficialPage("超时没画面")) {
                    return;   // 换另一套官网页再等一轮
                }
                useOfficial = false;
                markWebFail(true);   // 记下来：这台官网页在盒子上放不出来，下次别再先等它
                showHint("官网直播页没出画面，换到线路 1");
                play(current, true);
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
        if (!offlineVoice) {
            // 总闸关了就不该走到这儿；真走到了也只说明一句，别去碰麦克风
            showHint("离线语音已关闭，设置面板里可以打开");
            return;
        }
        // 麦克风权限必须最先查：以前离线引擎分支直接在权限检查之前 return，
        // 没授权时 Vosk 起不来，错误只写进设置页，屏幕上一点反应都没有
        if (!hasMic()) {
            android.util.Log.i("VOICEHOLD", "语音没启动：没有麦克风权限");
            requestMicIfNeeded();
            showHint("语音换台需要麦克风权限，请允许后重按语音键");
            return;
        }
        android.util.Log.i("VOICEHOLD", "语音启动：ready=" + (asr != null && asr.isReady())
                + " loading=" + (asr != null && asr.isLoading())
                + " err=" + (asr == null ? "null" : asr.getLastError()));
        // 优先走内置离线引擎，不依赖系统语音服务
        if (asr != null && asr.isReady()) {
            // 说话时先把电视声音压低：喇叭声被麦克风收进去，是识别跑偏的最大来源
            voiceDone = false;
            voiceEntryActive = true;
            voiceEntryAt = System.currentTimeMillis();
            duckForVoice(true);
            showVoiceHint("请说频道名…");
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
                syncSidebarTo(cmd.channel);
                play(cmd.channel, false);
                showSwitchCard(cmd.channel.name);
                break;
            case VoiceCommand.INDEX:
                // cmd.index 是全局台号（1 起），和数字键、列表序号一致
                Channel byNo = findByNumber(cmd.index);
                if (byNo != null) {
                    syncSidebarTo(byNo);
                    play(byNo, false);
                    showSwitchCard(byNo.name);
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
        if (hintSticky) {
            return;   // 「连接中」这种常驻提示优先，别被一句普通提示顶掉
        }
        voiceHint.setText(msg);
        voiceHint.setVisibility(View.VISIBLE);
        ui.removeCallbacks(hideHintTask);
        ui.postDelayed(hideHintTask, 3000);
    }

    /**
     * 语音专用提示：不能被「连接中」那类常驻提示吞掉，多挂 1 秒。
     * 换台/语音是最需要回应的一步，屏幕上绝不能没反应。
     */
    private void showVoiceHint(String msg) {
        voiceHint.setText(msg);
        voiceHint.setVisibility(View.VISIBLE);
        ui.removeCallbacks(hideHintTask);
        ui.postDelayed(hideHintTask, 4000);
    }

    /** 常驻提示：一直挂着，直到调用方自己收掉（网页档"连接中"就用这个） */
    private boolean hintSticky;

    private void showHintSticky(String msg) {
        hintSticky = true;
        voiceHint.setText(msg);
        voiceHint.setVisibility(View.VISIBLE);
        ui.removeCallbacks(hideHintTask);
    }

    private void hideHintSticky() {
        // 每个引擎的「真出第一帧」都会走到这里，顺手把左下角那行源标记刷新出来。
        // 放在 hintSticky 的判断之前：后台静默重连成功后并没有挂过 sticky 提示，
        // 但源可能已经换了一条，这行字得跟着变
        if (firstFrameShown) {
            updateSrcTag();
        }
        if (!hintSticky) {
            return;
        }
        hintSticky = false;
        ui.removeCallbacks(hideHintTask);
        voiceHint.setVisibility(View.GONE);
    }

    /**
     * 这个台现在该开哪套官网页。
     * 首选央视频（「我的電視·一」里叫乙，实测能播），它不行才换央视网（甲）。
     */
    private String pickPage(String name) {
        String u = pageUrlAt(name, webPageSlot);
        if (u != null) {
            return u;
        }
        return WebSource.pageFor(name);
    }

    /**
     * 官网页播不出来时，先别急着掉到 m3u：央视每台都挂着两套官网页，
     * 换另一套再试一次（用户说的「甲看不了、乙可以」就是这个）。
     * 换过了还不行才按原来的阶梯往下走。
     */
    private boolean tryAltOfficialPage(String why) {
        if (current == null || !useOfficial || webAltUsed) {
            return false;
        }
        String alt = WebSource.altPageFor(current.name);
        if (alt == null) {
            return false;
        }
        webAltUsed = true;
        webPageSlot = 1;   // 换到备选那套；左右键之后可以从这里继续往下翻
        webPageFailed = false;
        webPageFailedFor = null;
        webPlaying = false;
        firstFrameShown = false;
        android.util.Log.i("PLAY", "官网这套不行（" + why + "），换另一套官网页：" + alt);
        showHint("官网页这套播不了，换官网另一套…");
        play(current, true);
        return true;
    }

    /**
     * 左下角常驻一行：当前这条画面是哪条源给的。
     * 编号和自动降级顺序一致 —— 0 = 官网直播页，1..N = 源里的 m3u。
     */
    /** 这行提示为“换台成功 / 换源成功”服务：记下台名+源，两者都没变就不再重复弹 */
    private String srcTagShownKey = null;

    private void updateSrcTag() {
        if (srcTag == null) {
            return;
        }
        if (!firstFrameShown) {
            srcTag.setVisibility(View.GONE);
            return;
        }
        int total = srcList == null ? 0 : srcList.size();
        String text;
        if (useOfficial) {
            int pages = pageCount(current == null ? null : current.name);
            text = pages > 1 ? "当前：官网网页 " + (webPageSlot + 1) + "/" + pages : "当前：官网网页";
        } else if (current != null && current.ysp) {
            // 自有源：清单里那几条线路的地址已被本机签出的 127.0.0.1 顶掉，
            // 这里必须单独标出来，否则看不出到底是路由那两条还是 App 自己在出流
            text = "当前：自有源（本机签出）";
        } else if (total > 1) {
            text = "当前：直播源 " + (srcIndex + 1) + "/" + total;
        } else {
            text = "当前：直播源";
        }
        // 第二行带上当前实际在跑的解码引擎，源和后端解码能一眼对上。
        // 官网直播页是在 WebView 里自己解的码，跟「解码器」设置无关，这里得据实写“网页”，
        // 否则设置项还停在“自动/智能”时会出现「官网网页 + Exo硬解」这种自相矛盾的组合。
        text = text + "\n解码：" + (useOfficial ? "网页" : engineNowLabel());
        srcTag.setText(text);
        // 提示时机：新台出画一次；同一台里「真的换了源」（路由 ↔ 自有源、换线路、
        // 官网网页算法页）也提示一次。同一源的重连、换台没出画前的重试、菜单收起回屏，
        // 这些都不弹，免得画面一直在闪字
        String curName = current == null ? null : current.name;
        String srcKey = (useOfficial ? "web" + webPageSlot
                : (current != null && current.ysp) ? "ysp" : "m3u" + srcIndex);
        String key = curName + "|" + srcKey;
        if (curName == null || key.equals(srcTagShownKey)) {
            android.util.Log.i("PLAY", "源标记：" + text + "（源没变，不提示）");
            return;
        }
        srcTagShownKey = key;
        // 显示几秒就自动淡出，别一直压在画面上挡台标水印；换台/换源成功后才重新提示一次
        srcTag.animate().cancel();
        srcTag.setAlpha(0.88f);
        srcTag.setVisibility(View.VISIBLE);
        ui.removeCallbacks(hideSrcTagTask);
        ui.postDelayed(hideSrcTagTask, SRC_TAG_MS);
        android.util.Log.i("PLAY", "源标记：" + text);
    }

    /**
     * 这台频道的官网页失败过几次。持久化记着：换台、重启 App 都不会忘。
     * 用它来决定「下次还要不要先播官网页」，以及官网页在盒子上是不是根本放不出来。
     */
    /**
     * 记住这个台能播的官网页是第几套（设置页有独立开关，默认开）。
     * 只记「哪一套能出画面」，不改 webFailCount：那个管的是"这台官网页整体还要不要试"。
     */
    private void rememberWebSlot() {
        if (!webSlotMem || current == null || current.name == null || !useOfficial) {
            return;
        }
        getSharedPreferences(PREF, MODE_PRIVATE).edit()
                .putInt("webslot_" + current.name, webPageSlot).apply();
        if (webPageSlot > 0) {
            android.util.Log.i("PLAY", "记住 " + current.name + " 的官网页 → 第 "
                    + (webPageSlot + 1) + " 套");
        }
    }

    private int webFailCount(String name) {
        if (name == null) {
            return 0;
        }
        return getSharedPreferences(PREF, MODE_PRIVATE).getInt("webfail_" + name, 0);
    }

    /** 官网页失败后的冷静期：这段时间内换台不再先开官网页，省得每回都对着黑屏等 */
    private static final long WEBFAIL_COOL_MS = 10 * 60 * 1000L;

    /**
     * 这台官网页是不是还在冷静期里（失败过、且离上次失败不到 10 分钟）。
     * 时间到了自动失效：重启也不用清，坏台只是每 10 分钟再试一次。
     */
    private boolean webFailCooling(String name) {
        if (name == null) {
            return false;
        }
        SharedPreferences sp = getSharedPreferences(PREF, MODE_PRIVATE);
        if (sp.getInt("webfail_" + name, 0) < 1) {
            return false;
        }
        long ts = sp.getLong("webfailts_" + name, 0L);
        if (ts <= 0L) {
            return false;   // 老版本只记了次数、没记时间：当成早已过期，重新试一次
        }
        return System.currentTimeMillis() - ts < WEBFAIL_COOL_MS;
    }

    /** 距离上次失败几分钟，只给日志用 */
    private long webFailMinutes(String name) {
        long ts = getSharedPreferences(PREF, MODE_PRIVATE).getLong("webfailts_" + name, 0L);
        if (ts <= 0L) {
            return 0;
        }
        return Math.max(0, (System.currentTimeMillis() - ts) / 60000L);
    }

    /**
     * 台标核对：官网页出画面后，看它自己标的台名是不是我们要的那个台。
     * 央视频遇到无效频道号会退回首页，首页的推荐位照样在播（多数时候是央视一套），
     * 时间轴在走、readyState=4，只看"有没有画面"根本发现不了播错了台。
     * 规则刻意宽松：页面没标台名就不判，标了且明确是别的台才切走。
     */
    private void judgeWebIdentity(String ident) {
        if (!webPageMode || current == null || current.name == null || ident == null) {
            return;
        }
        String name = current.name.replace(" ", "").replace("　", "");

        // 0) 先核对页面地址里的频道号。央视频把无效频道号退回首页时，pid 会丢或换成别台的，
        //    这比 DOM 里找台名更早、更硬，也不依赖各家页面的结构
        String url = ident;
        String title = "";
        String[] seg = ident.split(" \\|\\| ", 4);
        if (seg.length >= 2) {
            url = seg[0];
            title = seg[1];
        }
        if (url.contains("yangshipin.cn")) {
            String gotPid = null;
            int pd = url.indexOf("pid=");
            if (pd >= 0) {
                int pe = pd + 4;
                while (pe < url.length() && Character.isDigit(url.charAt(pe))) {
                    pe++;
                }
                if (pe > pd + 4) {
                    gotPid = url.substring(pd + 4, pe);
                }
            }
            String wantPage = WebSource.pageFor(current.name);
            String wantPid = null;
            if (wantPage != null && wantPage.contains("yangshipin.cn") && wantPage.contains("pid=")) {
                wantPid = wantPage.substring(wantPage.indexOf("pid=") + 4);
                int amp = wantPid.indexOf('&');
                if (amp > 0) {
                    wantPid = wantPid.substring(0, amp);
                }
            }
            if (wantPid != null && !wantPid.equals(gotPid)) {
                bailWebPage("官网页面跳到了别的频道（pid "
                        + (gotPid == null ? "丢失" : gotPid) + "，应为 " + wantPid + "）");
                return;
            }
        }

        String label = "";
        int k = ident.indexOf("NAME:");
        if (k >= 0) {
            int e = ident.indexOf(" || ", k);
            label = e > k ? ident.substring(k + 5, e) : ident.substring(k + 5);
        }
        if (label.trim().isEmpty()) {
            // 页面没单独标台名时，退一步看 <title>：央视网那套的标题里就带「CCTV-3 综艺」
            label = title;
        }
        if (label.trim().isEmpty()) {
            return;   // 什么标识都没有，无从核对，别误杀
        }
        boolean cctv = name.toUpperCase().contains("CCTV");
        int wantNum = -1;
        String wantPrefix = null;
        if (cctv) {
            java.util.regex.Matcher m = java.util.regex.Pattern
                    .compile("CCTV[\\s\\-_]*?(\\d{1,2})").matcher(name.toUpperCase());
            if (m.find()) {
                wantNum = Integer.parseInt(m.group(1));
            }
        } else if (name.length() >= 2) {
            wantPrefix = name.substring(0, 2);
        }
        boolean matched = false;
        String other = null;
        for (String part : label.split("/")) {
            String p = part.trim();
            if (p.isEmpty()) {
                continue;
            }
            String up = p.toUpperCase();
            if (cctv && wantNum > 0) {
                java.util.regex.Matcher m = java.util.regex.Pattern
                        .compile("CCTV[\\s\\-_]*?(\\d{1,2})").matcher(up);
                if (m.find()) {
                    if (Integer.parseInt(m.group(1)) == wantNum) {
                        matched = true;
                    } else if (other == null) {
                        other = p;
                    }
                }
            } else if (wantPrefix != null && up.contains("卫视")) {
                if (up.contains(wantPrefix.toUpperCase())) {
                    matched = true;
                } else if (other == null) {
                    other = p;
                }
            }
        }
        if (matched || other == null) {
            return;
        }
        bailWebPage("官网页面播的是 " + other + "，不是 " + current.name);
    }

    /** 官网页确认播错台：记一次失败、退回本地线路，并提示原因 */
    private void bailWebPage(String why) {
        if (current == null) {
            return;
        }
        android.util.Log.i("PLAY", "官网页台标不符：" + current.name + " → " + why + " → 换线路");
        showHint(why + "，换线路");
        webPageMode = false;
        webPageFailed = true;
        webPageFailedFor = current.name;
        markWebFail(true);
        useOfficial = false;
        play(current, true);
    }

    private void markWebFail(boolean bad) {        if (current == null || current.name == null) {
            return;
        }
        android.content.SharedPreferences sp = getSharedPreferences(PREF, MODE_PRIVATE);
        int n = sp.getInt("webfail_" + current.name, 0);
        n = bad ? Math.min(n + 1, 5) : 0;
        SharedPreferences.Editor e = sp.edit().putInt("webfail_" + current.name, n);
        if (bad) {
            // 记时间点：冷静期按「离上次失败多久」算，时间一到自动重试
            e.putLong("webfailts_" + current.name, System.currentTimeMillis());
        } else {
            e.remove("webfailts_" + current.name);
        }
        e.apply();
        android.util.Log.i("PLAY", "官网页" + (bad ? "失败记一次" : "成功，计数清零")
                + " " + current.name + " = " + n);
    }

    /* ---------------- 按键 ---------------- */

    /**
     * 这台盒子（ZTE W152D）的遥控器没有独立的语音键码：
     * 实测按住语音键，系统层收到的是 KEYCODE_DPAD_CENTER 加持续递增的 repeatCount
     * （deviceId=4 / source=0x301，就是遥控器本身），而盒子自带的语音服务
     * （XIRI_driver 的 com.zte.eventreceiver.IEventReceiver）根本没起来，
     * 所以谁来都叫不出语音。
     * 于是由 App 自己接管：播放界面上按住「确定」超过约 150ms 就当语音键用。
     * 只拦播放界面，频道列表/设置菜单里的长按连点不受影响。
     */
    private boolean voiceHoldFired = false;
    /** 语音键这一轮是不是还按着：这类遥控器会一路连发，只认第一下 */
    private boolean voiceKeyHeld = false;
    /** 按住「确定」多久算语音键：250ms。太短会把正常短按吃掉 */
    private static final long VOICE_HOLD_MS = 250;

    private final Runnable voiceHoldTask = new Runnable() {
        @Override
        public void run() {
            if (!canTakeVoiceHold()) {
                return;
            }
            voiceHoldFired = true;
            android.util.Log.i("VOICEHOLD", "按住确定 " + VOICE_HOLD_MS + "ms → 触发语音");
            startVoiceEntry();
        }
    };

    /**
     * 所有语音入口（语音键 2054、长按确定、界面语音按钮、系统助手广播）都从这里进。
     *
     * 优先级：本地整句识别（SenseVoice）→ 借夏杰转文字 → 本地 KWS。
     * 本地整句识别最稳，因为不依赖夏杰的语义判断，也不用联网；模型没装时才退到夏杰。
     */
    private boolean voiceEntryActive = false;
    /** 上一次语音开始的时间。卡住超过 20 秒就强制复位，否则按语音键永远没反应 */
    private long voiceEntryAt = 0L;

    private void startVoiceEntry() {
        if (voiceEntryActive && System.currentTimeMillis() - voiceEntryAt > 20000L) {
            android.util.Log.i("VOICEHOLD", "上一次语音超过 20 秒没结果，强制复位");
            voiceEntryActive = false;
            duckForVoice(false);
            hideHint();
        }
        if (voiceEntryActive || SenseAsr.isRunning()) {
            android.util.Log.i("VOICEHOLD", "语音还在进行中，忽略这次按键");
            return;
        }
        // 离线引擎总闸关了：本机模型不加载，语音键要么交夏杰、要么直接说明已关闭
        if (!offlineVoice) {
            if (voiceCmd && sharjeckUsable()) {
                startRemoteVoice();
            } else {
                showHint("离线语音已关闭，设置面板里可以打开");
            }
            return;
        }
        android.util.Log.i("VOICEHOLD", "入口：offline=" + offlineVoice + " keyword=" + asrKeyword
                + " asrReady=" + (asr != null && asr.isReady())
                + " sense=" + SenseAsr.installed(this) + " bridge=" + bridgeInstalled()
                + " 夏杰可用=" + sharjeckUsable());
        // 关键词模式优先：v17.1 用的就是这套 5MB 关键词模型，
        // 不是把话转成文字再猜，而是直接拿声音去撞台名词表，喊台名几乎不会错
        if (asrKeyword && asr != null && asr.isReady()) {
            voiceEntryActive = true;
            voiceEntryAt = System.currentTimeMillis();
            voiceDone = false;
            duckForVoice(true);
            // 关键词模式原来只靠引擎回调出字，引擎一旦没起来屏幕上就是一片空白，
            // 所以入口自己先把话说出来
            showVoiceHint("请说频道名…");
            asr.listen();
            ui.removeCallbacks(unduckTask);
            ui.postDelayed(unduckTask, 15000);
            return;
        }
        if (asrKeyword && asr != null && asr.isLoading()) {
            showVoiceHint("语音引擎准备中，再等几秒按一次");
            return;
        }
        if (SenseAsr.installed(this)) {
            voiceEntryActive = true;
            voiceEntryAt = System.currentTimeMillis();
            showVoiceHint("请说频道名…");
            android.util.Log.i("SENSE", "走本地整句识别");
            SenseAsr.start(this, new SenseAsr.Callback() {
                @Override
                public void onText(final String text) {
                    runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            voiceEntryActive = false;
                            if (text == null) {
                                showHint("没听清，再说一次");
                                return;
                            }
                            switchByVoiceText(text);
                        }
                    });
                }
            });
            return;
        }
        android.util.Log.i("SENSE", "没装模型，退回借夏杰转文字");
        startRemoteVoice();
    }

    /**
     * 走夏杰的识别能力拿文本，再自己匹配台名。
     * 识别不出来就退回本地 KWS 引擎，两头都堵也不至于没反应。
     */
    private void startRemoteVoice() {
        showVoiceHint("请说频道名…");
        SharjeckAsr.start(this, new SharjeckAsr.Callback() {
            @Override
            public void onText(final String text) {
                runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        if (text == null) {
                            android.util.Log.i("VOICEHOLD", "夏杰没转出文字，回退本地识别");
                            startVoice();
                            return;
                        }
                        android.util.Log.i("VOICEHOLD", "夏杰转文字=" + text);
                        switchByVoiceText(text);
                    }
                });
            }
        });
    }

    /** 把识别出来的一句话当台名去匹配，找不到再逐步放宽 */
    private void switchByVoiceText(String raw) {
        String text = raw == null ? "" : raw.trim();
        // 识别结果常带句号、逗号、空格，先清掉
        text = text.replaceAll("[\\s。，、！？,.!?；;：:]", "");
        if (text.isEmpty()) {
            showHint("没听清，再说一次");
            return;
        }
        if (all == null || all.isEmpty()) {
            pendingName = text;
            return;
        }
        Channel c = findByName(all, text);
        if (c != null) {
            // 先把侧栏同步到这个台，再按正常换台的姿势播（底部出频道条）
            syncSidebarTo(c);
            play(c, false);
            return;
        }
        showHint("没找到频道：" + text);
    }

    /**
     * 语音点台后把左侧栏挪到那个台所在的分组，并把列表滚到位。
     * 不这么做的话，列表还停在老分组的频道上，随后的上下键会按老索引算，
     * 一按就跳到离当前台很远的台。
     */
    private void syncSidebarTo(Channel c) {
        if (c == null || adapter == null) {
            return;
        }
        String g = (c.group == null || c.group.isEmpty()) ? null : c.group;
        if (g != null && !g.equals(currentGroup)) {
            currentGroup = g;
            if (groupAdapter != null) {
                for (int i = 0; i < groupAdapter.getItemCount(); i++) {
                    if (g.equals(groupAdapter.groupAt(i))) {
                        groupAdapter.select(i);
                        break;
                    }
                }
            }
            filterChannels();
            android.util.Log.i("PLAY", "语音换台同步分组 → " + g
                    + "（" + adapter.getData().size() + " 台）");
        }
        List<Channel> data = adapter.getData();
        int idx = data.indexOf(c);
        if (idx < 0 && c.name != null) {
            for (int i = 0; i < data.size(); i++) {
                if (c.name.equals(data.get(i).name)) {
                    idx = i;
                    break;
                }
            }
        }
        adapter.setPlaying(c);
        if (idx >= 0) {
            listView.scrollToPosition(idx);
        }
    }

    private boolean canTakeVoiceHold() {
        // 偏好里关掉「语音换台」就彻底不接管语音键，让它留给别的应用
        if (!voiceCmd) {
            return false;
        }
        // 夏杰语音在且已对接时，语音键整个让给它：
        // 它是云端识别，比内置模型准；而且两边同时抢麦会互相干扰、屏幕上还会弹两个提示。
        if (voiceBySharjeck && sharjeckUsable()) {
            return false;
        }
        // 菜单开着、或者正在搜索框里打字时不接管；其它时候（包括频道列表开着）都算语音键
        if (menu != null && menu.isShowing()) {
            return false;
        }
        if (searchBox != null && searchBox.hasFocus()) {
            return false;
        }
        return true;
    }

        /** 夏杰语音（com.peasun.aispeech）是否装了且对接服务在，用作语音键归属判断 */
    private boolean sharjeckUsable() {
        if (sharjeckOk != null) {
            return sharjeckOk;
        }
        boolean ok = false;
        try {
            getPackageManager().getServiceInfo(
                    new android.content.ComponentName("com.peasun.aispeech",
                            "com.peasun.aispeech.aiopen.AIOpenService"), 0);
            ok = true;
        } catch (Throwable ignored) {
        }
        sharjeckOk = ok;
        android.util.Log.i("VOICEHOLD", "夏杰可用=" + ok);
        return ok;
    }

    private Boolean sharjeckOk = null;

    /** 语音麦桥（包名 com.peasun.aispeechgl）是否已安装 */
    private Boolean bridgeOk = null;

    /** 语音键是不是整个交给夏杰了：交给夏杰时本地引擎（含关键词引擎）一律不起 */
    private boolean sharjeckHandlesVoice() {
        if (asrKeyword) {
            return false;
        }
        return voiceCmd && voiceBySharjeck && sharjeckUsable();
    }

    /** 本机离线识别到底还要不要：语音键交给夏杰且夏杰可用时就不需要 */
    private boolean localAsrNeeded() {
        return !sharjeckHandlesVoice();
    }

    private boolean bridgeInstalled() {
        if (bridgeOk != null) {
            return bridgeOk;
        }
        boolean ok = false;
        try {
            getPackageManager().getPackageInfo("com.peasun.aispeechgl", 0);
            ok = true;
        } catch (Throwable ignored) {
        }
        bridgeOk = ok;
        return ok;
    }

    /** 把「语音麦桥」总开关状态推给它，让它停用/启用转发 */
    private void pushBridgeState() {
        if (!bridgeInstalled()) {
            return;
        }
        try {
            Intent b = new Intent();
            // 显式点名拉起桥进程：广播在桥没运行时收不到，这条一定能到
            b.setClassName("com.peasun.aispeechgl",
                    "com.peasun.aispeech.aimic.AIMicService");
            b.putExtra("bridge_enabled", voiceBridge);
            try {
                startService(b);
            } catch (Throwable t) {
                if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.O) {
                    startForegroundService(b);
                } else {
                    throw t;
                }
            }
            android.util.Log.i("VOICEHOLD", "推送语音麦桥开关 on=" + voiceBridge);
        } catch (Throwable t) {
            android.util.Log.i("VOICEHOLD", "推送语音麦桥开关失败：" + t);
        }
    }

    /**
     * 遥控器「语音键」的真实 keyCode：
     * 盒子原装遥控器实测是 2054；
     * 电脑上插 USB 接收器的蓝牙/2.4G 遥控器（罗技款那类）在安卓侧送来的是 KEYCODE_F5。
     */
    private static final int[] VOICE_KEYCODES = {2054, KeyEvent.KEYCODE_F5};

    private static boolean isVoiceKeyCode(int code) {
        for (int c : VOICE_KEYCODES) {
            if (c == code) {
                return true;
            }
        }
        return false;
    }

    private boolean handleVoiceHoldKey(KeyEvent event) {
        int code = event.getKeyCode();
        // 语音键：按下就开录，抬起收工
        if (isVoiceKeyCode(code)) {
            if (event.getAction() == KeyEvent.ACTION_DOWN) {
                // 这类遥控器按住会一路连发（第一条 repeat 就可能不是 0），
                // 所以只认「这一轮按下的第一下」，后面的连发全忽略
                if (voiceKeyHeld) {
                    return true;
                }
                voiceKeyHeld = true;
                android.util.Log.i("VOICEHOLD", "语音键(" + code + ") 按下 repeat=" + event.getRepeatCount()
                        + " 可进入=" + canTakeVoiceHold());
                if (canTakeVoiceHold()) {
                    startVoiceEntry();
                }
                return true;
            }
            if (event.getAction() == KeyEvent.ACTION_UP) {
                if (voiceKeyHeld) {
                    android.util.Log.i("VOICEHOLD", "语音键(" + code + ") 抬起");
                }
                voiceKeyHeld = false;
                return true;
            }
            return false;
        }
        if (code != KeyEvent.KEYCODE_DPAD_CENTER && code != KeyEvent.KEYCODE_ENTER) {
            return false;
        }
        if (event.getAction() == KeyEvent.ACTION_UP) {
            ui.removeCallbacks(voiceHoldTask);
            boolean fired = voiceHoldFired;
            voiceHoldFired = false;
            return fired;
        }
        if (event.getAction() != KeyEvent.ACTION_DOWN) {
            return false;
        }
        if (event.getRepeatCount() == 0) {
            // 按下先不打，等 250ms：没松手才是语音键，松了就按普通「确定」处理
            ui.removeCallbacks(voiceHoldTask);
            if (canTakeVoiceHold()) {
                ui.postDelayed(voiceHoldTask, VOICE_HOLD_MS);
            }
            return false;
        }
        // 有的遥控器不发长按定时、只连续发 repeat，这里再兜一道：
        // 连发到第 3 次（约 150ms）就认定是语音键
        if (event.getRepeatCount() >= 3 && canTakeVoiceHold()) {
            ui.removeCallbacks(voiceHoldTask);
            if (!voiceHoldFired) {
                voiceHoldFired = true;
                android.util.Log.i("VOICEHOLD", "长按连发 repeat=" + event.getRepeatCount() + " → 触发语音");
                startVoice();
            }
            return true;
        }
        // 已经在长按状态：语音已经叫起来了就把连发全吞掉，别让列表跟着乱跳
        return voiceHoldFired;
    }

    /**
     * 所有按键进 Activity 前先记一笔：电视盒子的语音键经常在系统层就被别人吃掉，
     * 有这行日志就能确定“按键到底有没有到 App”，排查遥控器问题全靠它
     */
    @Override
    public boolean dispatchKeyEvent(KeyEvent event) {
        try {
            android.util.Log.i("KEYIN", KeyEvent.keyCodeToString(event.getKeyCode())
                    + " action=" + event.getAction() + " repeat=" + event.getRepeatCount()
                    + " scan=" + event.getScanCode() + " src=" + event.getSource());
        } catch (Throwable ignored) {
        }
        if (handleVoiceHoldKey(event)) {
            return true;
        }
        return super.dispatchKeyEvent(event);
    }

    /**
     * 侧栏里按住上下键的连走。
     * 实测这台盒子的遥控器按住时，系统每 160ms 左右补一次「按下-抬起」（抬起 1~2ms 就到），
     * 所以每次按下都往前走一格就够了；万一某个方向只有一下、后面又不动，再用定时器补。
     * 定时器只在「按下之后 260ms 还没来下一发」时才接管，防止和按键叠成两倍速。
     */
    private int navStep = 0;
    private long navLastDownAt = 0;
    private static final long NAV_TAP_GAP = 800;
    private static final int NAV_REPEAT_MS = 200;
    private static final int NAV_FILL_DELAY = 260;
    private static final long NAV_STOP_MS = 320;
    private final Runnable navRepeat = new Runnable() {
        @Override
        public void run() {
            if (navStep == 0) {
                return;
            }
            if (!focusInNavZone()) {   // 焦点跑到顶栏去了，立刻停手
                navStep = 0;
                return;
            }
            doSidebarStep(navStep);
            ui.postDelayed(this, NAV_REPEAT_MS);
        }
    };
    /** 焦点离开列表/分组栏时把连走的定时器全停掉 */
    private void stopNav() {
        navStep = 0;
        rawDir = 0;
        ui.removeCallbacks(navRepeat);
        ui.removeCallbacks(navStop);
    }

    private final Runnable navStop = new Runnable() {
        @Override
        public void run() {
            navStep = 0;
            ui.removeCallbacks(navRepeat);
        }
    };

    /* ---------------- 遥控器长按直读 ---------------- */

    /**
     * 盒子的系统把遥控器的长按压成一次瞬时点击（按住 4 秒，App 只收到 30~60ms 的按下+抬起），
     * 所以靠按键事件永远分不出「点一下」和「按住」。这里直接读输入设备节点：
     * 收到 KEY_DOWN(108)/KEY_UP(103) 的按下值就开始计时，按住超过 360ms 就当长按，
     * 每 150ms 走一格；松开（value=0）立刻停。
     * 需要 /dev/input/event* 对 App 可读（盒子已 chmod 666，SELinux 是 Permissive）。
     */
    private int rawDir = 0;
    private long rawLastDownAt = 0;
    private final Runnable rawRepeat = new Runnable() {
        @Override
        public void run() {
            if (rawDir == 0) {
                return;
            }
            if (sidebar != null && sidebar.getVisibility() == View.VISIBLE) {
                if (!focusInNavZone()) {   // 光标在齿轮/麦克风/搜索框上时别抢方向键
                    rawDir = 0;
                    return;
                }
                doSidebarStep(rawDir);
                ui.postDelayed(this, 200);
            } else if (menu == null || !menu.isShowing()) {
                // 侧栏收起时：按住就是连着换台，换台要解码，节奏放慢一点免得卡死
                step(rawDir);
                ui.postDelayed(this, 700);
            } else {
                rawDir = 0;
            }
        }
    };

    private void startKeyWatch() {
        String[] nodes = {"/dev/input/event6", "/dev/input/event5", "/dev/input/event4"};
        for (final String node : nodes) {
            Thread t = new Thread(new Runnable() {
                @Override
                public void run() {
                    watchNode(node);
                }
            }, "watch" + node.substring(node.length() - 1));
            t.setDaemon(true);
            t.start();
        }
    }

    private void watchNode(String node) {
        java.io.FileInputStream in = null;
        try {
            in = new java.io.FileInputStream(node);
            android.util.Log.i("RAWKEY", "已打开 " + node);
            // 这台盒子是 32 位 userspace（armeabi-v7a），struct input_event 是 16 字节：
            // timeval(4+4) + type(2) + code(2) + value(4)。64 位才是 24 字节
            boolean is64 = android.os.Process.is64Bit();
            final int sz = is64 ? 24 : 16;
            final int tOff = is64 ? 16 : 8;
            final int cOff = is64 ? 18 : 10;
            final int vOff = is64 ? 20 : 12;
            byte[] buf = new byte[sz];
            while (true) {
                int n = in.read(buf);
                if (n <= 0) {
                    android.util.Log.w("RAWKEY", node + " read 返回 " + n);
                    break;
                }
                if (n < sz) {
                    continue;
                }
                int type = (buf[tOff] & 0xff) | (buf[tOff + 1] & 0xff) << 8;
                if (type != 1) {          // 只要 EV_KEY
                    continue;
                }
                int code = (buf[cOff] & 0xff) | (buf[cOff + 1] & 0xff) << 8;
                int value = (buf[vOff] & 0xff) | (buf[vOff + 1] & 0xff) << 8
                        | (buf[vOff + 2] & 0xff) << 16 | (buf[vOff + 3] & 0xff) << 24;
                if (code != 108 && code != 103) {
                    continue;
                }
                android.util.Log.i("RAWKEY", node + " code=" + code + " value=" + value);
                if (value == 1) {
                    onRawPress(code == 108 ? 1 : -1);
                } else if (value == 0) {
                    onRawRelease();
                }
            }
        } catch (Throwable e) {
            android.util.Log.w("RAWKEY", "读不了 " + node + "：" + e);
        } finally {
            try {
                if (in != null) {
                    in.close();
                }
            } catch (Throwable ignored) {
            }
        }
    }

    private void onRawPress(final int dir) {
        long now = android.os.SystemClock.uptimeMillis();
        if (now - rawLastDownAt < 60) {       // 同一个键可能被多个节点重复报，去个重
            return;
        }
        rawLastDownAt = now;
        rawDir = dir;
        ui.removeCallbacks(rawRepeat);
        ui.postDelayed(rawRepeat, 360);
        android.util.Log.i("RAWKEY", "按下 " + (dir > 0 ? "下" : "上"));
    }

    private void onRawRelease() {
        if (rawDir != 0) {
            android.util.Log.i("RAWKEY", "抬起");
        }
        rawDir = 0;
        ui.removeCallbacks(rawRepeat);
    }

    /** 光标现在在不在「分组栏 / 频道列表」这一块（在设置齿轮、麦克风、搜索框上就不算，别抢人家的方向键） */
    private boolean focusInNavZone() {
        return (groupView != null && groupView.hasFocus())
                || (listView != null && listView.hasFocus());
    }

    /** 侧栏里上下走一格（到头回绕）：光标在分组栏就走分组，在频道列表就走频道 */
    private void doSidebarStep(int dir) {
        if (searchBox != null && searchBox.hasFocus()) {
            return;
        }
        if (!focusInNavZone()) {
            return;
        }
        if (groupView != null && groupView.hasFocus() && groupAdapter != null) {
            android.util.Log.i("NAV", "step " + dir + " group, moved=" + groupAdapter.moveFocus(dir));
        } else if (adapter != null) {
            android.util.Log.i("NAV", "step " + dir + " list, moved=" + adapter.moveFocus(dir));
        } else {
            android.util.Log.i("NAV", "step " + dir + " no target");
        }
        scheduleSidebarHide();
    }

    /** 抬起先别急着停：真按住时抬起是紧接着按下到的，等 550ms 没有新按下才收手 */
    @Override
    public boolean onKeyUp(int keyCode, KeyEvent event) {
        if (isVoiceKey(keyCode)) {
            // 语音键的“抬起”也不能放给系统：交出去会触发系统自己的 assist 流程，
            // 表现就是按一下语音键，画面被顶到后台
            return true;
        }
        if (keyCode == KeyEvent.KEYCODE_DPAD_UP || keyCode == KeyEvent.KEYCODE_DPAD_DOWN) {
            if (navStep != 0) {
                ui.removeCallbacks(navStop);
                ui.postDelayed(navStop, NAV_STOP_MS);
            }
        }
        return super.onKeyUp(keyCode, event);
    }

    @Override
    public boolean onKeyDown(int keyCode, KeyEvent event) {
        // 排查遥控特殊键：方向/确定/音量之外都记一笔，语音键到底有没有进到 App 一看就知道
        if (keyCode != KeyEvent.KEYCODE_DPAD_UP && keyCode != KeyEvent.KEYCODE_DPAD_DOWN
                && keyCode != KeyEvent.KEYCODE_DPAD_LEFT && keyCode != KeyEvent.KEYCODE_DPAD_RIGHT
                && keyCode != KeyEvent.KEYCODE_DPAD_CENTER
                && keyCode != KeyEvent.KEYCODE_VOLUME_UP && keyCode != KeyEvent.KEYCODE_VOLUME_DOWN) {
            android.util.Log.i("KEY", "按键 " + keyCode + " repeat=" + event.getRepeatCount());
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
        if (isVoiceKey(keyCode)) {
            // 长按的 repeat 事件以前漏给系统了：系统按自己的规则处理，
            // 表现就是“长按语音键，程序被退出”。这里连发也全部吃掉
            if (event.getRepeatCount() == 0) {
                startVoice();
            }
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
                    // 按住不放要能连走。遥控器不发连发、抬起又几乎是瞬时到的，
                    // 所以这里只看两次按下的间隔：连着按就当还按着，自己往前推。
                    // 光标不在分组栏/频道列表（在设置齿轮、麦克风、搜索框上）时交给系统走，
                    // 否则齿轮刚拿到焦点就被我们拽回列表，看着就是「闪一下就跳走」
                    if (!typing && focusInNavZone()) {
                        int dir = keyCode == KeyEvent.KEYCODE_DPAD_UP ? -1 : 1;
                        long now = android.os.SystemClock.uptimeMillis();
                        boolean holding = navLastDownAt > 0 && now - navLastDownAt < NAV_TAP_GAP;
                        navLastDownAt = now;
                        navStep = dir;
                        doSidebarStep(dir);
                        ui.removeCallbacks(navStop);
                        if (holding) {
                            ui.removeCallbacks(navRepeat);
                            ui.postDelayed(navRepeat, NAV_FILL_DELAY);
                        }
                        return true;
                    }
                    return super.onKeyDown(keyCode, event);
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
                // 侧栏开着时长按确认键 = 收藏 / 取消收藏焦点上的那个台
                if (event.getRepeatCount() >= 1
                        || (event.getFlags() & KeyEvent.FLAG_LONG_PRESS) != 0) {
                    View f = getCurrentFocus();
                    androidx.recyclerview.widget.RecyclerView.ViewHolder vh =
                            f == null ? null : listView.findContainingViewHolder(f);
                    int p = vh == null ? -1 : vh.getAdapterPosition();
                    List<Channel> data = adapter == null ? null : adapter.getData();
                    if (data != null && p >= 0 && p < data.size()) {
                        toggleFav(data.get(p).name);
                    }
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
                // 不分电视/手机，返回先收列表。这台盒子物理 1280x720、密度 240，
                // smallestScreenWidthDp 只有 480，按 >=600 判 tvMode 会判成"手机"，
                // 返回键就只剩系统退出——「设置 / 退出」两选题根本弹不出来
                if (sidebar != null && sidebar.getVisibility() == View.VISIBLE) {
                    hideSidebar();
                    return true;
                }
                // 频道菜单关着时：2 秒内连按 3 次返回 → 直接退出 App；
                // 单击则等 700ms 再弹「设置 / 退出」两选题。
                // 连按期间故意不弹框，不然对话框会把后续按键抢走，第三下根本到不了这里
                if (event.getRepeatCount() == 0) {
                    long now = android.os.SystemClock.uptimeMillis();
                    if (now - backBurstAt > 2000) {
                        backBurst = 0;
                    }
                    backBurstAt = now;
                    backBurst++;
                    ui.removeCallbacks(exitMenuDelay);
                    if (backBurst >= 3) {
                        android.util.Log.i("PLAY", "连按返回 3 次，退出 App");
                        backBurst = 0;
                        hideHint();
                        finish();
                        return true;
                    }
                    if (backBurst == 2) {
                        showHint("再按 1 次返回退出");
                    }
                    ui.postDelayed(exitMenuDelay, 700);
                }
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

    /** 内存账：系统可用内存 + 本进程 PSS。切台时打一笔，长跑有没有爬升就看这串数 */
    private void logMem(String tag) {
        try {
            android.app.ActivityManager am =
                    (android.app.ActivityManager) getSystemService(ACTIVITY_SERVICE);
            android.app.ActivityManager.MemoryInfo mi = new android.app.ActivityManager.MemoryInfo();
            am.getMemoryInfo(mi);
            android.os.Debug.MemoryInfo di = new android.os.Debug.MemoryInfo();
            android.os.Debug.getMemoryInfo(di);
            memLogAt = System.currentTimeMillis();
            android.util.Log.i("PLAY", tag + " 可用 " + (mi.availMem / 1048576) + "MB/"
                    + (mi.totalMem / 1048576) + "MB PSS " + (di.getTotalPss() / 1024) + "MB"
                    + (webView != null && webView.getVisibility() == View.VISIBLE ? " 网页在画" : "")
                    + (webPageMode ? " 官网页" : ""));
        } catch (Throwable t) {
            android.util.Log.w("PLAY", tag + " 内存读取失败：" + t);
        }
    }

    /** 内存自保。盒子只有 2G、可用常年在 300MB 上下，WebView 一个实例就占 150–200MB，
     *  系统一紧最容易挑我们这种大进程开刀（表现是「看着看着突然退出」）。
     *  这里按系统给的压力等级放血：能清缓存就清，当前没在放网页就把空壳页面整个放掉；
     *  代价最多是下次走网页档重载一次，换的是进程不被 lmkd 回收。 */
    @Override
    public void onTrimMemory(int level) {
        super.onTrimMemory(level);
        if (webView == null) {
            return;
        }
        try {
            if (level >= android.content.ComponentCallbacks2.TRIM_MEMORY_RUNNING_LOW) {
                // 正在网页播放时不碰缓存（清了它要重下分片，可能直接卡住）；
                // 走本地解码时 WebView 只是个空白壳，整份放掉最划算
                if (!webPageMode) {
                    webView.stopLoading();
                    webView.loadUrl("about:blank");
                    webView.clearHistory();
                    webView.clearCache(true);
                }
                logMem("内存压力 " + level + " 已回收");
            } else if (level >= android.content.ComponentCallbacks2.TRIM_MEMORY_RUNNING_MODERATE) {
                if (!webPageMode) {
                    webView.clearCache(false);
                }
                logMem("内存压力 " + level + " 清轻量缓存");
            }
            if (level >= android.content.ComponentCallbacks2.TRIM_MEMORY_UI_HIDDEN) {
                // 界面退到后台：停掉页面里的 JS 定时器，别在后台偷 CPU。
                // 刻意不调 webView.onPause()，那个会把画面也冻住，回来还得重播
                webView.pauseTimers();
                android.util.Log.i("PLAY", "界面转后台，WebView 定时器已暂停");
            }
        } catch (Throwable t) {
            android.util.Log.w("PLAY", "内存回收失败：" + t);
        }
    }

    @Override
    public void onLowMemory() {
        super.onLowMemory();
        onTrimMemory(android.content.ComponentCallbacks2.TRIM_MEMORY_COMPLETE);
    }

    @Override
    protected void onResume() {
        super.onResume();
        // 每进程只排一次：等首屏稳下来（30 秒）再开始后台预签，不抢首台的签名
        if (!presignBootDone) {
            presignBootDone = true;
            ui.postDelayed(new Runnable() {
                @Override
                public void run() {
                    startPresign();
                }
            }, 30000L);
        }
        if (webView != null) {
            try {
                webView.resumeTimers();
            } catch (Throwable ignored) {
            }
        }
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
        releaseIjk();
        stopWeb();
        if (webView != null) {
            try {
                webView.destroy();
            } catch (Throwable ignored) {
            }
            webView = null;
        }
        ui.removeCallbacksAndMessages(null);
        if (INSTANCE == this) {
            INSTANCE = null;
        }
        super.onDestroy();
    }
}
