.class public Lcom/iptv/tvplayer/MainActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "MainActivity.java"

# interfaces
.implements Lcom/iptv/tvplayer/MenuOverlay$Host;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/iptv/tvplayer/MainActivity$WebBridge;
    }
.end annotation


# static fields
.field private static final CFG_VER:I = 0x2

.field static final CHROME_DP:I = 0x81

.field private static final DEFAULT_BAK:Ljava/lang/String; = ""

.field private static final DEFAULT_EPG:Ljava/lang/String; = "https://epg.pw/xmltv/epg_CN.xml"

.field private static final DEFAULT_SRC:Ljava/lang/String; = ""

.field private static final DIGIT_WAIT_MS:J = 0x898L

.field static final FAV:Ljava/lang/String; = "\u6536\u85cf"

.field static volatile INSTANCE:Lcom/iptv/tvplayer/MainActivity; = null

.field private static final KC_ASSIST:I = 0xdb

.field private static final KC_SEARCH:I = 0x54

.field private static final KC_VOICE_ASSIST:I = 0xe7

.field private static final NAV_FILL_DELAY:I = 0x104

.field private static final NAV_REPEAT_MS:I = 0xc8

.field private static final NAV_STOP_MS:J = 0x140L

.field private static final NAV_TAP_GAP:J = 0x320L

.field private static final PREF:Ljava/lang/String; = "iptv"

.field private static final PRESIGN_LIST:[Ljava/lang/String;

.field private static final REQ_MIC:I = 0x3ea

.field private static final REQ_SETTINGS:I = 0x3eb

.field private static final REQ_SPEECH:I = 0x3e9

.field private static final SILENT_INTERVAL:J = 0x1f40L

.field private static final SILENT_MAX:I = 0xf

.field private static final SRC_TAG_MS:I = 0x1388

.field private static final SWEEP_WIN_MS:J = 0x4e20L

.field private static final TIMEOUT_OPTS:[I

.field private static final VOICE_HOLD_MS:J = 0xfaL

.field private static final VOICE_KEYCODES:[I

.field private static final WEBFAIL_COOL_MS:J = 0x927c0L

.field private static final WEB_WAIT_SEC:I = 0x2d

.field private static final YSP_COOLDOWN_MS:J = 0x15f90L


# instance fields
.field private adapter:Lcom/iptv/tvplayer/ChannelAdapter;

.field private final all:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/iptv/tvplayer/Channel;",
            ">;"
        }
    .end annotation
.end field

.field private asr:Lcom/iptv/tvplayer/OfflineAsr;

.field private asrHighAcc:Z

.field private asrKeyword:Z

.field private assistRx:Landroid/content/BroadcastReceiver;

.field private autoBackup:Z

.field private autoFallback:Z

.field private autoLevel:I

.field private autoMic:Z

.field private backBurst:I

.field private backBurstAt:J

.field private borrowGroup:Z

.field private borrowSrc:Z

.field private bridgeOk:Ljava/lang/Boolean;

.field private btnMenu:Landroid/widget/Button;

.field private btnSettings:Landroid/widget/Button;

.field private btnVoice:Landroid/widget/Button;

.field private chDragAccum:F

.field private chDragActive:Z

.field private chDragLastY:F

.field private chDragged:Z

.field private final clockTask:Ljava/lang/Runnable;

.field private clockView:Landroid/widget/TextView;

.field private cooldownRetry:I

.field private crossGroup:Z

.field private current:Lcom/iptv/tvplayer/Channel;

.field private currentGroup:Ljava/lang/String;

.field private debugGroup:Ljava/lang/String;

.field private debugInput:Z

.field private decoderMode:I

.field private final digitBuf:Ljava/lang/StringBuilder;

.field private final digitCommit:Ljava/lang/Runnable;

.field private digitNameView:Landroid/widget/TextView;

.field private digitNumView:Landroid/widget/TextView;

.field private digitOverlay:Landroid/widget/LinearLayout;

.field private directUrlOnly:Z

.field private duckPrevVolume:I

.field private final duckRx:Landroid/content/BroadcastReceiver;

.field private engine:I

.field private final epg:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/iptv/tvplayer/EpgUtil$Now;",
            ">;"
        }
    .end annotation
.end field

.field private epgLoading:Z

.field private final epgMatchCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/iptv/tvplayer/EpgUtil$Now;",
            ">;"
        }
    .end annotation
.end field

.field private final exitMenuDelay:Ljava/lang/Runnable;

.field private final extraLines:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private final favs:Ljava/util/LinkedHashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private firstFrameShown:Z

.field private forceSign:Z

.field private manualPick:Z

.field private groupAdapter:Lcom/iptv/tvplayer/GroupAdapter;

.field private final groupLabels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private groupView:Landroidx/recyclerview/widget/RecyclerView;

.field private final guessedUrls:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final hiddenGroups:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final hideHintTask:Ljava/lang/Runnable;

.field private final hideOsdTask:Ljava/lang/Runnable;

.field private final hideSrcTagTask:Ljava/lang/Runnable;

.field private final hideSwitchCardTask:Ljava/lang/Runnable;

.field private hintSticky:Z

.field private ijk:Ltv/danmaku/ijk/media/player/IjkMediaPlayer;

.field private lastPos:J

.field private ijkView:Landroid/view/SurfaceView;

.field private initialFocusDone:Z

.field private lastHeard:Ljava/lang/String;

.field private lastScrollAt:J

.field private lastSwitchAt:J

.field private lastVolume:F

.field private lastWebStallAt:J

.field private listEpg:Z

.field private listView:Landroidx/recyclerview/widget/RecyclerView;

.field private listening:Z

.field private memLogAt:J

.field private menu:Lcom/iptv/tvplayer/MenuOverlay;

.field private menuDragActive:Z

.field private menuDragLastY:F

.field private menuDragStartY:F

.field private menuScrolled:Z

.field private mergeAllLines:Z

.field private final nameNo:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private navLastDownAt:J

.field private final navRepeat:Ljava/lang/Runnable;

.field private navStep:I

.field private final navStop:Ljava/lang/Runnable;

.field private nowPlaying:Landroid/widget/TextView;

.field private offlineVoice:Z

.field private openedSettingsDebug:Z

.field private osdBar:Landroid/view/View;

.field private osdEpg:Z

.field private osdInfo:Landroid/widget/TextView;

.field private osdLine:Landroid/widget/TextView;

.field private osdName:Landroid/widget/TextView;

.field private osdNumber:Landroid/widget/TextView;

.field private ownSrc:Z

.field private pendingName:Ljava/lang/String;

.field private playSeq:I

.field private player:Landroidx/media3/exoplayer/ExoPlayer;

.field private playerView:Landroidx/media3/ui/PlayerView;

.field private preSign:Z

.field private presignBootDone:Z

.field private presignIdx:I

.field private presignRunning:Z

.field private final probeLines:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private rawDir:I

.field private rawLastDownAt:J

.field private final rawRepeat:Ljava/lang/Runnable;

.field private rememberLast:Z

.field private rememberLine:Z

.field private resizeMode:I

.field private retryCount:I

.field private reverseStep:Z

.field private routeFirst:Z

.field private final saveVolumeTask:Ljava/lang/Runnable;

.field private searchBox:Landroid/widget/EditText;

.field private sharjeckOk:Ljava/lang/Boolean;

.field private showClock:Z

.field private showInfo:Z

.field private showListOnStart:Z

.field private sidebar:Landroid/view/View;

.field private final sidebarHideTask:Ljava/lang/Runnable;

.field private silentOn:Z

.field private final silentRetryTask:Ljava/lang/Runnable;

.field private silentRound:I

.field private silentTarget:Ljava/lang/String;

.field private smartPick:Z

.field private softDecode:Z

.field private sr:Landroid/speech/SpeechRecognizer;

.field private srcBak:Ljava/lang/String;

.field private srcBak2:Ljava/lang/String;

.field private srcIndex:I

.field private final srcList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/iptv/tvplayer/Channel;",
            ">;"
        }
    .end annotation
.end field

.field private srcMain:Ljava/lang/String;

.field private srcTag:Landroid/widget/TextView;

.field private srcTagShownKey:Ljava/lang/String;

.field private final srcTimeoutTask:Ljava/lang/Runnable;

.field private status:Landroid/widget/TextView;

.field private final sweepSettle:Ljava/lang/Runnable;

.field private sweepSkipYsp:Z

.field private sysMp:Landroid/media/MediaPlayer;

.field private sysView:Landroid/widget/VideoView;

.field private timeoutSec:I

.field private timeoutTries:I

.field private timeshift:Z

.field private touchDownT:J

.field private touchDownY:F

.field private final triedIdx:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private tsPaused:Z

.field private tvMode:Z

.field private final ui:Landroid/os/Handler;

.field private final unduckTask:Ljava/lang/Runnable;

.field private useOfficial:Z

.field private usingBackup:Z

.field private usingBak2:Z

.field private voiceBridge:Z

.field private voiceBySharjeck:Z

.field private voiceCmd:Z

.field private voiceDone:Z

.field private voiceEntryActive:Z

.field private voiceEntryAt:J

.field private voiceHint:Landroid/widget/TextView;

.field private voiceHoldFired:Z

.field private final voiceHoldTask:Ljava/lang/Runnable;

.field private voiceKeyHeld:Z

.field private volDragAccum:F

.field private volDragActive:Z

.field private volDragLastY:F

.field private volDragged:Z

.field private volume:F

.field private webAltUsed:Z

.field private webBridge:Lcom/iptv/tvplayer/MainActivity$WebBridge;

.field private volatile webIdentText:Ljava/lang/String;

.field private volatile webManualPick:Z

.field private webOfficial:Z

.field private webPageFailed:Z

.field private webPageFailedFor:Ljava/lang/String;

.field private webPageMode:Z

.field private webPageSlot:I

.field private webPageStartAt:J

.field private webPlaying:Z

.field private webPollAt:J

.field private webPollMax:D

.field private final webPollTask:Ljava/lang/Runnable;

.field private final webProgressTask:Ljava/lang/Runnable;

.field private webSlotMem:Z

.field private webSwitchCount:I

.field private webToSmart:Z

.field private webView:Landroid/webkit/WebView;

.field private webViewUsable:Z

.field private windowMode:Z

.field private yspOffForNow:Z

.field private yspRetryName:Ljava/lang/String;

.field private final yspRetryWin:Ljava/lang/Runnable;

.field private yspUpTries:I


# direct methods
.method public static synthetic $r8$lambda$B6klQ6ETJ8qXoDfWlQApPZHp0Kg(Lcom/iptv/tvplayer/MainActivity;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/iptv/tvplayer/MainActivity;->lambda$showManualInput$1(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetadapter(Lcom/iptv/tvplayer/MainActivity;)Lcom/iptv/tvplayer/ChannelAdapter;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetall(Lcom/iptv/tvplayer/MainActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetasr(Lcom/iptv/tvplayer/MainActivity;)Lcom/iptv/tvplayer/OfflineAsr;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetautoBackup(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/iptv/tvplayer/MainActivity;->autoBackup:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetbtnSettings(Lcom/iptv/tvplayer/MainActivity;)Landroid/widget/Button;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->btnSettings:Landroid/widget/Button;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetbtnVoice(Lcom/iptv/tvplayer/MainActivity;)Landroid/widget/Button;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->btnVoice:Landroid/widget/Button;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetclockView(Lcom/iptv/tvplayer/MainActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->clockView:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcurrent(Lcom/iptv/tvplayer/MainActivity;)Lcom/iptv/tvplayer/Channel;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcurrentGroup(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->currentGroup:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdebugGroup(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->debugGroup:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdecoderMode(Lcom/iptv/tvplayer/MainActivity;)I
    .locals 0

    iget p0, p0, Lcom/iptv/tvplayer/MainActivity;->decoderMode:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetdigitBuf(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/StringBuilder;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->digitBuf:Ljava/lang/StringBuilder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetepg(Lcom/iptv/tvplayer/MainActivity;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->epg:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetepgMatchCache(Lcom/iptv/tvplayer/MainActivity;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->epgMatchCache:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetextraLines(Lcom/iptv/tvplayer/MainActivity;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->extraLines:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfirstFrameShown(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/iptv/tvplayer/MainActivity;->firstFrameShown:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetgroupAdapter(Lcom/iptv/tvplayer/MainActivity;)Lcom/iptv/tvplayer/GroupAdapter;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->groupAdapter:Lcom/iptv/tvplayer/GroupAdapter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetgroupView(Lcom/iptv/tvplayer/MainActivity;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->groupView:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetguessedUrls(Lcom/iptv/tvplayer/MainActivity;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->guessedUrls:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethiddenGroups(Lcom/iptv/tvplayer/MainActivity;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->hiddenGroups:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethideHintTask(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->hideHintTask:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetijk(Lcom/iptv/tvplayer/MainActivity;)Ltv/danmaku/ijk/media/player/IjkMediaPlayer;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->ijk:Ltv/danmaku/ijk/media/player/IjkMediaPlayer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlastHeard(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->lastHeard:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlastScrollAt(Lcom/iptv/tvplayer/MainActivity;)J
    .locals 2

    iget-wide v0, p0, Lcom/iptv/tvplayer/MainActivity;->lastScrollAt:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetlastWebStallAt(Lcom/iptv/tvplayer/MainActivity;)J
    .locals 2

    iget-wide v0, p0, Lcom/iptv/tvplayer/MainActivity;->lastWebStallAt:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetlistView(Lcom/iptv/tvplayer/MainActivity;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->listView:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmenu(Lcom/iptv/tvplayer/MainActivity;)Lcom/iptv/tvplayer/MenuOverlay;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetnavRepeat(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->navRepeat:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetnavStep(Lcom/iptv/tvplayer/MainActivity;)I
    .locals 0

    iget p0, p0, Lcom/iptv/tvplayer/MainActivity;->navStep:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetosdBar(Lcom/iptv/tvplayer/MainActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->osdBar:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetownSrc(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/iptv/tvplayer/MainActivity;->ownSrc:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpendingName(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->pendingName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetplaySeq(Lcom/iptv/tvplayer/MainActivity;)I
    .locals 0

    iget p0, p0, Lcom/iptv/tvplayer/MainActivity;->playSeq:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetplayer(Lcom/iptv/tvplayer/MainActivity;)Landroidx/media3/exoplayer/ExoPlayer;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetprobeLines(Lcom/iptv/tvplayer/MainActivity;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->probeLines:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrawDir(Lcom/iptv/tvplayer/MainActivity;)I
    .locals 0

    iget p0, p0, Lcom/iptv/tvplayer/MainActivity;->rawDir:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetrememberLast(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/iptv/tvplayer/MainActivity;->rememberLast:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetsearchBox(Lcom/iptv/tvplayer/MainActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->searchBox:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshowClock(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/iptv/tvplayer/MainActivity;->showClock:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetsidebar(Lcom/iptv/tvplayer/MainActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsilentOn(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/iptv/tvplayer/MainActivity;->silentOn:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetsilentRound(Lcom/iptv/tvplayer/MainActivity;)I
    .locals 0

    iget p0, p0, Lcom/iptv/tvplayer/MainActivity;->silentRound:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetsilentTarget(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->silentTarget:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsrcBak(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->srcBak:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsrcList(Lcom/iptv/tvplayer/MainActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsrcMain(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->srcMain:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsrcTag(Lcom/iptv/tvplayer/MainActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->srcTag:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsrcTimeoutTask(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->srcTimeoutTask:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstatus(Lcom/iptv/tvplayer/MainActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->status:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsysMp(Lcom/iptv/tvplayer/MainActivity;)Landroid/media/MediaPlayer;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->sysMp:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsysView(Lcom/iptv/tvplayer/MainActivity;)Landroid/widget/VideoView;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettimeoutTries(Lcom/iptv/tvplayer/MainActivity;)I
    .locals 0

    iget p0, p0, Lcom/iptv/tvplayer/MainActivity;->timeoutTries:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettriedIdx(Lcom/iptv/tvplayer/MainActivity;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->triedIdx:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettvMode(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/iptv/tvplayer/MainActivity;->tvMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lcom/iptv/tvplayer/MainActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetunduckTask(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->unduckTask:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetuseOfficial(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/iptv/tvplayer/MainActivity;->useOfficial:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetusingBackup(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/iptv/tvplayer/MainActivity;->usingBackup:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetvoiceDone(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceDone:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetvoiceHint(Lcom/iptv/tvplayer/MainActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHint:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetvolume(Lcom/iptv/tvplayer/MainActivity;)F
    .locals 0

    iget p0, p0, Lcom/iptv/tvplayer/MainActivity;->volume:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetwebBridge(Lcom/iptv/tvplayer/MainActivity;)Lcom/iptv/tvplayer/MainActivity$WebBridge;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->webBridge:Lcom/iptv/tvplayer/MainActivity$WebBridge;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetwebPageMode(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/iptv/tvplayer/MainActivity;->webPageMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetwebPageStartAt(Lcom/iptv/tvplayer/MainActivity;)J
    .locals 2

    iget-wide v0, p0, Lcom/iptv/tvplayer/MainActivity;->webPageStartAt:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetwebPlaying(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/iptv/tvplayer/MainActivity;->webPlaying:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetwebPollAt(Lcom/iptv/tvplayer/MainActivity;)J
    .locals 2

    iget-wide v0, p0, Lcom/iptv/tvplayer/MainActivity;->webPollAt:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetwebPollMax(Lcom/iptv/tvplayer/MainActivity;)D
    .locals 2

    iget-wide v0, p0, Lcom/iptv/tvplayer/MainActivity;->webPollMax:D

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetwebPollTask(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->webPollTask:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetwebProgressTask(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->webProgressTask:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetwebView(Lcom/iptv/tvplayer/MainActivity;)Landroid/webkit/WebView;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetyspOffForNow(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/iptv/tvplayer/MainActivity;->yspOffForNow:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetyspRetryName(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->yspRetryName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetyspRetryWin(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/iptv/tvplayer/MainActivity;->yspRetryWin:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetyspUpTries(Lcom/iptv/tvplayer/MainActivity;)I
    .locals 0

    iget p0, p0, Lcom/iptv/tvplayer/MainActivity;->yspUpTries:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputautoLevel(Lcom/iptv/tvplayer/MainActivity;I)V
    .locals 0

    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->autoLevel:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputbackBurst(Lcom/iptv/tvplayer/MainActivity;I)V
    .locals 0

    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->backBurst:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputcurrentGroup(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->currentGroup:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputdirectUrlOnly(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->directUrlOnly:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputepgLoading(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->epgLoading:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputfirstFrameShown(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->firstFrameShown:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetforceSign(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/iptv/tvplayer/MainActivity;->forceSign:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputforceSign(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->forceSign:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmanualPick(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/iptv/tvplayer/MainActivity;->manualPick:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmanualPick(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->manualPick:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlastHeard(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->lastHeard:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlastScrollAt(Lcom/iptv/tvplayer/MainActivity;J)V
    .locals 0

    iput-wide p1, p0, Lcom/iptv/tvplayer/MainActivity;->lastScrollAt:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlastWebStallAt(Lcom/iptv/tvplayer/MainActivity;J)V
    .locals 0

    iput-wide p1, p0, Lcom/iptv/tvplayer/MainActivity;->lastWebStallAt:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlistening(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->listening:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputnavStep(Lcom/iptv/tvplayer/MainActivity;I)V
    .locals 0

    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->navStep:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpendingName(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->pendingName:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpresignRunning(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->presignRunning:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputrawDir(Lcom/iptv/tvplayer/MainActivity;I)V
    .locals 0

    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->rawDir:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputretryCount(Lcom/iptv/tvplayer/MainActivity;I)V
    .locals 0

    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->retryCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputrouteFirst(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->routeFirst:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsilentOn(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->silentOn:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsilentRound(Lcom/iptv/tvplayer/MainActivity;I)V
    .locals 0

    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->silentRound:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsrcIndex(Lcom/iptv/tvplayer/MainActivity;I)V
    .locals 0

    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsysMp(Lcom/iptv/tvplayer/MainActivity;Landroid/media/MediaPlayer;)V
    .locals 0

    iput-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->sysMp:Landroid/media/MediaPlayer;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputtimeoutTries(Lcom/iptv/tvplayer/MainActivity;I)V
    .locals 0

    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->timeoutTries:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputuseOfficial(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->useOfficial:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputusingBackup(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->usingBackup:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputusingBak2(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->usingBak2:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputvoiceDone(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceDone:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputvoiceEntryActive(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceEntryActive:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputvoiceHoldFired(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHoldFired:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwebIdentText(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->webIdentText:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwebPageFailed(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->webPageFailed:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwebPageFailedFor(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->webPageFailedFor:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwebPageMode(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->webPageMode:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwebPlaying(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->webPlaying:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwebPollAt(Lcom/iptv/tvplayer/MainActivity;J)V
    .locals 0

    iput-wide p1, p0, Lcom/iptv/tvplayer/MainActivity;->webPollAt:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwebPollMax(Lcom/iptv/tvplayer/MainActivity;D)V
    .locals 0

    iput-wide p1, p0, Lcom/iptv/tvplayer/MainActivity;->webPollMax:D

    return-void
.end method

.method static bridge synthetic -$$Nest$fputyspOffForNow(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->yspOffForNow:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputyspRetryName(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->yspRetryName:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputyspUpTries(Lcom/iptv/tvplayer/MainActivity;I)V
    .locals 0

    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->yspUpTries:I

    return-void
.end method

.method static bridge synthetic -$$Nest$madapterSetEpg(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->adapterSetEpg()V

    return-void
.end method

.method static bridge synthetic -$$Nest$maddProbe(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/iptv/tvplayer/MainActivity;->addProbe(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$maddProbeLines(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->addProbeLines()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mapplyClock(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->applyClock()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyCommand(Lcom/iptv/tvplayer/MainActivity;Lcom/iptv/tvplayer/VoiceCommand;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->applyCommand(Lcom/iptv/tvplayer/VoiceCommand;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyWindowMode(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->applyWindowMode()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mbuildVoiceGrammar(Lcom/iptv/tvplayer/MainActivity;)Ljava/util/List;
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->buildVoiceGrammar()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcanTakeVoiceHold(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->canTakeVoiceHold()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mclearAllData(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->clearAllData()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdoScrollVolume(Lcom/iptv/tvplayer/MainActivity;F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->doScrollVolume(F)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdoSidebarStep(Lcom/iptv/tvplayer/MainActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->doSidebarStep(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdp(Lcom/iptv/tvplayer/MainActivity;I)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mduckForVoice(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->duckForVoice(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mendSilentRetry(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->endSilentRetry()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mepgMatch(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)Lcom/iptv/tvplayer/EpgUtil$Now;
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->epgMatch(Ljava/lang/String;)Lcom/iptv/tvplayer/EpgUtil$Now;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mfilter(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->filter(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfilterChannels(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->filterChannels()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfindByGroupName(Lcom/iptv/tvplayer/MainActivity;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Lcom/iptv/tvplayer/Channel;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/iptv/tvplayer/MainActivity;->findByGroupName(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Lcom/iptv/tvplayer/Channel;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mfindByNameFuzzy(Lcom/iptv/tvplayer/MainActivity;Ljava/util/List;Ljava/lang/String;)Lcom/iptv/tvplayer/Channel;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/iptv/tvplayer/MainActivity;->findByNameFuzzy(Ljava/util/List;Ljava/lang/String;)Lcom/iptv/tvplayer/Channel;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mfindByName(Lcom/iptv/tvplayer/MainActivity;Ljava/util/List;Ljava/lang/String;)Lcom/iptv/tvplayer/Channel;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/iptv/tvplayer/MainActivity;->findByName(Ljava/util/List;Ljava/lang/String;)Lcom/iptv/tvplayer/Channel;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mfindByNumber(Lcom/iptv/tvplayer/MainActivity;I)Lcom/iptv/tvplayer/Channel;
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->findByNumber(I)Lcom/iptv/tvplayer/Channel;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mfocusInNavZone(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->focusInNavZone()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleFail(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->handleFail(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhideDigitOverlay(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->hideDigitOverlay()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhideHint(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->hideHint()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhideHintSticky(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->hideHintSticky()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhideSidebar(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->hideSidebar()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhttpGet(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$minitOfflineAsr(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->initOfflineAsr()V

    return-void
.end method

.method static bridge synthetic -$$Nest$misGuessedOnly(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->isGuessedOnly(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mjudgeWebIdentity(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->judgeWebIdentity(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mloadEpg(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->loadEpg()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mloadPlaylist(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/iptv/tvplayer/MainActivity;->loadPlaylist(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlocalAsrNeeded(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->localAsrNeeded()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mmarkWebFail(Lcom/iptv/tvplayer/MainActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->markWebFail(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmarkYspFail(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->markYspFail(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnextBestSource(Lcom/iptv/tvplayer/MainActivity;)I
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->nextBestSource()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monPlaybackFailed(Lcom/iptv/tvplayer/MainActivity;Landroidx/media3/common/PlaybackException;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->onPlaybackFailed(Landroidx/media3/common/PlaybackException;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenSettingsPanel(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->openSettingsPanel()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mparseAndNormalize(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->parseAndNormalize(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mparseDigits(Lcom/iptv/tvplayer/MainActivity;)I
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->parseDigits()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mplay(Lcom/iptv/tvplayer/MainActivity;Lcom/iptv/tvplayer/Channel;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mplayYsp(Lcom/iptv/tvplayer/MainActivity;Lcom/iptv/tvplayer/Channel;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/iptv/tvplayer/MainActivity;->playYsp(Lcom/iptv/tvplayer/Channel;Ljava/lang/String;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpointerOverList(Lcom/iptv/tvplayer/MainActivity;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->pointerOverList(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mpresignNext(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->presignNext()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartSilentRetry(Lcom/iptv/tvplayer/MainActivity;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/iptv/tvplayer/MainActivity;->startSilentRetry(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshList(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->refreshList()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreloadFromPref(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->reloadFromPref()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrememberCurrentLine(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->rememberCurrentLine()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrememberWebSlot(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->rememberWebSlot()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mscheduleSidebarHide(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->scheduleSidebarHide()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetAsrState(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->setAsrState(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowDigitOverlay(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/iptv/tvplayer/MainActivity;->showDigitOverlay(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowExitMenu(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->showExitMenu()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowFail(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showFail(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowHint(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowManualInput(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showManualInput(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowOsd(Lcom/iptv/tvplayer/MainActivity;Lcom/iptv/tvplayer/Channel;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showOsd(Lcom/iptv/tvplayer/Channel;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowSidebar(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->showSidebar()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowSwitchCard(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showSwitchCard(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowVoiceHint(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showVoiceHint(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msplitUrls(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->splitUrls(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstartPresign(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->startPresign()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartSilentRetry(Lcom/iptv/tvplayer/MainActivity;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/iptv/tvplayer/MainActivity;->startSilentRetry(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartVoice(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->startVoice()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartVoiceEntry(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->startVoiceEntry()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstep(Lcom/iptv/tvplayer/MainActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->step(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopNav(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->stopNav()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msupplementUrls(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->supplementUrls(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mswitchByVoiceText(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->switchByVoiceText(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mswitchToSmartAfterWeb(Lcom/iptv/tvplayer/MainActivity;)Z
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->switchToSmartAfterWeb()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mtoast(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtoggleFav(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->toggleFav(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtoggleSidebar(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->toggleSidebar()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtryAltOfficialPage(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->tryAltOfficialPage(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mwatchNode(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->watchNode(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$myspCooling(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->yspCooling(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 8

    .line 395
    const-string v6, "CCTV6\u7535\u5f71"

    const-string v7, "CCTV13\u65b0\u95fb"

    const-string v0, "CCTV1\u7efc\u5408"

    const-string v1, "CCTV2\u8d22\u7ecf"

    const-string v2, "CCTV3\u7efc\u827a"

    const-string v3, "CCTV4\u4e2d\u6587\u56fd\u9645"

    const-string v4, "CCTV5\u4f53\u80b2"

    const-string v5, "CCTV5+\u4f53\u80b2\u8d5b\u4e8b"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/iptv/tvplayer/MainActivity;->PRESIGN_LIST:[Ljava/lang/String;

    const/4 v0, 0x6

    .line 5666
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/iptv/tvplayer/MainActivity;->TIMEOUT_OPTS:[I

    const/16 v0, 0x806

    const/16 v1, 0x87

    .line 7715
    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/iptv/tvplayer/MainActivity;->VOICE_KEYCODES:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x5
        0xa
        0xf
        0x14
        0x19
        0x1e
    .end array-data
.end method

.method public constructor <init>()V
    .locals 7

    .line 61
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 86
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->currentGroup:Ljava/lang/String;

    .line 90
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->favs:Ljava/util/LinkedHashSet;

    .line 92
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->nameNo:Ljava/util/HashMap;

    .line 94
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->groupLabels:Ljava/util/List;

    const/4 v1, 0x0

    .line 96
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->initialFocusDone:Z

    .line 98
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    .line 100
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->extraLines:Ljava/util/Map;

    .line 102
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->guessedUrls:Ljava/util/Set;

    .line 104
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->probeLines:Ljava/util/Map;

    .line 106
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->triedIdx:Ljava/util/Set;

    .line 153
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    .line 155
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->useOfficial:Z

    .line 183
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$1;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$1;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->hideOsdTask:Ljava/lang/Runnable;

    .line 204
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$2;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$2;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->exitMenuDelay:Ljava/lang/Runnable;

    .line 211
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$3;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$3;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->hideSrcTagTask:Ljava/lang/Runnable;

    .line 225
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->listening:Z

    .line 228
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    .line 229
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    .line 232
    const-string v2, ""

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcBak:Ljava/lang/String;

    .line 233
    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcBak2:Ljava/lang/String;

    .line 234
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->usingBackup:Z

    .line 235
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->usingBak2:Z

    .line 236
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->pendingName:Ljava/lang/String;

    .line 238
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->debugGroup:Ljava/lang/String;

    const/high16 v3, 0x3f800000    # 1.0f

    .line 239
    iput v3, p0, Lcom/iptv/tvplayer/MainActivity;->volume:F

    .line 240
    iput v3, p0, Lcom/iptv/tvplayer/MainActivity;->lastVolume:F

    .line 242
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->retryCount:I

    .line 270
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->engine:I

    const/4 v3, 0x4

    .line 271
    iput v3, p0, Lcom/iptv/tvplayer/MainActivity;->decoderMode:I

    const/4 v3, 0x1

    .line 272
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->autoFallback:Z

    .line 273
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->autoBackup:Z

    .line 278
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->autoLevel:I

    .line 279
    iput v3, p0, Lcom/iptv/tvplayer/MainActivity;->resizeMode:I

    .line 280
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->softDecode:Z

    const/16 v4, 0xf

    .line 281
    iput v4, p0, Lcom/iptv/tvplayer/MainActivity;->timeoutSec:I

    .line 286
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->webManualPick:Z

    .line 288
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->webIdentText:Ljava/lang/String;

    .line 290
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    iput-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->hiddenGroups:Ljava/util/Set;

    .line 291
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->showListOnStart:Z

    .line 292
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->showInfo:Z

    .line 294
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->mergeAllLines:Z

    .line 296
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->smartPick:Z

    .line 298
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->borrowGroup:Z

    .line 300
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->borrowSrc:Z

    .line 303
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->epg:Ljava/util/Map;

    .line 304
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->epgMatchCache:Ljava/util/Map;

    .line 307
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->windowMode:Z

    .line 308
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->showClock:Z

    .line 309
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->listEpg:Z

    .line 310
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->osdEpg:Z

    .line 312
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->reverseStep:Z

    .line 313
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->crossGroup:Z

    .line 314
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->timeshift:Z

    const-wide/16 v4, 0x0

    .line 315
    iput-wide v4, p0, Lcom/iptv/tvplayer/MainActivity;->lastScrollAt:J

    .line 316
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->debugInput:Z

    const/4 v6, 0x0

    .line 317
    iput v6, p0, Lcom/iptv/tvplayer/MainActivity;->touchDownY:F

    .line 318
    iput-wide v4, p0, Lcom/iptv/tvplayer/MainActivity;->touchDownT:J

    .line 319
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->volDragActive:Z

    .line 320
    iput v6, p0, Lcom/iptv/tvplayer/MainActivity;->volDragLastY:F

    .line 321
    iput v6, p0, Lcom/iptv/tvplayer/MainActivity;->volDragAccum:F

    .line 322
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->chDragActive:Z

    .line 323
    iput v6, p0, Lcom/iptv/tvplayer/MainActivity;->chDragLastY:F

    .line 324
    iput v6, p0, Lcom/iptv/tvplayer/MainActivity;->chDragAccum:F

    .line 325
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->volDragged:Z

    .line 326
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->chDragged:Z

    .line 327
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->menuDragActive:Z

    .line 328
    iput v6, p0, Lcom/iptv/tvplayer/MainActivity;->menuDragLastY:F

    .line 329
    iput v6, p0, Lcom/iptv/tvplayer/MainActivity;->menuDragStartY:F

    .line 330
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->menuScrolled:Z

    .line 331
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->timeoutTries:I

    .line 332
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->cooldownRetry:I

    .line 333
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->playSeq:I

    .line 334
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->rememberLine:Z

    .line 335
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->webSlotMem:Z

    .line 336
    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->lastHeard:Ljava/lang/String;

    .line 337
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceDone:Z

    .line 338
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->digitBuf:Ljava/lang/StringBuilder;

    .line 341
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->firstFrameShown:Z

    .line 342
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->rememberLast:Z

    .line 344
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->autoMic:Z

    .line 346
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->voiceCmd:Z

    .line 348
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->voiceBySharjeck:Z

    .line 350
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->voiceBridge:Z

    .line 352
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->asrHighAcc:Z

    .line 354
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->asrKeyword:Z

    .line 359
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->offlineVoice:Z

    .line 361
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->webOfficial:Z

    .line 363
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->webViewUsable:Z

    .line 368
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->ownSrc:Z

    .line 370
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->directUrlOnly:Z

    .line 372
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->yspOffForNow:Z

    .line 382
    iput-wide v4, p0, Lcom/iptv/tvplayer/MainActivity;->lastSwitchAt:J

    .line 384
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->sweepSkipYsp:Z

    .line 389
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->routeFirst:Z

    .line 394
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->preSign:Z

    .line 399
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->presignRunning:Z

    .line 400
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->presignIdx:I

    .line 401
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->presignBootDone:Z

    .line 403
    iput-wide v4, p0, Lcom/iptv/tvplayer/MainActivity;->lastWebStallAt:J

    .line 405
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->webAltUsed:Z

    .line 407
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->webPageSlot:I

    .line 410
    iput-wide v4, p0, Lcom/iptv/tvplayer/MainActivity;->webPageStartAt:J

    .line 416
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$4;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$4;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->webProgressTask:Ljava/lang/Runnable;

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    .line 457
    iput-wide v2, p0, Lcom/iptv/tvplayer/MainActivity;->webPollMax:D

    .line 458
    iput-wide v4, p0, Lcom/iptv/tvplayer/MainActivity;->webPollAt:J

    .line 459
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$5;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$5;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->webPollTask:Ljava/lang/Runnable;

    .line 507
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$6;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$6;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->duckRx:Landroid/content/BroadcastReceiver;

    .line 1630
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->openedSettingsDebug:Z

    const/4 v2, -0x1

    .line 1846
    iput v2, p0, Lcom/iptv/tvplayer/MainActivity;->duckPrevVolume:I

    .line 1866
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$36;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$36;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->unduckTask:Ljava/lang/Runnable;

    .line 2953
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$42;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$42;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->sweepSettle:Ljava/lang/Runnable;

    .line 2981
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->yspRetryName:Ljava/lang/String;

    .line 2983
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->yspUpTries:I

    .line 2984
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$43;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$43;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->yspRetryWin:Ljava/lang/Runnable;

    .line 4472
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->silentRound:I

    .line 4473
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->silentOn:Z

    .line 4474
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->silentTarget:Ljava/lang/String;

    .line 4476
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$62;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$62;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->silentRetryTask:Ljava/lang/Runnable;

    .line 4719
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->tsPaused:Z

    .line 5143
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$65;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$65;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->hideSwitchCardTask:Ljava/lang/Runnable;

    .line 5203
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$66;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$66;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->digitCommit:Ljava/lang/Runnable;

    .line 5300
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$67;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$67;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->saveVolumeTask:Ljava/lang/Runnable;

    .line 5404
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$70;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$70;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->sidebarHideTask:Ljava/lang/Runnable;

    .line 6201
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$72;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$72;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->clockTask:Ljava/lang/Runnable;

    .line 6786
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$81;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$81;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcTimeoutTask:Ljava/lang/Runnable;

    .line 7069
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$83;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$83;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->hideHintTask:Ljava/lang/Runnable;

    .line 7170
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcTagShownKey:Ljava/lang/String;

    .line 7428
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHoldFired:Z

    .line 7430
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceKeyHeld:Z

    .line 7434
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$84;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$84;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHoldTask:Ljava/lang/Runnable;

    .line 7452
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceEntryActive:Z

    .line 7454
    iput-wide v4, p0, Lcom/iptv/tvplayer/MainActivity;->voiceEntryAt:J

    .line 7652
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sharjeckOk:Ljava/lang/Boolean;

    .line 7655
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->bridgeOk:Ljava/lang/Boolean;

    .line 7812
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->navStep:I

    .line 7813
    iput-wide v4, p0, Lcom/iptv/tvplayer/MainActivity;->navLastDownAt:J

    .line 7818
    new-instance v0, Lcom/iptv/tvplayer/MainActivity$87;

    invoke-direct {v0, p0}, Lcom/iptv/tvplayer/MainActivity$87;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->navRepeat:Ljava/lang/Runnable;

    .line 7840
    new-instance v0, Lcom/iptv/tvplayer/MainActivity$88;

    invoke-direct {v0, p0}, Lcom/iptv/tvplayer/MainActivity$88;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->navStop:Ljava/lang/Runnable;

    .line 7857
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->rawDir:I

    .line 7858
    iput-wide v4, p0, Lcom/iptv/tvplayer/MainActivity;->rawLastDownAt:J

    .line 7859
    new-instance v0, Lcom/iptv/tvplayer/MainActivity$89;

    invoke-direct {v0, p0}, Lcom/iptv/tvplayer/MainActivity$89;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->rawRepeat:Ljava/lang/Runnable;

    return-void
.end method

.method private adapterSetEpg()V
    .locals 3

    .line 6222
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    if-nez v0, :cond_0

    return-void

    .line 6225
    :cond_0
    new-instance v1, Lcom/iptv/tvplayer/MainActivity$73;

    invoke-direct {v1, p0}, Lcom/iptv/tvplayer/MainActivity$73;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->listEpg:Z

    invoke-virtual {v0, v1, v2}, Lcom/iptv/tvplayer/ChannelAdapter;->setEpg(Lcom/iptv/tvplayer/ChannelAdapter$EpgLookup;Z)V

    return-void
.end method

.method private addProbe(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_4

    if-nez p2, :cond_0

    goto :goto_1

    .line 3471
    :cond_0
    invoke-direct {p0, p2}, Lcom/iptv/tvplayer/MainActivity;->proxyGuesses(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 3472
    invoke-interface {p3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p4, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 3475
    :cond_2
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->guessedUrls:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 3476
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->probeLines:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_3

    .line 3478
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3479
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->probeLines:Ljava/util/Map;

    invoke-interface {v2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3481
    :cond_3
    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 3482
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    :goto_1
    return-void
.end method

.method private addProbeLines()Z
    .locals 8

    .line 3494
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->smartPick:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 3497
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz v0, :cond_6

    iget-object v0, v0, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-nez v0, :cond_1

    goto/16 :goto_1

    .line 3500
    :cond_1
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->probeLines:Ljava/util/Map;

    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v2, v2, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_6

    .line 3501
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    .line 3505
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u771f\u5b9e\u7ebf\u8def\u5168\u6302\u4e86\uff0c\u542f\u7528 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u6761\u63a2\u6d4b\u7ebf\u8def\uff08"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v3, v3, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PLAY"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3506
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 3508
    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/iptv/tvplayer/Channel;

    .line 3509
    iget-object v5, v5, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_0

    .line 3515
    :cond_4
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    new-instance v4, Lcom/iptv/tvplayer/Channel;

    iget-object v5, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v5, v5, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    iget-object v6, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v6, v6, Lcom/iptv/tvplayer/Channel;->logo:Ljava/lang/String;

    iget-object v7, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v7, v7, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-direct {v4, v5, v6, v7, v3}, Lcom/iptv/tvplayer/Channel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    goto :goto_0

    .line 3519
    :cond_5
    invoke-interface {v0}, Ljava/util/List;->clear()V

    :cond_6
    :goto_1
    return v1
.end method

.method private allowDecoderFallback()Z
    .locals 2

    .line 1372
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->decoderMode:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private applyClock()V
    .locals 2

    .line 6191
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->clockView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 6194
    :cond_0
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->showClock:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 6195
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->clockTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 6196
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->showClock:Z

    if-eqz v0, :cond_2

    .line 6197
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->clockTask:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_2
    return-void
.end method

.method private applyCommand(Lcom/iptv/tvplayer/VoiceCommand;)V
    .locals 4

    .line 7015
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    invoke-virtual {v0}, Lcom/iptv/tvplayer/ChannelAdapter;->getData()Ljava/util/List;

    .line 7016
    iget v0, p1, Lcom/iptv/tvplayer/VoiceCommand;->type:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_0

    .line 7064
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u6ca1\u542c\u61c2\uff1a\u201c"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/iptv/tvplayer/VoiceCommand;->raw:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u201d"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 7024
    :pswitch_1
    iget p1, p1, Lcom/iptv/tvplayer/VoiceCommand;->index:I

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->findByNumber(I)Lcom/iptv/tvplayer/Channel;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 7026
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->syncSidebarTo(Lcom/iptv/tvplayer/Channel;)V

    .line 7027
    invoke-direct {p0, p1, v3}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    .line 7028
    iget-object p1, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showSwitchCard(Ljava/lang/String;)V

    goto :goto_0

    .line 7060
    :pswitch_2
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->srcMain:Ljava/lang/String;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcBak:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->usingBackup:Z

    invoke-direct {p0, p1, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->loadPlaylist(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 7061
    const-string p1, "\u6b63\u5728\u5237\u65b0\u6e05\u5355"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    goto :goto_0

    .line 7056
    :pswitch_3
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->pause()V

    .line 7057
    const-string p1, "\u5df2\u6682\u505c"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    goto :goto_0

    .line 7052
    :pswitch_4
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->play()V

    .line 7053
    const-string p1, "\u7ee7\u7eed\u64ad\u653e"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    goto :goto_0

    :pswitch_5
    const/4 p1, 0x3

    .line 7048
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->stepStream(I)V

    .line 7049
    const-string p1, "\u5df2\u6062\u590d\u58f0\u97f3"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    goto :goto_0

    :pswitch_6
    const/16 p1, -0x63

    .line 7044
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->stepStream(I)V

    .line 7045
    const-string p1, "\u5df2\u9759\u97f3"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    goto :goto_0

    .line 7041
    :pswitch_7
    invoke-direct {p0, v1}, Lcom/iptv/tvplayer/MainActivity;->stepStream(I)V

    goto :goto_0

    .line 7038
    :pswitch_8
    invoke-direct {p0, v2}, Lcom/iptv/tvplayer/MainActivity;->stepStream(I)V

    goto :goto_0

    .line 7035
    :pswitch_9
    invoke-direct {p0, v1}, Lcom/iptv/tvplayer/MainActivity;->step(I)V

    goto :goto_0

    .line 7032
    :pswitch_a
    invoke-direct {p0, v2}, Lcom/iptv/tvplayer/MainActivity;->step(I)V

    goto :goto_0

    .line 7018
    :pswitch_b
    iget-object v0, p1, Lcom/iptv/tvplayer/VoiceCommand;->channel:Lcom/iptv/tvplayer/Channel;

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->syncSidebarTo(Lcom/iptv/tvplayer/Channel;)V

    .line 7019
    iget-object v0, p1, Lcom/iptv/tvplayer/VoiceCommand;->channel:Lcom/iptv/tvplayer/Channel;

    invoke-direct {p0, v0, v3}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    .line 7020
    iget-object p1, p1, Lcom/iptv/tvplayer/VoiceCommand;->channel:Lcom/iptv/tvplayer/Channel;

    iget-object p1, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showSwitchCard(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private applyDecoderMode()V
    .locals 6

    .line 5541
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->decoderMode:I

    const/4 v1, 0x7

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v0, v1, :cond_0

    .line 5542
    iput v2, p0, Lcom/iptv/tvplayer/MainActivity;->engine:I

    goto :goto_2

    :cond_0
    const/16 v1, 0x8

    const/4 v5, 0x3

    if-ne v0, v1, :cond_1

    .line 5544
    iput v5, p0, Lcom/iptv/tvplayer/MainActivity;->engine:I

    goto :goto_2

    :cond_1
    if-eq v0, v2, :cond_3

    if-ne v0, v5, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v1, 0x1

    .line 5546
    :goto_1
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->engine:I

    :goto_2
    if-eqz v0, :cond_5

    const/4 v1, 0x6

    if-ne v0, v1, :cond_4

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    goto :goto_4

    :cond_5
    :goto_3
    const/4 v1, 0x1

    .line 5548
    :goto_4
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->softDecode:Z

    const/4 v1, 0x4

    if-ne v0, v1, :cond_6

    const/4 v3, 0x1

    .line 5549
    :cond_6
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->autoFallback:Z

    return-void
.end method

.method private applyListEpg()V
    .locals 1

    .line 6216
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    if-eqz v0, :cond_0

    .line 6217
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->adapterSetEpg()V

    :cond_0
    return-void
.end method

.method static applyRemoteConfig()V
    .locals 2

    .line 1877
    sget-object v0, Lcom/iptv/tvplayer/MainActivity;->INSTANCE:Lcom/iptv/tvplayer/MainActivity;

    if-nez v0, :cond_0

    return-void

    .line 1881
    :cond_0
    new-instance v1, Lcom/iptv/tvplayer/MainActivity$37;

    invoke-direct {v1, v0}, Lcom/iptv/tvplayer/MainActivity$37;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/iptv/tvplayer/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private applyResize()V
    .locals 2

    .line 1470
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->playerView:Landroidx/media3/ui/PlayerView;

    if-nez v0, :cond_0

    return-void

    .line 1474
    :cond_0
    iget v1, p0, Lcom/iptv/tvplayer/MainActivity;->resizeMode:I

    if-nez v1, :cond_1

    const/4 v1, 0x3

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 1478
    :goto_0
    invoke-virtual {v0, v1}, Landroidx/media3/ui/PlayerView;->setResizeMode(I)V

    .line 1479
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->applyWindowMode()V

    return-void
.end method

.method private applyWindowMode()V
    .locals 8

    .line 6236
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->playerView:Landroidx/media3/ui/PlayerView;

    if-nez v0, :cond_0

    return-void

    .line 6239
    :cond_0
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 6240
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 6241
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->playerView:Landroidx/media3/ui/PlayerView;

    invoke-virtual {v2}, Landroidx/media3/ui/PlayerView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    if-eqz v2, :cond_1

    .line 6242
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v3

    if-lez v3, :cond_1

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v3

    if-lez v3, :cond_1

    .line 6243
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 6244
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v1

    .line 6246
    :cond_1
    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->windowMode:Z

    const v3, 0x3f28f5c3    # 0.66f

    int-to-float v0, v0

    if-eqz v2, :cond_2

    mul-float v0, v0, v3

    :cond_2
    int-to-float v1, v1

    if-eqz v2, :cond_3

    mul-float v1, v1, v3

    .line 6248
    :cond_3
    iget v3, p0, Lcom/iptv/tvplayer/MainActivity;->resizeMode:I

    const/4 v4, 0x0

    const/4 v5, 0x2

    if-ne v3, v5, :cond_4

    const v3, 0x3fe38e39

    goto :goto_0

    :cond_4
    const/4 v6, 0x3

    if-ne v3, v6, :cond_5

    const v3, 0x3faaaaab

    goto :goto_0

    :cond_5
    const/4 v3, 0x0

    :goto_0
    cmpl-float v4, v3, v4

    if-lez v4, :cond_6

    float-to-int v0, v0

    int-to-float v2, v0

    div-float/2addr v2, v3

    .line 6253
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-float v4, v2

    cmpl-float v4, v4, v1

    if-lez v4, :cond_8

    float-to-int v2, v1

    int-to-float v0, v2

    mul-float v0, v0, v3

    .line 6256
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_1

    :cond_6
    if-eqz v2, :cond_7

    float-to-int v0, v0

    float-to-int v2, v1

    goto :goto_1

    :cond_7
    const/4 v0, -0x1

    const/4 v2, -0x1

    .line 6265
    :cond_8
    :goto_1
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v1, :cond_9

    new-array v1, v3, [Landroid/view/View;

    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->playerView:Landroidx/media3/ui/PlayerView;

    aput-object v3, v1, v4

    goto :goto_2

    .line 6266
    :cond_9
    new-array v5, v5, [Landroid/view/View;

    iget-object v6, p0, Lcom/iptv/tvplayer/MainActivity;->playerView:Landroidx/media3/ui/PlayerView;

    aput-object v6, v5, v4

    aput-object v1, v5, v3

    move-object v1, v5

    .line 6267
    :goto_2
    array-length v3, v1

    :goto_3
    if-ge v4, v3, :cond_c

    aget-object v5, v1, v4

    if-nez v5, :cond_a

    goto :goto_4

    .line 6271
    :cond_a
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 6272
    instance-of v7, v6, Landroid/widget/FrameLayout$LayoutParams;

    if-nez v7, :cond_b

    goto :goto_4

    .line 6275
    :cond_b
    check-cast v6, Landroid/widget/FrameLayout$LayoutParams;

    .line 6276
    iput v0, v6, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 6277
    iput v2, v6, Landroid/widget/FrameLayout$LayoutParams;->height:I

    const/16 v7, 0x11

    .line 6278
    iput v7, v6, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 6279
    invoke-virtual {v5, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_c
    return-void
.end method

.method private assignNumbers()V
    .locals 11

    .line 5800
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 5801
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 5802
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/iptv/tvplayer/Channel;

    .line 5803
    iget-object v4, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    if-eqz v4, :cond_0

    iget-object v4, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->hiddenGroups:Ljava/util/Set;

    iget-object v5, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    .line 5804
    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v4, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 5805
    iget-object v3, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 5809
    :cond_1
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->nameNo:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    .line 5810
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v5, "\u0001"

    if-eqz v4, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 5811
    iget-object v6, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/iptv/tvplayer/Channel;

    .line 5812
    iget-object v8, v7, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v8, :cond_3

    iget-object v8, v7, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    goto :goto_1

    .line 5815
    :cond_4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v7, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 5816
    invoke-virtual {v0, v8}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_5

    add-int/lit8 v3, v3, 0x1

    .line 5817
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v0, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5819
    :cond_5
    iget-object v9, p0, Lcom/iptv/tvplayer/MainActivity;->nameNo:Ljava/util/HashMap;

    iget-object v10, v7, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3

    .line 5820
    iget-object v9, p0, Lcom/iptv/tvplayer/MainActivity;->nameNo:Ljava/util/HashMap;

    iget-object v7, v7, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v9, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 5824
    :cond_6
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_7
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v6, ""

    if-eqz v4, :cond_d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/iptv/tvplayer/Channel;

    .line 5825
    iget-object v7, v4, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-nez v7, :cond_8

    goto :goto_2

    .line 5828
    :cond_8
    iget-object v7, v4, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    const/4 v8, 0x1

    if-eqz v7, :cond_a

    iget-object v7, v4, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_9

    goto :goto_3

    :cond_9
    const/4 v7, 0x0

    goto :goto_4

    :cond_a
    :goto_3
    const/4 v7, 0x1

    .line 5829
    :goto_4
    iget-object v9, v4, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    if-eqz v9, :cond_b

    iget-object v9, p0, Lcom/iptv/tvplayer/MainActivity;->hiddenGroups:Ljava/util/Set;

    iget-object v10, v4, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-interface {v9, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b

    goto :goto_5

    :cond_b
    const/4 v8, 0x0

    .line 5830
    :goto_5
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v4, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    if-nez v10, :cond_c

    goto :goto_6

    :cond_c
    iget-object v6, v4, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    :goto_6
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v4, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    if-eqz v7, :cond_7

    if-nez v8, :cond_7

    .line 5831
    invoke-virtual {v0, v6}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    add-int/lit8 v3, v3, 0x1

    .line 5832
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5833
    iget-object v6, p0, Lcom/iptv/tvplayer/MainActivity;->nameNo:Ljava/util/HashMap;

    iget-object v7, v4, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    .line 5834
    iget-object v6, p0, Lcom/iptv/tvplayer/MainActivity;->nameNo:Ljava/util/HashMap;

    iget-object v4, v4, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v4, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 5838
    :cond_d
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/iptv/tvplayer/Channel;

    .line 5839
    iget-object v4, v3, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-nez v4, :cond_e

    const/4 v4, 0x0

    goto :goto_9

    .line 5840
    :cond_e
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    if-nez v7, :cond_f

    move-object v7, v6

    goto :goto_8

    :cond_f
    iget-object v7, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    :goto_8
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v3, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    :goto_9
    if-nez v4, :cond_10

    .line 5841
    iget-object v7, v3, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v7, :cond_10

    .line 5842
    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->nameNo:Ljava/util/HashMap;

    iget-object v7, v3, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    :cond_10
    if-nez v4, :cond_11

    const/4 v4, 0x0

    goto :goto_a

    .line 5844
    :cond_11
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    :goto_a
    iput v4, v3, Lcom/iptv/tvplayer/Channel;->no:I

    goto :goto_7

    :cond_12
    return-void
.end method

.method private audio()Landroid/media/AudioManager;
    .locals 1

    .line 4997
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    return-object v0
.end method

.method private autoBoot()Z
    .locals 3

    .line 6571
    const-string v0, "iptv"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "autoBoot"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private bailWebPage(Ljava/lang/String;)V
    .locals 2

    .line 7386
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-nez v0, :cond_0

    return-void

    .line 7389
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5b98\u7f51\u9875\u53f0\u6807\u4e0d\u7b26\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v1, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u2192 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u2192 \u6362\u7ebf\u8def"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PLAY"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7390
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\uff0c\u6362\u7ebf\u8def"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 7391
    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->webPageMode:Z

    const/4 v0, 0x1

    .line 7392
    iput-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->webPageFailed:Z

    .line 7393
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v1, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    iput-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->webPageFailedFor:Ljava/lang/String;

    .line 7394
    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->markWebFail(Z)V

    .line 7395
    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->useOfficial:Z

    .line 7396
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    invoke-direct {p0, p1, v0}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    return-void
.end method

.method private bindScrollVolume(Landroid/view/View;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 4960
    :cond_0
    new-instance v0, Lcom/iptv/tvplayer/MainActivity$64;

    invoke-direct {v0, p0}, Lcom/iptv/tvplayer/MainActivity$64;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnGenericMotionListener(Landroid/view/View$OnGenericMotionListener;)V

    return-void
.end method

.method private static boundaryOk(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    .line 6732
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-gt v0, v1, :cond_0

    move-object v0, p0

    goto :goto_0

    :cond_0
    move-object v0, p1

    .line 6733
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v1, v2, :cond_1

    move-object p0, p1

    .line 6734
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    const/4 v1, 0x0

    if-nez p1, :cond_5

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_1

    .line 6737
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-lt p1, v2, :cond_3

    return v3

    .line 6740
    :cond_3
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr p1, v3

    invoke-virtual {v0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    .line 6741
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    .line 6742
    invoke-static {p1}, Ljava/lang/Character;->isDigit(C)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-static {p0}, Ljava/lang/Character;->isDigit(C)Z

    move-result p0

    if-nez p0, :cond_5

    :cond_4
    const/4 v1, 0x1

    :cond_5
    :goto_1
    return v1
.end method

.method private bridgeInstalled()Z
    .locals 3

    .line 7671
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->bridgeOk:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    .line 7672
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    .line 7676
    :try_start_0
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "com.peasun.aispeechgl"

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x1

    .line 7680
    :catchall_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->bridgeOk:Ljava/lang/Boolean;

    return v0
.end method

.method private buildDigitOverlay()V
    .locals 7

    .line 5054
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    return-void

    .line 5057
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    .line 5058
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 5059
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 5060
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    sget v3, Lcom/iptv/tvplayer/R$drawable;->digit_bg:I

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 5061
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    const/16 v3, 0x30

    invoke-direct {p0, v3}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x16

    invoke-direct {p0, v5}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result v3

    const/16 v6, 0x18

    invoke-direct {p0, v6}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v0, v4, v5, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 5062
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    const/16 v3, 0xdc

    invoke-direct {p0, v3}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setMinimumWidth(I)V

    .line 5063
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 5065
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitNumView:Landroid/widget/TextView;

    const/high16 v3, 0x42800000    # 64.0f

    .line 5066
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 5067
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitNumView:Landroid/widget/TextView;

    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5068
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitNumView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 5069
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitNumView:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 5070
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitNumView:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 5071
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->digitNumView:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5073
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitNameView:Landroid/widget/TextView;

    .line 5074
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v0, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0xa

    .line 5077
    invoke-direct {p0, v4}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 5078
    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->digitNameView:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 5079
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitNameView:Landroid/widget/TextView;

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 5080
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitNameView:Landroid/widget/TextView;

    const v4, -0x904b01

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5081
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitNameView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 5082
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitNameView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 5083
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->digitNameView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5085
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x1f4

    .line 5086
    invoke-direct {p0, v1}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {v0, v1, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const v1, 0x1020002

    .line 5089
    invoke-virtual {p0, v1}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 5091
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    const/16 v1, 0x10

    invoke-direct {p0, v1}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setElevation(F)V

    return-void
.end method

.method private buildPlayer()Landroidx/media3/exoplayer/ExoPlayer;
    .locals 4

    .line 1377
    new-instance v0, Landroidx/media3/datasource/okhttp/OkHttpDataSource$Factory;

    .line 1378
    invoke-static {}, Lcom/iptv/tvplayer/HttpUtil;->mediaClient()Lokhttp3/OkHttpClient;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/media3/datasource/okhttp/OkHttpDataSource$Factory;-><init>(Lokhttp3/Call$Factory;)V

    .line 1380
    new-instance v1, Landroidx/media3/exoplayer/DefaultRenderersFactory;

    invoke-direct {v1, p0}, Landroidx/media3/exoplayer/DefaultRenderersFactory;-><init>(Landroid/content/Context;)V

    .line 1382
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->allowDecoderFallback()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroidx/media3/exoplayer/DefaultRenderersFactory;->setEnableDecoderFallback(Z)Landroidx/media3/exoplayer/DefaultRenderersFactory;

    move-result-object v1

    .line 1383
    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->softDecode:Z

    if-eqz v2, :cond_0

    .line 1384
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$29;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$29;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v1, v2}, Landroidx/media3/exoplayer/DefaultRenderersFactory;->setMediaCodecSelector(Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;)Landroidx/media3/exoplayer/DefaultRenderersFactory;

    .line 1409
    :cond_0
    new-instance v2, Lcom/iptv/tvplayer/MainActivity$30;

    const/4 v3, 0x6

    invoke-direct {v2, p0, v3}, Lcom/iptv/tvplayer/MainActivity$30;-><init>(Lcom/iptv/tvplayer/MainActivity;I)V

    .line 1418
    new-instance v3, Landroidx/media3/exoplayer/source/DefaultMediaSourceFactory;

    invoke-direct {v3, v0}, Landroidx/media3/exoplayer/source/DefaultMediaSourceFactory;-><init>(Landroidx/media3/datasource/DataSource$Factory;)V

    .line 1419
    invoke-virtual {v3, v2}, Landroidx/media3/exoplayer/source/DefaultMediaSourceFactory;->setLoadErrorHandlingPolicy(Landroidx/media3/exoplayer/upstream/LoadErrorHandlingPolicy;)Landroidx/media3/exoplayer/source/DefaultMediaSourceFactory;

    .line 1421
    new-instance v0, Landroidx/media3/exoplayer/ExoPlayer$Builder;

    invoke-direct {v0, p0}, Landroidx/media3/exoplayer/ExoPlayer$Builder;-><init>(Landroid/content/Context;)V

    .line 1422
    invoke-virtual {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setRenderersFactory(Landroidx/media3/exoplayer/RenderersFactory;)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v0

    .line 1423
    invoke-virtual {v0, v3}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setMediaSourceFactory(Landroidx/media3/exoplayer/source/MediaSource$Factory;)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v0

    new-instance v1, Landroidx/media3/exoplayer/DefaultLivePlaybackSpeedControl$Builder;

    invoke-direct {v1}, Landroidx/media3/exoplayer/DefaultLivePlaybackSpeedControl$Builder;-><init>()V

    const v2, 0x3f7851ec    # 0.97f

    .line 1427
    invoke-virtual {v1, v2}, Landroidx/media3/exoplayer/DefaultLivePlaybackSpeedControl$Builder;->setFallbackMinPlaybackSpeed(F)Landroidx/media3/exoplayer/DefaultLivePlaybackSpeedControl$Builder;

    move-result-object v1

    const v2, 0x3f866666    # 1.05f

    .line 1428
    invoke-virtual {v1, v2}, Landroidx/media3/exoplayer/DefaultLivePlaybackSpeedControl$Builder;->setFallbackMaxPlaybackSpeed(F)Landroidx/media3/exoplayer/DefaultLivePlaybackSpeedControl$Builder;

    move-result-object v1

    const/high16 v2, 0x3f000000    # 0.5f

    .line 1429
    invoke-virtual {v1, v2}, Landroidx/media3/exoplayer/DefaultLivePlaybackSpeedControl$Builder;->setMinPossibleLiveOffsetSmoothingFactor(F)Landroidx/media3/exoplayer/DefaultLivePlaybackSpeedControl$Builder;

    move-result-object v1

    .line 1430
    invoke-virtual {v1}, Landroidx/media3/exoplayer/DefaultLivePlaybackSpeedControl$Builder;->build()Landroidx/media3/exoplayer/DefaultLivePlaybackSpeedControl;

    move-result-object v1

    .line 1425
    invoke-virtual {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setLivePlaybackSpeedControl(Landroidx/media3/exoplayer/LivePlaybackSpeedControl;)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v0

    .line 1431
    invoke-virtual {v0}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->build()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    .line 1432
    new-instance v1, Lcom/iptv/tvplayer/MainActivity$31;

    invoke-direct {v1, p0}, Lcom/iptv/tvplayer/MainActivity$31;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->addListener(Landroidx/media3/common/Player$Listener;)V

    return-object v0
.end method

.method private buildVoiceGrammar()Ljava/util/List;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1772
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 1773
    const-string v16, "\u6682\u505c"

    const-string v17, "\u5237\u65b0"

    const-string v2, "\u4e0a\u4e00\u4e2a"

    const-string v3, "\u4e0b\u4e00\u4e2a"

    const-string v4, "\u4e0a\u4e00\u53f0"

    const-string v5, "\u4e0b\u4e00\u53f0"

    const-string v6, "\u6362\u53f0"

    const-string v7, "\u58f0\u97f3\u5927\u70b9"

    const-string v8, "\u58f0\u97f3\u5c0f\u70b9"

    const-string v9, "\u5927\u58f0\u70b9"

    const-string v10, "\u5c0f\u58f0\u70b9"

    const-string v11, "\u8c03\u5927"

    const-string v12, "\u8c03\u5c0f"

    const-string v13, "\u9759\u97f3"

    const-string v14, "\u53d6\u6d88\u9759\u97f3"

    const-string v15, "\u64ad\u653e"

    filled-new-array/range {v2 .. v17}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/16 v5, 0x10

    if-ge v4, v5, :cond_0

    .line 1775
    aget-object v5, v2, v4

    .line 1776
    invoke-virtual {v1, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    :goto_1
    const/16 v4, 0x14

    if-gt v2, v4, :cond_1

    .line 1779
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u4e2d\u592e"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v2}, Lcom/iptv/tvplayer/MainActivity;->cnNum(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\u53f0"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 1780
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {v0, v2}, Lcom/iptv/tvplayer/MainActivity;->cnNum(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 1781
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "\u592e\u89c6"

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v2}, Lcom/iptv/tvplayer/MainActivity;->cnNum(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 1783
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "CCTV"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1788
    :cond_1
    const-string v21, "\u8d2d\u7269"

    const-string v22, "\u751f\u6d3b"

    const-string v4, "\u5c11\u513f"

    const-string v5, "\u4f53\u80b2"

    const-string v6, "\u5f71\u89c6"

    const-string v7, "\u7535\u5f71"

    const-string v8, "\u65b0\u95fb"

    const-string v9, "\u6559\u80b2"

    const-string v10, "\u6587\u65c5"

    const-string v11, "\u7efc\u827a"

    const-string v12, "\u7eaa\u5f55"

    const-string v13, "\u97f3\u4e50"

    const-string v14, "\u620f\u66f2"

    const-string v15, "\u519c\u4e1a"

    const-string v16, "\u519b\u4e8b"

    const-string v17, "\u8d22\u7ecf"

    const-string v18, "\u6cd5\u6cbb"

    const-string v19, "\u52a8\u6f2b"

    const-string v20, "\u5361\u901a"

    filled-new-array/range {v4 .. v22}, [Ljava/lang/String;

    move-result-object v2

    .line 1791
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    :goto_2
    const/16 v5, 0x13

    if-ge v3, v5, :cond_2

    .line 1792
    aget-object v5, v2, v3

    .line 1793
    invoke-virtual {v4, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 1795
    :cond_2
    iget-object v2, v0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/iptv/tvplayer/Channel;

    .line 1796
    iget-object v5, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    if-eqz v5, :cond_3

    .line 1797
    iget-object v3, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 1798
    invoke-virtual {v4, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1799
    invoke-virtual {v1, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 1805
    :cond_4
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1806
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 1807
    iget-object v4, v0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_5
    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/iptv/tvplayer/Channel;

    .line 1808
    iget-object v6, v5, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v6, :cond_5

    iget-object v6, v5, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_6

    goto :goto_4

    .line 1811
    :cond_6
    iget-object v5, v5, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 1812
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_7

    goto :goto_4

    .line 1815
    :cond_7
    invoke-virtual {v3, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 1816
    invoke-virtual {v1, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 1818
    :cond_8
    const-string v6, "(\u9891\u9053|\u9ad8\u6e05|\u8d85\u6e05|\u6807\u6e05|HD|hd|4K|8K|1080|720)+$"

    const-string v7, ""

    .line 1819
    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 1820
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x2

    if-lt v5, v7, :cond_5

    .line 1821
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 1824
    :cond_9
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1825
    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->size()I

    move-result v4

    const/16 v5, 0x384

    if-lt v4, v5, :cond_a

    goto :goto_6

    .line 1828
    :cond_a
    invoke-virtual {v1, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 1830
    :cond_b
    :goto_6
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v2
.end method

.method private cachedYspUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 3274
    :cond_0
    const-string v1, "iptv"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "yspc_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    return-object v0

    :cond_1
    const/16 v1, 0x7c

    .line 3278
    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-gtz v1, :cond_2

    return-object v0

    :cond_2
    add-int/lit8 v3, v1, 0x1

    .line 3283
    :try_start_0
    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 3284
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    sub-long/2addr v5, v3

    const-wide/32 v3, 0xa4cb80

    cmp-long v7, v5, v3

    if-lez v7, :cond_3

    return-object v0

    .line 3290
    :cond_3
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catch_0
    return-object v0
.end method

.method private canTakeVoiceHold()Z
    .locals 2

    .line 7616
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceCmd:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 7621
    :cond_0
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceBySharjeck:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->sharjeckUsable()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 7625
    :cond_1
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/iptv/tvplayer/MenuOverlay;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 7628
    :cond_2
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->searchBox:Landroid/widget/EditText;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/widget/EditText;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_3

    return v1

    :cond_3
    const/4 v0, 0x1

    return v0
.end method

.method private clearAllData()V
    .locals 9

    .line 6545
    const-string v0, "iptv"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 6547
    const-string v2, "src"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 6548
    const-string v5, "srcBak"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 6549
    const-string v6, "https://epg.pw/xmltv/epg_CN.xml"

    const-string v7, "epgUrl"

    invoke-interface {v0, v7, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 6550
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6551
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 6552
    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 6553
    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 6554
    invoke-interface {v0, v7, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 6555
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 6556
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->epgMatchCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 6557
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->loadSettings()V

    .line 6558
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->applyDecoderMode()V

    .line 6559
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->applyResize()V

    .line 6560
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->applyWindowMode()V

    .line 6561
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->applyClock()V

    .line 6562
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->adapterSetEpg()V

    .line 6563
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->tvMode:Z

    if-eqz v0, :cond_1

    .line 6564
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->showListOnStart:Z

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 6566
    :cond_1
    const-string v0, "\u5df2\u6062\u590d\u9ed8\u8ba4\u8bbe\u7f6e\uff08\u6e90\u5730\u5740\u548c EPG \u4fdd\u7559\uff09"

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    .line 6567
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->reloadFromPref()V

    return-void
.end method

.method private clearPresignCache()V
    .locals 4

    .line 3294
    const-string v0, "iptv"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 3295
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 3296
    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 3297
    const-string v3, "yspc_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 3298
    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 3301
    :cond_1
    const-string v0, "presign_at"

    invoke-interface {v1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private cnNum(I)Ljava/lang/String;
    .locals 10

    .line 1834
    const-string v8, "\u516b"

    const-string v9, "\u4e5d"

    const-string v0, "\u96f6"

    const-string v1, "\u4e00"

    const-string v2, "\u4e8c"

    const-string v3, "\u4e09"

    const-string v4, "\u56db"

    const-string v5, "\u4e94"

    const-string v6, "\u516d"

    const-string v7, "\u4e03"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    if-ge p1, v1, :cond_0

    .line 1836
    aget-object p1, v0, p1

    return-object p1

    :cond_0
    const/16 v2, 0x14

    .line 1838
    const-string v3, ""

    const-string v4, "\u5341"

    if-ge p1, v2, :cond_2

    .line 1839
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    rem-int/2addr p1, v1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    aget-object v3, v0, p1

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1841
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit8 v5, p1, 0xa

    aget-object v5, v0, v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    rem-int/2addr p1, v1

    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    aget-object v3, v0, p1

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private collectSources(Lcom/iptv/tvplayer/Channel;)V
    .locals 8

    .line 3524
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 3525
    iput v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    if-nez p1, :cond_0

    return-void

    .line 3529
    :cond_0
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/iptv/tvplayer/Channel;

    .line 3530
    iget-object v3, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    iget-object v4, v2, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 3537
    :cond_1
    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->mergeAllLines:Z

    if-nez v3, :cond_2

    iget-object v3, p1, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    iget-object v4, v2, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/iptv/tvplayer/MainActivity;->sameGroup(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    .line 3542
    :cond_2
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3544
    :cond_3
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 3545
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3550
    :cond_4
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->extraLines:Ljava/util/Map;

    iget-object v2, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_9

    .line 3551
    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->mergeAllLines:Z

    if-nez v2, :cond_5

    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->borrowSrc:Z

    if-eqz v2, :cond_9

    .line 3552
    :cond_5
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 3554
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/iptv/tvplayer/Channel;

    .line 3555
    iget-object v5, v4, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    if-eqz v5, :cond_7

    iget-object v4, v4, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_1

    :cond_8
    if-eqz v2, :cond_6

    .line 3561
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    new-instance v4, Lcom/iptv/tvplayer/Channel;

    iget-object v5, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    iget-object v6, p1, Lcom/iptv/tvplayer/Channel;->logo:Ljava/lang/String;

    iget-object v7, p1, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-direct {v4, v5, v6, v7, v2}, Lcom/iptv/tvplayer/Channel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 3567
    :cond_9
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->smartPick:Z

    if-eqz v1, :cond_a

    .line 3568
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    new-instance v2, Lcom/iptv/tvplayer/MainActivity$49;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$49;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 3590
    :cond_a
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    if-gez v1, :cond_c

    .line 3591
    iget-object v2, p1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    if-eqz v2, :cond_c

    iget-object v2, p1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_c

    const/4 v2, 0x0

    .line 3592
    :goto_2
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_c

    .line 3593
    iget-object v3, p1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/iptv/tvplayer/Channel;

    iget-object v4, v4, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    move v1, v2

    goto :goto_3

    :cond_b
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_c
    :goto_3
    if-ltz v1, :cond_d

    .line 3600
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    .line 3606
    :cond_d
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->mergeAllLines:Z

    const-string v2, ""

    if-nez v1, :cond_16

    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->borrowGroup:Z

    if-eqz v1, :cond_16

    .line 3607
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->probeLines:Ljava/util/Map;

    iget-object v3, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_e

    .line 3609
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3610
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->probeLines:Ljava/util/Map;

    iget-object v4, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3612
    :cond_e
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_f
    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_15

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/iptv/tvplayer/Channel;

    .line 3613
    iget-object v5, v4, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v5, :cond_f

    iget-object v5, v4, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    iget-object v6, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_f

    iget-object v5, p1, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    iget-object v6, v4, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-static {v5, v6}, Lcom/iptv/tvplayer/MainActivity;->sameGroup(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_10

    goto :goto_4

    .line 3616
    :cond_10
    iget-object v5, v4, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    if-nez v5, :cond_11

    move-object v4, v2

    goto :goto_5

    :cond_11
    iget-object v4, v4, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    .line 3617
    :goto_5
    const-string v5, "http"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_f

    const-string v5, "/relay/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_f

    const-string v5, "/proxy/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_12

    goto :goto_4

    .line 3621
    :cond_12
    iget-object v5, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_13
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_14

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/iptv/tvplayer/Channel;

    .line 3622
    iget-object v6, v6, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_13

    goto :goto_4

    .line 3627
    :cond_14
    invoke-interface {v1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_f

    .line 3628
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 3631
    :cond_15
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 3632
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->probeLines:Ljava/util/Map;

    iget-object v3, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3637
    :cond_16
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 3638
    const-string v3, "\u53f0="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u7ec4="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u7ebf\u8def\u6570="

    .line 3639
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " merge="

    .line 3640
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->mergeAllLines:Z

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " smart="

    .line 3641
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->smartPick:Z

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " \u547d\u4e2d="

    .line 3642
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 p1, 0x0

    .line 3643
    :goto_6
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge p1, v3, :cond_19

    .line 3644
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/iptv/tvplayer/Channel;

    iget-object v3, v3, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    if-nez v3, :cond_17

    move-object v3, v2

    goto :goto_7

    :cond_17
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/iptv/tvplayer/Channel;

    iget-object v3, v3, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    .line 3645
    :goto_7
    const-string v4, "\n  ["

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, p1, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "] \u7ec4="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    .line 3646
    invoke-interface {v5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/iptv/tvplayer/Channel;

    iget-object p1, p1, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u731c="

    .line 3647
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Lcom/iptv/tvplayer/MainActivity;->isGuessedOnly(Ljava/lang/String;)Z

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " "

    .line 3648
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v5, 0x5a

    if-le p1, v5, :cond_18

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "..."

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_18
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move p1, v4

    goto :goto_6

    .line 3650
    :cond_19
    const-string p1, "LINE"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private commitDigitNow()Z
    .locals 2

    .line 5187
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitBuf:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 5190
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->digitCommit:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 5191
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitCommit:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    const/4 v0, 0x1

    return v0
.end method

.method private confirmClearData()V
    .locals 3

    .line 6530
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u6e05\u9664\u6570\u636e"

    .line 6531
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u4f1a\u628a\u754c\u9762\u5f00\u5173\u3001\u89e3\u7801\u65b9\u5f0f\u3001\u8d85\u65f6\u7b49\u5168\u90e8\u6062\u590d\u6210\u51fa\u5382\u9ed8\u8ba4\uff0c\u6e90\u5730\u5740\u548c EPG \u5730\u5740\u4f1a\u4fdd\u7559\u3002\u786e\u5b9a\u5417\uff1f"

    .line 6532
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/iptv/tvplayer/MainActivity$75;

    invoke-direct {v1, p0}, Lcom/iptv/tvplayer/MainActivity$75;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    .line 6534
    const-string v2, "\u786e\u5b9a\u6e05\u9664"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 6540
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 6541
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private decoderSetLabel()Ljava/lang/String;
    .locals 3

    .line 5592
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->decoderMode:I

    const-string v1, "Exo\u8f6f\u89e3"

    if-eqz v0, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_3

    const/4 v2, 0x3

    if-eq v0, v2, :cond_3

    const/4 v2, 0x6

    if-eq v0, v2, :cond_2

    const/4 v1, 0x7

    if-eq v0, v1, :cond_1

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    .line 5608
    const-string v0, "Exo\u786c\u89e3"

    return-object v0

    .line 5603
    :cond_0
    const-string v0, "\u7f51\u9875"

    return-object v0

    .line 5601
    :cond_1
    const-string v0, "IJK"

    return-object v0

    :cond_2
    return-object v1

    .line 5597
    :cond_3
    const-string v0, "\u7cfb\u7edf"

    return-object v0

    :cond_4
    return-object v1
.end method

.method private describe(Landroidx/media3/common/PlaybackException;)Ljava/lang/String;
    .locals 6

    .line 4611
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroidx/media3/common/PlaybackException;->getErrorCodeName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 4612
    invoke-virtual {p1}, Landroidx/media3/common/PlaybackException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-eqz p1, :cond_2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_2

    .line 4615
    const-string v3, " \u2190 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4616
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 4617
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 4618
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x50

    if-le v4, v5, :cond_0

    .line 4619
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\u2026"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 4621
    :cond_0
    const-string v4, ": "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4623
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 4626
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private doEpgMatch(Ljava/lang/String;)Lcom/iptv/tvplayer/EpgUtil$Now;
    .locals 8

    .line 6759
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->epg:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/iptv/tvplayer/EpgUtil$Now;

    if-eqz v0, :cond_0

    return-object v0

    .line 6763
    :cond_0
    invoke-static {p1}, Lcom/iptv/tvplayer/MainActivity;->normChannel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 6764
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    return-object v1

    .line 6769
    :cond_1
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->epg:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 6770
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lcom/iptv/tvplayer/MainActivity;->normChannel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 6771
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x2

    if-ge v5, v6, :cond_3

    goto :goto_0

    .line 6774
    :cond_3
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 6775
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/iptv/tvplayer/EpgUtil$Now;

    return-object p1

    .line 6777
    :cond_4
    invoke-static {p1, v4}, Lcom/iptv/tvplayer/MainActivity;->boundaryOk(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-le v5, v2, :cond_2

    .line 6778
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v1

    .line 6779
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/iptv/tvplayer/EpgUtil$Now;

    move-object v7, v2

    move v2, v1

    move-object v1, v7

    goto :goto_0

    :cond_5
    return-object v1
.end method

.method private doScrollVolume(F)V
    .locals 1

    const/4 v0, 0x2

    .line 4982
    invoke-direct {p0, p1, v0}, Lcom/iptv/tvplayer/MainActivity;->doScrollVolume(FI)V

    return-void
.end method

.method private doScrollVolume(FI)V
    .locals 2

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    if-lez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    :goto_0
    const/4 v1, 0x4

    .line 4990
    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p2, :cond_2

    .line 4992
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->stepStream(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method private doSidebarStep(I)V
    .locals 3

    .line 7975
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->searchBox:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/EditText;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 7978
    :cond_0
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->focusInNavZone()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 7981
    :cond_1
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->groupView:Landroidx/recyclerview/widget/RecyclerView;

    const-string v1, "step "

    const-string v2, "NAV"

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->groupAdapter:Lcom/iptv/tvplayer/GroupAdapter;

    if-eqz v0, :cond_2

    .line 7982
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " group, moved="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->groupAdapter:Lcom/iptv/tvplayer/GroupAdapter;

    invoke-virtual {v1, p1}, Lcom/iptv/tvplayer/GroupAdapter;->moveFocus(I)Z

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 7983
    :cond_2
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    if-eqz v0, :cond_3

    .line 7984
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " list, moved="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    invoke-virtual {v1, p1}, Lcom/iptv/tvplayer/ChannelAdapter;->moveFocus(I)Z

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 7986
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " no target"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7988
    :goto_0
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->scheduleSidebarHide()V

    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 6187
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float v0, v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private duckForVoice(Z)V
    .locals 3

    .line 1848
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->audio()Landroid/media/AudioManager;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x3

    if-eqz p1, :cond_2

    .line 1854
    :try_start_0
    iget p1, p0, Lcom/iptv/tvplayer/MainActivity;->duckPrevVolume:I

    if-gez p1, :cond_1

    .line 1855
    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result p1

    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->duckPrevVolume:I

    .line 1857
    :cond_1
    invoke-virtual {v0, v2, v1, v1}, Landroid/media/AudioManager;->setStreamVolume(III)V

    goto :goto_0

    .line 1858
    :cond_2
    iget p1, p0, Lcom/iptv/tvplayer/MainActivity;->duckPrevVolume:I

    if-ltz p1, :cond_3

    .line 1859
    invoke-virtual {v0, v2, p1, v1}, Landroid/media/AudioManager;->setStreamVolume(III)V

    const/4 p1, -0x1

    .line 1860
    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->duckPrevVolume:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    :goto_0
    return-void
.end method

.method private effEngine()I
    .locals 2

    .line 5570
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->engine:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->webToSmart:Z

    if-eqz v1, :cond_2

    .line 5571
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->autoLevel:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1

    :cond_2
    return v0
.end method

.method private endSilentRetry()V
    .locals 2

    .line 4522
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->silentOn:Z

    if-eqz v0, :cond_0

    .line 4523
    const-string v0, "PLAY"

    const-string v1, "\u753b\u9762\u5df2\u6062\u590d\uff0c\u505c\u6b62\u540e\u53f0\u91cd\u8fde"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x0

    .line 4525
    iput-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->silentOn:Z

    .line 4526
    iput v0, p0, Lcom/iptv/tvplayer/MainActivity;->silentRound:I

    const/4 v0, 0x0

    .line 4527
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->silentTarget:Ljava/lang/String;

    .line 4528
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->silentRetryTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private engineNowLabel()Ljava/lang/String;
    .locals 2

    .line 5578
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->effEngine()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    .line 5586
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->softDecode:Z

    if-eqz v0, :cond_0

    const-string v0, "Exo\u8f6f\u89e3"

    goto :goto_0

    :cond_0
    const-string v0, "Exo\u786c\u89e3"

    :goto_0
    return-object v0

    .line 5584
    :cond_1
    const-string v0, "\u7f51\u9875"

    return-object v0

    .line 5582
    :cond_2
    const-string v0, "IJK"

    return-object v0

    .line 5580
    :cond_3
    const-string v0, "\u7cfb\u7edf"

    return-object v0
.end method

.method private ensureIjk()V
    .locals 9

    .line 4159
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ijk:Ltv/danmaku/ijk/media/player/IjkMediaPlayer;

    if-eqz v0, :cond_0

    return-void

    .line 4162
    :cond_0
    new-instance v0, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;

    invoke-direct {v0}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;-><init>()V

    .line 4165
    const-string v1, "reconnect"

    const/4 v2, 0x1

    const-wide/16 v3, 0x1

    invoke-virtual {v0, v2, v1, v3, v4}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setOption(ILjava/lang/String;J)V

    .line 4167
    const-string v1, "reconnect_streamed"

    invoke-virtual {v0, v2, v1, v3, v4}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setOption(ILjava/lang/String;J)V

    .line 4169
    const-string v1, "reconnect_delay_max"

    const-wide/16 v5, 0x5

    invoke-virtual {v0, v2, v1, v5, v6}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setOption(ILjava/lang/String;J)V

    .line 4172
    const-string v1, "timeout"

    const-wide/32 v7, 0x989680

    invoke-virtual {v0, v2, v1, v7, v8}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setOption(ILjava/lang/String;J)V

    .line 4175
    const-string v1, "user_agent"

    const-string v7, "Lavf/58.29.100"

    invoke-virtual {v0, v2, v1, v7}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setOption(ILjava/lang/String;Ljava/lang/String;)V

    .line 4178
    const-string v1, "framedrop"

    const/4 v2, 0x4

    invoke-virtual {v0, v2, v1, v3, v4}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setOption(ILjava/lang/String;J)V

    .line 4180
    const-string v1, "max-fps-drop"

    invoke-virtual {v0, v2, v1, v5, v6}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setOption(ILjava/lang/String;J)V

    .line 4183
    const-string v1, "max-buffer-size"

    const-wide/32 v5, 0x400000

    invoke-virtual {v0, v2, v1, v5, v6}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setOption(ILjava/lang/String;J)V

    .line 4185
    const-string v1, "packet-buffering"

    invoke-virtual {v0, v2, v1, v3, v4}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setOption(ILjava/lang/String;J)V

    .line 4187
    const-string v1, "start-on-prepared"

    invoke-virtual {v0, v2, v1, v3, v4}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setOption(ILjava/lang/String;J)V

    .line 4190
    const-string v1, "mediacodec"

    invoke-virtual {v0, v2, v1, v3, v4}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setOption(ILjava/lang/String;J)V

    .line 4192
    const-string v1, "mediacodec-auto-rotate"

    invoke-virtual {v0, v2, v1, v3, v4}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setOption(ILjava/lang/String;J)V

    .line 4194
    const-string v1, "opensles"

    invoke-virtual {v0, v2, v1, v3, v4}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setOption(ILjava/lang/String;J)V

    .line 4197
    new-instance v1, Lcom/iptv/tvplayer/MainActivity$53;

    invoke-direct {v1, p0}, Lcom/iptv/tvplayer/MainActivity$53;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v0, v1}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setOnPreparedListener(Ltv/danmaku/ijk/media/player/IMediaPlayer$OnPreparedListener;)V

    .line 4207
    new-instance v1, Lcom/iptv/tvplayer/MainActivity$54;

    invoke-direct {v1, p0}, Lcom/iptv/tvplayer/MainActivity$54;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v0, v1}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setOnInfoListener(Ltv/danmaku/ijk/media/player/IMediaPlayer$OnInfoListener;)V

    .line 4220
    new-instance v1, Lcom/iptv/tvplayer/MainActivity$55;

    invoke-direct {v1, p0}, Lcom/iptv/tvplayer/MainActivity$55;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v0, v1}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setOnErrorListener(Ltv/danmaku/ijk/media/player/IMediaPlayer$OnErrorListener;)V

    .line 4227
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ijk:Ltv/danmaku/ijk/media/player/IjkMediaPlayer;

    return-void
.end method

.method private ensureRecognizer()V
    .locals 2

    .line 6903
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sr:Landroid/speech/SpeechRecognizer;

    if-eqz v0, :cond_0

    return-void

    .line 6907
    :cond_0
    :try_start_0
    invoke-static {p0}, Landroid/speech/SpeechRecognizer;->createSpeechRecognizer(Landroid/content/Context;)Landroid/speech/SpeechRecognizer;

    move-result-object v0

    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sr:Landroid/speech/SpeechRecognizer;

    .line 6908
    new-instance v1, Lcom/iptv/tvplayer/MainActivity$82;

    invoke-direct {v1, p0}, Lcom/iptv/tvplayer/MainActivity$82;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/speech/SpeechRecognizer;->setRecognitionListener(Landroid/speech/RecognitionListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 6969
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sr:Landroid/speech/SpeechRecognizer;

    :goto_0
    return-void
.end method

.method private epgMatch(Ljava/lang/String;)Lcom/iptv/tvplayer/EpgUtil$Now;
    .locals 2

    if-eqz p1, :cond_2

    .line 6747
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->epg:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 6750
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->epgMatchCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 6751
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->epgMatchCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/iptv/tvplayer/EpgUtil$Now;

    return-object p1

    .line 6753
    :cond_1
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->doEpgMatch(Ljava/lang/String;)Lcom/iptv/tvplayer/EpgUtil$Now;

    move-result-object v0

    .line 6754
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->epgMatchCache:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private explainFailure(Lcom/iptv/tvplayer/Channel;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 4532
    iget-object v0, p1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    .line 4538
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/iptv/tvplayer/MainActivity$63;

    invoke-direct {v1, p0, p1, p2}, Lcom/iptv/tvplayer/MainActivity$63;-><init>(Lcom/iptv/tvplayer/MainActivity;Lcom/iptv/tvplayer/Channel;Ljava/lang/String;)V

    const-string p1, "fail-probe"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 4599
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    .line 4533
    :cond_1
    :goto_0
    invoke-direct {p0, p2}, Lcom/iptv/tvplayer/MainActivity;->showFail(Ljava/lang/String;)V

    const-wide/16 p1, 0x1f40

    .line 4535
    invoke-direct {p0, p1, p2}, Lcom/iptv/tvplayer/MainActivity;->startSilentRetry(J)V

    return-void
.end method

.method private filter(Ljava/lang/String;)V
    .locals 6

    if-eqz p1, :cond_5

    .line 2645
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 2649
    :cond_0
    invoke-static {p1}, Lcom/iptv/tvplayer/VoiceCommand;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2650
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2651
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/iptv/tvplayer/Channel;

    .line 2652
    iget-object v4, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    if-eqz v4, :cond_2

    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->hiddenGroups:Ljava/util/Set;

    iget-object v5, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    .line 2655
    :cond_2
    iget-object v4, v3, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-static {v4}, Lcom/iptv/tvplayer/VoiceCommand;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 2656
    :cond_3
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2659
    :cond_4
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    invoke-virtual {p1, v1}, Lcom/iptv/tvplayer/ChannelAdapter;->submit(Ljava/util/List;)V

    .line 2660
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->status:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u7b5b\u9009\u51fa "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u4e2a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 2646
    :cond_5
    :goto_1
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->refreshList()V

    return-void
.end method

.method private filterChannels()V
    .locals 10

    .line 5925
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->assignNumbers()V

    .line 5926
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 5929
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 5930
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 5932
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/iptv/tvplayer/Channel;

    .line 5933
    iget-object v6, v5, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    if-eqz v6, :cond_1

    iget-object v6, p0, Lcom/iptv/tvplayer/MainActivity;->hiddenGroups:Ljava/util/Set;

    iget-object v7, v5, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_0

    .line 5936
    :cond_1
    iget-object v6, p0, Lcom/iptv/tvplayer/MainActivity;->currentGroup:Ljava/lang/String;

    if-nez v6, :cond_2

    .line 5937
    iget-object v6, p0, Lcom/iptv/tvplayer/MainActivity;->favs:Ljava/util/LinkedHashSet;

    iget-object v7, v5, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    goto :goto_1

    .line 5938
    :cond_2
    iget-object v7, v5, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    :goto_1
    if-eqz v6, :cond_0

    add-int/lit8 v4, v4, 0x1

    .line 5943
    iget-object v6, p0, Lcom/iptv/tvplayer/MainActivity;->currentGroup:Ljava/lang/String;

    if-nez v6, :cond_3

    .line 5947
    iget-object v6, v5, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    goto :goto_2

    .line 5949
    :cond_3
    iget-boolean v6, p0, Lcom/iptv/tvplayer/MainActivity;->mergeAllLines:Z

    if-eqz v6, :cond_4

    .line 5950
    iget-object v6, v5, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    goto :goto_2

    .line 5951
    :cond_4
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v5, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\u0001"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v5, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 5953
    :goto_2
    invoke-virtual {v1, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5

    .line 5954
    iget-object v7, p0, Lcom/iptv/tvplayer/MainActivity;->currentGroup:Ljava/lang/String;

    if-nez v7, :cond_0

    .line 5955
    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    if-eqz v6, :cond_0

    .line 5956
    iget-object v7, v5, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    iget-object v8, v5, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-direct {p0, v7, v8}, Lcom/iptv/tvplayer/MainActivity;->lineCountOf(Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    .line 5957
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/iptv/tvplayer/Channel;

    iget-object v8, v8, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/iptv/tvplayer/Channel;

    iget-object v9, v9, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-direct {p0, v8, v9}, Lcom/iptv/tvplayer/MainActivity;->lineCountOf(Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    if-le v7, v8, :cond_0

    .line 5958
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-interface {v0, v6, v5}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 5963
    :cond_5
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5964
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 5967
    :cond_6
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/ChannelAdapter;->submit(Ljava/util/List;)V

    .line 5968
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->usingBak2:Z

    if-eqz v2, :cond_7

    const-string v2, "\u5907\u7528\u6e90 2"

    goto :goto_3

    :cond_7
    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->usingBackup:Z

    if-eqz v2, :cond_8

    const-string v2, "\u5907\u7528\u6e90"

    goto :goto_3

    :cond_8
    const-string v2, "\u4e3b\u6e90"

    :goto_3
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5969
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u4e2a\u9891\u9053"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 5970
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->currentGroup:Ljava/lang/String;

    if-nez v3, :cond_9

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_9

    .line 5971
    const-string v1, "\u6536\u85cf\u5939\u662f\u7a7a\u7684 \u00b7 \u5728\u9891\u9053\u4e0a\u957f\u6309 OK \u5c31\u80fd\u6536\u85cf"

    .line 5973
    :cond_9
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->status:Landroid/widget/TextView;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-le v4, v5, :cond_a

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u6761\u7ebf\u8def"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_a
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5976
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->initialFocusDone:Z

    if-nez v1, :cond_b

    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->tvMode:Z

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_b

    .line 5977
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    const/4 v0, 0x1

    .line 5978
    iput-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->initialFocusDone:Z

    .line 5979
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->focusCurrentChannel()V

    :cond_b
    return-void
.end method

.method private findByGroupName(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Lcom/iptv/tvplayer/Channel;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/iptv/tvplayer/Channel;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/iptv/tvplayer/Channel;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p3, :cond_0

    return-object v0

    .line 2458
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iptv/tvplayer/Channel;

    .line 2459
    iget-object v2, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    if-eqz p2, :cond_4

    .line 2462
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_1

    .line 2465
    :cond_3
    iget-object v2, v1, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    :cond_4
    :goto_1
    return-object v0
.end method

.method private findByName(Ljava/util/List;Ljava/lang/String;)Lcom/iptv/tvplayer/Channel;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/iptv/tvplayer/Channel;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/iptv/tvplayer/Channel;"
        }
    .end annotation

    .line 2473
    invoke-direct {p0, p1, p2}, Lcom/iptv/tvplayer/MainActivity;->findByNameExact(Ljava/util/List;Ljava/lang/String;)Lcom/iptv/tvplayer/Channel;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 2479
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/iptv/tvplayer/MainActivity;->findByNameFuzzy(Ljava/util/List;Ljava/lang/String;)Lcom/iptv/tvplayer/Channel;

    move-result-object p1

    return-object p1
.end method

.method private findByNameExact(Ljava/util/List;Ljava/lang/String;)Lcom/iptv/tvplayer/Channel;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/iptv/tvplayer/Channel;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/iptv/tvplayer/Channel;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return-object v0

    .line 2549
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, -0x1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/iptv/tvplayer/Channel;

    .line 2550
    iget-object v4, v3, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_0

    .line 2554
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :cond_3
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/iptv/tvplayer/Channel;

    .line 2555
    iget-object v7, v6, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v7, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    iget-object v7, v6, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    if-nez v7, :cond_4

    iget-object v6, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    if-nez v6, :cond_3

    goto :goto_2

    :cond_4
    iget-object v6, v6, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    iget-object v7, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    .line 2556
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_5
    if-le v5, v2, :cond_1

    move-object v0, v3

    move v2, v5

    goto :goto_0

    :cond_6
    return-object v0
.end method

.method private findByNameFuzzy(Ljava/util/List;Ljava/lang/String;)Lcom/iptv/tvplayer/Channel;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/iptv/tvplayer/Channel;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/iptv/tvplayer/Channel;"
        }
    .end annotation

    .line 2512
    invoke-static {p2}, Lcom/iptv/tvplayer/MainActivity;->voiceKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 2513
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 2518
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v2, 0x0

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/iptv/tvplayer/Channel;

    .line 2519
    iget-object v4, v3, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-static {v4}, Lcom/iptv/tvplayer/MainActivity;->voiceKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2520
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_0

    .line 2524
    :cond_2
    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/16 v4, 0x64

    goto :goto_1

    .line 2526
    :cond_3
    invoke-virtual {v4, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const/16 v6, 0x14

    if-eqz v5, :cond_4

    .line 2527
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    rsub-int/lit8 v4, v4, 0x50

    goto :goto_1

    .line 2528
    :cond_4
    invoke-virtual {v4, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 2529
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    rsub-int/lit8 v4, v4, 0x3c

    goto :goto_1

    .line 2530
    :cond_5
    invoke-virtual {p2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x2

    if-lt v5, v7, :cond_6

    .line 2531
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v5, v4

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    rsub-int/lit8 v4, v4, 0x28

    goto :goto_1

    :cond_6
    const/4 v4, 0x0

    :goto_1
    if-le v4, v2, :cond_1

    move-object v1, v3

    move v2, v4

    goto :goto_0

    :cond_7
    return-object v1
.end method

.method private findByNumber(I)Lcom/iptv/tvplayer/Channel;
    .locals 4

    const/4 v0, 0x0

    if-gtz p1, :cond_0

    return-object v0

    .line 5900
    :cond_0
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/iptv/tvplayer/Channel;

    .line 5901
    iget v3, v2, Lcom/iptv/tvplayer/Channel;->no:I

    if-ne v3, p1, :cond_1

    return-object v2

    :cond_2
    return-object v0
.end method

.method private findChannelByName(Ljava/lang/String;)Lcom/iptv/tvplayer/Channel;
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 3377
    :cond_0
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/iptv/tvplayer/Channel;

    .line 3378
    iget-boolean v3, v2, Lcom/iptv/tvplayer/Channel;->ysp:Z

    if-nez v3, :cond_1

    iget-object v3, v2, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return-object v2

    :cond_2
    return-object v0
.end method

.method private stallNow()Z
    .locals 6

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ijk:Ltv/danmaku/ijk/media/player/IjkMediaPlayer;

    if-eqz v0, :try_exo

    invoke-virtual {v0}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->isPlaying()Z

    move-result v1

    if-nez v1, :try_exo

    invoke-virtual {v0}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->getCurrentPosition()J

    move-result-wide v4

    goto :compare

    :try_exo
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    if-eqz v0, :no_stall

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result v1

    if-nez v1, :no_stall

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v4

    :compare
    iget-wide v2, p0, Lcom/iptv/tvplayer/MainActivity;->lastPos:J

    cmp-long v0, v4, v2

    if-nez v0, :stalled

    iput-wide v4, p0, Lcom/iptv/tvplayer/MainActivity;->lastPos:J

    :no_stall
    const/4 v0, 0x0

    return v0

    :stalled
    const/4 v0, 0x1

    return v0
.end method

.method private fitSidebarWidth()V
    .locals 23

    move-object/from16 v0, p0

    .line 5996
    iget-object v1, v0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    if-eqz v1, :cond_13

    iget-object v1, v0, Lcom/iptv/tvplayer/MainActivity;->groupView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_13

    iget-object v1, v0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    if-eqz v1, :cond_13

    iget-object v1, v0, Lcom/iptv/tvplayer/MainActivity;->listView:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v1, :cond_0

    goto/16 :goto_9

    .line 5999
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 6000
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->scaledDensity:F

    .line 6001
    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    .line 6004
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v4}, Landroid/graphics/Paint;-><init>(I)V

    const/high16 v6, 0x41900000    # 18.0f

    mul-float v7, v2, v6

    .line 6005
    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 6006
    sget-object v7, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 6007
    const-string v7, "8888"

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v5

    mul-float v6, v6, v1

    .line 6008
    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    float-to-int v5, v5

    const/high16 v6, 0x40c00000    # 6.0f

    mul-float v6, v6, v1

    float-to-int v6, v6

    add-int/2addr v5, v6

    const/high16 v6, 0x41700000    # 15.0f

    mul-float v7, v2, v6

    .line 6011
    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 6013
    iget-object v7, v0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    invoke-virtual {v7}, Lcom/iptv/tvplayer/ChannelAdapter;->getData()Ljava/util/List;

    move-result-object v7

    .line 6014
    const-string v8, ""

    if-eqz v7, :cond_2

    .line 6015
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const/4 v11, 0x0

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/iptv/tvplayer/Channel;

    .line 6016
    iget-object v13, v12, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-nez v13, :cond_1

    move-object v12, v8

    goto :goto_1

    :cond_1
    iget-object v12, v12, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    :goto_1
    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v12

    invoke-static {v11, v12}, Ljava/lang/Math;->max(FF)F

    move-result v11

    goto :goto_0

    :cond_2
    const/4 v11, 0x0

    :cond_3
    const v10, 0x3f851eb8    # 1.04f

    mul-float v12, v11, v10

    int-to-float v13, v5

    add-float v14, v12, v13

    const/high16 v15, 0x43010000    # 129.0f

    mul-float v15, v15, v1

    add-float/2addr v14, v15

    float-to-int v14, v14

    const/high16 v15, 0x41000000    # 8.0f

    mul-float v15, v15, v1

    float-to-int v15, v15

    add-int/2addr v14, v15

    .line 6024
    iget-object v10, v0, Lcom/iptv/tvplayer/MainActivity;->groupLabels:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const/4 v6, 0x0

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_4

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v9, v16

    check-cast v9, Ljava/lang/String;

    .line 6025
    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v9

    invoke-static {v6, v9}, Ljava/lang/Math;->max(FF)F

    move-result v6

    goto :goto_2

    :cond_4
    const/high16 v9, 0x41d00000    # 26.0f

    mul-float v9, v9, v1

    add-float/2addr v6, v9

    float-to-int v6, v6

    const/high16 v9, 0x42900000    # 72.0f

    mul-float v9, v9, v1

    float-to-int v9, v9

    if-ge v6, v9, :cond_5

    move v6, v9

    :cond_5
    float-to-int v9, v1

    .line 6033
    invoke-static {v4, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    add-int v10, v6, v9

    add-int/2addr v14, v10

    .line 6036
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    move-object/from16 v16, v8

    .line 6038
    iget-object v8, v0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    move/from16 v19, v10

    const/4 v10, 0x1

    invoke-virtual {v8, v10}, Lcom/iptv/tvplayer/ChannelAdapter;->setNameLines(I)V

    .line 6039
    iget-object v8, v0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    invoke-virtual {v8, v10}, Lcom/iptv/tvplayer/ChannelAdapter;->setShowLogo(Z)V

    .line 6040
    iget-object v8, v0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    invoke-virtual {v8, v10}, Lcom/iptv/tvplayer/ChannelAdapter;->setShowNo(Z)V

    int-to-float v4, v4

    const v8, 0x3f0f5c29    # 0.56f

    mul-float v8, v8, v4

    float-to-int v8, v8

    const/high16 v18, 0x441b0000    # 620.0f

    mul-float v10, v1, v18

    float-to-int v10, v10

    .line 6043
    invoke-static {v8, v10}, Ljava/lang/Math;->min(II)I

    move-result v8

    const/high16 v10, 0x43830000    # 262.0f

    mul-float v10, v10, v1

    float-to-int v10, v10

    const v18, 0x3f333333    # 0.7f

    move/from16 v21, v13

    mul-float v13, v4, v18

    float-to-int v13, v13

    .line 6044
    invoke-static {v10, v13}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 6047
    invoke-static {v8, v10}, Ljava/lang/Math;->max(II)I

    move-result v8

    int-to-float v13, v8

    const v18, 0x3f570a3d    # 0.84f

    move/from16 v22, v8

    mul-float v8, v4, v18

    cmpl-float v13, v13, v8

    if-lez v13, :cond_6

    float-to-int v8, v8

    goto :goto_3

    :cond_6
    move/from16 v8, v22

    :goto_3
    if-le v10, v8, :cond_7

    move v10, v8

    :cond_7
    div-float/2addr v4, v1

    const/high16 v13, 0x43f00000    # 480.0f

    const/16 v18, 0x0

    cmpl-float v4, v4, v13

    if-ltz v4, :cond_8

    const/4 v4, 0x1

    goto :goto_4

    :cond_8
    const/4 v4, 0x0

    .line 6057
    :goto_4
    iget-object v13, v0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    invoke-virtual {v13, v4}, Lcom/iptv/tvplayer/ChannelAdapter;->setShowLogo(Z)V

    if-eqz v4, :cond_9

    const/16 v13, 0x81

    goto :goto_5

    :cond_9
    const/16 v13, 0x55

    :goto_5
    if-le v14, v8, :cond_c

    sub-int v20, v8, v6

    sub-int v20, v20, v9

    sub-int v20, v20, v5

    int-to-float v5, v13

    mul-float v5, v5, v1

    float-to-int v13, v5

    sub-int v20, v20, v13

    sub-int v13, v20, v15

    if-lez v13, :cond_c

    const/16 v17, 0x0

    cmpl-float v20, v11, v17

    if-lez v20, :cond_c

    int-to-float v13, v13

    div-float/2addr v13, v12

    const/high16 v12, 0x3f800000    # 1.0f

    cmpg-float v12, v13, v12

    if-gez v12, :cond_c

    const/high16 v11, 0x41280000    # 10.5f

    const/high16 v12, 0x41700000    # 15.0f

    mul-float v13, v13, v12

    .line 6067
    invoke-static {v11, v13}, Ljava/lang/Math;->max(FF)F

    move-result v11

    .line 6068
    iget-object v12, v0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    invoke-virtual {v12, v11}, Lcom/iptv/tvplayer/ChannelAdapter;->setNameSp(F)V

    mul-float v11, v11, v2

    .line 6069
    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 6071
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v7, 0x0

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/iptv/tvplayer/Channel;

    .line 6072
    iget-object v12, v11, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-nez v12, :cond_a

    move-object/from16 v11, v16

    goto :goto_7

    :cond_a
    iget-object v11, v11, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    :goto_7
    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v11

    invoke-static {v7, v11}, Ljava/lang/Math;->max(FF)F

    move-result v7

    goto :goto_6

    :cond_b
    const v11, 0x3f851eb8    # 1.04f

    mul-float v2, v7, v11

    add-float v2, v2, v21

    add-float/2addr v2, v5

    float-to-int v2, v2

    add-int/2addr v2, v15

    add-int v14, v19, v2

    move v11, v7

    :cond_c
    if-le v14, v8, :cond_d

    move v14, v8

    :cond_d
    if-ge v14, v10, :cond_e

    goto :goto_8

    :cond_e
    move v10, v14

    :goto_8
    sub-int v2, v10, v6

    sub-int/2addr v2, v9

    const/high16 v3, 0x43160000    # 150.0f

    mul-float v3, v3, v1

    float-to-int v3, v3

    sub-int v5, v8, v6

    sub-int/2addr v5, v9

    .line 6088
    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-ge v2, v3, :cond_f

    add-int v10, v19, v3

    .line 6094
    :cond_f
    iget-object v2, v0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_10

    .line 6095
    iget v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v3, v10, :cond_10

    .line 6096
    iput v10, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 6097
    iget-object v3, v0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 6099
    :cond_10
    iget-object v2, v0, Lcom/iptv/tvplayer/MainActivity;->groupView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_11

    .line 6100
    iget v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v3, v6, :cond_11

    .line 6101
    iput v6, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 6102
    iget-object v3, v0, Lcom/iptv/tvplayer/MainActivity;->groupView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_11
    const v2, 0x3f851eb8    # 1.04f

    mul-float v11, v11, v2

    add-float v11, v11, v21

    if-eqz v4, :cond_12

    const/16 v18, 0x2c

    :cond_12
    add-int/lit8 v2, v18, 0x28

    int-to-float v2, v2

    mul-float v2, v2, v1

    add-float/2addr v11, v2

    float-to-int v2, v11

    .line 6110
    iget-object v3, v0, Lcom/iptv/tvplayer/MainActivity;->listView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v4, Lcom/iptv/tvplayer/MainActivity$71;

    invoke-direct {v4, v0, v2, v1, v8}, Lcom/iptv/tvplayer/MainActivity$71;-><init>(Lcom/iptv/tvplayer/MainActivity;IFI)V

    invoke-virtual {v3, v4}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_13
    :goto_9
    return-void
.end method

.method private focusCurrentChannel()V
    .locals 6

    .line 5351
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->listView:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_0

    return-void

    .line 5354
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    invoke-virtual {v0}, Lcom/iptv/tvplayer/ChannelAdapter;->getData()Ljava/util/List;

    move-result-object v0

    .line 5356
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    if-eqz v0, :cond_3

    .line 5357
    invoke-interface {v0, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    if-gez v1, :cond_2

    .line 5358
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v3, v3, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v3, :cond_2

    const/4 v3, 0x0

    .line 5359
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 5360
    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v4, v4, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/iptv/tvplayer/Channel;

    iget-object v5, v5, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-ltz v1, :cond_3

    move v2, v1

    .line 5371
    :cond_3
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->listView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 5373
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->listView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Lcom/iptv/tvplayer/MainActivity$69;

    invoke-direct {v1, p0, v2}, Lcom/iptv/tvplayer/MainActivity$69;-><init>(Lcom/iptv/tvplayer/MainActivity;I)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private focusGroup()V
    .locals 3

    .line 5325
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->groupView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->groupAdapter:Lcom/iptv/tvplayer/GroupAdapter;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 5328
    invoke-virtual {v0}, Lcom/iptv/tvplayer/GroupAdapter;->getSelected()I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 5329
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->groupView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 5330
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->groupView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Lcom/iptv/tvplayer/MainActivity$68;

    invoke-direct {v2, p0, v0}, Lcom/iptv/tvplayer/MainActivity$68;-><init>(Lcom/iptv/tvplayer/MainActivity;I)V

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method private focusInNavZone()Z
    .locals 1

    .line 7969
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->groupView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->hasFocus()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->listView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_2

    .line 7970
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private groupAt(I)Ljava/lang/String;
    .locals 2

    .line 5724
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->groupLabels()Ljava/util/List;

    move-result-object v0

    if-ltz p1, :cond_0

    .line 5725
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method private handleFail(Ljava/lang/String;)V
    .locals 6

    .line 4385
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    const-string v1, ""

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, v0, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    .line 4386
    :goto_0
    const-string v2, "iptv"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 4387
    iget-object v5, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-nez v5, :cond_1

    const-string v5, "?"

    goto :goto_1

    :cond_1
    iget-object v5, v5, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    :goto_1
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " \u2192 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "lastError"

    invoke-interface {v2, v4, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 4389
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 4392
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->nextBestSource()I

    move-result v0

    const/4 v2, 0x1

    if-ltz v0, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    .line 4394
    :goto_2
    iget v5, p0, Lcom/iptv/tvplayer/MainActivity;->retryCount:I

    if-ge v5, v2, :cond_4

    if-nez v4, :cond_4

    add-int/2addr v5, v2

    .line 4395
    iput v5, p0, Lcom/iptv/tvplayer/MainActivity;->retryCount:I

    .line 4396
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u91cd\u8fde\u4e2d\u2026\uff08"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    iget-object v1, v0, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    :goto_3
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff09"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    .line 4397
    iget p1, p0, Lcom/iptv/tvplayer/MainActivity;->playSeq:I

    .line 4398
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/iptv/tvplayer/MainActivity$60;

    invoke-direct {v1, p0, p1}, Lcom/iptv/tvplayer/MainActivity$60;-><init>(Lcom/iptv/tvplayer/MainActivity;I)V

    iget p1, p0, Lcom/iptv/tvplayer/MainActivity;->retryCount:I

    int-to-long v2, p1

    const-wide/16 v4, 0x4b0

    mul-long v2, v2, v4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_4
    if-gez v0, :cond_5

    .line 4410
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->addProbeLines()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 4411
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->nextBestSource()I

    move-result v0

    :cond_5
    if-ltz v0, :cond_6

    .line 4415
    iget p1, p0, Lcom/iptv/tvplayer/MainActivity;->timeoutTries:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->timeoutTries:I

    .line 4416
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/iptv/tvplayer/Channel;

    .line 4417
    iput v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    .line 4418
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->triedIdx:Ljava/util/Set;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4419
    iput v3, p0, Lcom/iptv/tvplayer/MainActivity;->retryCount:I

    .line 4420
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u8fd9\u6761\u7ebf\u8def\u64ad\u4e0d\u4e86\uff0c\u6362\u7ebf\u8def "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/2addr v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    .line 4421
    invoke-direct {p0, p1, v2}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    return-void

    .line 4424
    :cond_6
    iput v3, p0, Lcom/iptv/tvplayer/MainActivity;->timeoutTries:I

    .line 4425
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->autoBackup:Z

    if-eqz v0, :cond_8

    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->usingBackup:Z

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcBak:Ljava/lang/String;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    .line 4426
    const-string p1, "\u4e3b\u6e90\u64ad\u653e\u5931\u8d25\uff0c\u5207\u6362\u5907\u7528\u6e90\u2026"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    .line 4427
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz p1, :cond_7

    .line 4428
    iget-object p1, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    iput-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->pendingName:Ljava/lang/String;

    .line 4430
    :cond_7
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->usingBackup:Z

    .line 4431
    iput v3, p0, Lcom/iptv/tvplayer/MainActivity;->retryCount:I

    .line 4432
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->srcMain:Ljava/lang/String;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcBak:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v2}, Lcom/iptv/tvplayer/MainActivity;->loadPlaylist(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    .line 4437
    :cond_8
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->webToSmart:Z

    const/4 v1, 0x2

    if-eqz v0, :cond_9

    const/4 v4, 0x2

    goto :goto_4

    :cond_9
    const/4 v4, 0x3

    .line 4438
    :goto_4
    iget-boolean v5, p0, Lcom/iptv/tvplayer/MainActivity;->autoFallback:Z

    if-nez v5, :cond_a

    if-eqz v0, :cond_d

    :cond_a
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->autoLevel:I

    if-ge v0, v4, :cond_d

    add-int/2addr v0, v2

    .line 4439
    iput v0, p0, Lcom/iptv/tvplayer/MainActivity;->autoLevel:I

    if-ne v0, v2, :cond_b

    .line 4440
    const-string p1, "\u7cfb\u7edf\u64ad\u653e\u5668"

    goto :goto_5

    :cond_b
    if-ne v0, v1, :cond_c

    .line 4441
    const-string p1, "IJK \u5185\u6838"

    goto :goto_5

    :cond_c
    const-string p1, "\u7f51\u9875\u64ad\u653e\u5668\uff08\u548c\u6211\u7684\u7535\u89c6\u4e00\u6837\uff09"

    .line 4442
    :goto_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u8fd9\u4e2a\u6e90\u64ad\u4e0d\u4e86\uff0c\u81ea\u52a8\u6362"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u2026"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    .line 4443
    iput v3, p0, Lcom/iptv/tvplayer/MainActivity;->retryCount:I

    .line 4444
    iget p1, p0, Lcom/iptv/tvplayer/MainActivity;->playSeq:I

    .line 4445
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/iptv/tvplayer/MainActivity$61;

    invoke-direct {v1, p0, p1}, Lcom/iptv/tvplayer/MainActivity$61;-><init>(Lcom/iptv/tvplayer/MainActivity;I)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 4456
    :cond_d
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->switchToSmartAfterWeb()Z

    move-result v0

    if-eqz v0, :cond_e

    return-void

    .line 4462
    :cond_e
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    invoke-direct {p0, v0, p1}, Lcom/iptv/tvplayer/MainActivity;->explainFailure(Lcom/iptv/tvplayer/Channel;Ljava/lang/String;)V

    return-void
.end method

.method private handleVoiceHoldKey(Landroid/view/KeyEvent;)Z
    .locals 6

    .line 7727
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    .line 7729
    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->isVoiceKeyCode(I)Z

    move-result v1

    const-string v2, "VOICEHOLD"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_5

    .line 7730
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    const-string v5, "\u8bed\u97f3\u952e("

    if-nez v1, :cond_2

    .line 7733
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceKeyHeld:Z

    if-eqz v1, :cond_0

    return v4

    .line 7736
    :cond_0
    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->voiceKeyHeld:Z

    .line 7737
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ") \u6309\u4e0b repeat="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u53ef\u8fdb\u5165="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7738
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->canTakeVoiceHold()Z

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 7737
    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7739
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->canTakeVoiceHold()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 7740
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->startVoiceEntry()V

    :cond_1
    return v4

    .line 7744
    :cond_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v4, :cond_4

    .line 7745
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceKeyHeld:Z

    if-eqz p1, :cond_3

    .line 7746
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ") \u62ac\u8d77"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7748
    :cond_3
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->voiceKeyHeld:Z

    return v4

    :cond_4
    return v3

    :cond_5
    const/16 v1, 0x17

    if-eq v0, v1, :cond_6

    const/16 v1, 0x42

    if-eq v0, v1, :cond_6

    return v3

    .line 7756
    :cond_6
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v4, :cond_7

    .line 7757
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHoldTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 7758
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHoldFired:Z

    .line 7759
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHoldFired:Z

    return p1

    .line 7762
    :cond_7
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_8

    return v3

    .line 7765
    :cond_8
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_a

    .line 7767
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHoldTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 7768
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->canTakeVoiceHold()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 7769
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHoldTask:Ljava/lang/Runnable;

    const-wide/16 v1, 0xfa

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_9
    return v3

    .line 7775
    :cond_a
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_c

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->canTakeVoiceHold()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 7776
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHoldTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 7777
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHoldFired:Z

    if-nez v0, :cond_b

    .line 7778
    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHoldFired:Z

    .line 7779
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u957f\u6309\u8fde\u53d1 repeat="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u2192 \u89e6\u53d1\u8bed\u97f3"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7780
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->startVoice()V

    :cond_b
    return v4

    .line 7785
    :cond_c
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHoldFired:Z

    return p1
.end method

.method private hasMic()Z
    .locals 2

    .line 2128
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    const-string v0, "android.permission.RECORD_AUDIO"

    .line 2129
    invoke-static {p0, v0}, Lcom/iptv/tvplayer/BleVoice$$ExternalSyntheticApiModelOutline0;->m(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private hideDigitOverlay()V
    .locals 2

    .line 5138
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    .line 5139
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private hideHint()V
    .locals 2

    .line 7077
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->hideHintTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 7078
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHint:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private hideHintSticky()V
    .locals 2

    .line 7117
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->firstFrameShown:Z

    if-eqz v0, :cond_0

    .line 7118
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->updateSrcTag()V

    .line 7120
    :cond_0
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->hintSticky:Z

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 7123
    iput-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->hintSticky:Z

    .line 7124
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->hideHintTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 7125
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHint:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private hideSidebar()V
    .locals 2

    .line 5393
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->sidebarHideTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 5394
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 5395
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->updateSrcTag()V

    .line 5398
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 5400
    invoke-virtual {v0}, Landroid/view/View;->clearFocus()V

    :cond_0
    return-void
.end method

.method private hideSystemBars()V
    .locals 2

    .line 8310
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private httpGet(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-nez p1, :cond_0

    .line 2569
    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 2571
    :goto_0
    const-string v1, "file://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x7

    .line 2572
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 2574
    :cond_1
    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2575
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->readLocalText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2577
    :cond_2
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    const/16 v0, 0x2710

    .line 2578
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x4e20

    .line 2579
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 2580
    const-string v0, "User-Agent"

    const-string v1, "IptvPlayer/1.0"

    invoke-virtual {p1, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 2581
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->connect()V

    .line 2582
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2583
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    .line 2584
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 2586
    :goto_1
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 2587
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 2589
    :cond_3
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 2590
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 2592
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception v0

    .line 2583
    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    .line 2590
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 2591
    throw v0
.end method

.method private indexOfCurrent(Ljava/util/List;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/iptv/tvplayer/Channel;",
            ">;)I"
        }
    .end annotation

    .line 4653
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 4656
    :cond_0
    invoke-interface {p1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_1

    return v0

    .line 4660
    :cond_1
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v0, v0, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 4661
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 4662
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v2, v2, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/iptv/tvplayer/Channel;

    iget-object v3, v3, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    return v0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method private initOfflineAsr()V
    .locals 4

    .line 1686
    new-instance v0, Lcom/iptv/tvplayer/OfflineAsr;

    invoke-direct {v0, p0}, Lcom/iptv/tvplayer/OfflineAsr;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    .line 1687
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->initPinyinTable()V

    .line 1688
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/iptv/tvplayer/MainActivity$35;

    invoke-direct {v1, p0}, Lcom/iptv/tvplayer/MainActivity$35;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    const-wide/16 v2, 0x320

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private initPinyinTable()V
    .locals 2

    .line 1677
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/iptv/tvplayer/MainActivity$34;

    invoke-direct {v1, p0}, Lcom/iptv/tvplayer/MainActivity$34;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1682
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private isFromSource(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 3667
    :cond_0
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/iptv/tvplayer/Channel;

    .line 3668
    iget-object v2, v2, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v3

    .line 3672
    :cond_2
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->extraLines:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_3

    .line 3673
    invoke-interface {v2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    return v3

    :cond_4
    return v0
.end method

.method private isGuessedOnly(Ljava/lang/String;)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 3682
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->guessedUrls:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->isFromSource(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private static isLanHost(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 162
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 163
    const-string v1, "localhost"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_4

    const-string v1, ".local"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 166
    :cond_1
    const-string v1, "192.168."

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "10."

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "127."

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 169
    :cond_2
    const-string v1, "172."

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 171
    :try_start_0
    const-string v1, "\\."

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    aget-object p0, p0, v2

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v1, 0x10

    if-lt p0, v1, :cond_3

    const/16 v1, 0x1f

    if-gt p0, v1, :cond_3

    const/4 v0, 0x1

    :catchall_0
    :cond_3
    return v0

    :cond_4
    :goto_0
    return v2
.end method

.method private isVoiceKey(I)Z
    .locals 2

    const/16 v0, 0xe7

    const/4 v1, 0x1

    if-eq p1, v0, :cond_2

    const/16 v0, 0xdb

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x54

    if-ne p1, v0, :cond_1

    .line 8306
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->searchBox:Landroid/widget/EditText;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/widget/EditText;->hasFocus()Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1
.end method

.method private static isVoiceKeyCode(I)Z
    .locals 5

    .line 7718
    sget-object v0, Lcom/iptv/tvplayer/MainActivity;->VOICE_KEYCODES:[I

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, v0, v3

    if-ne v4, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private judgeWebIdentity(Ljava/lang/String;)V
    .locals 14

    .line 7285
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->webPageMode:Z

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz v0, :cond_15

    iget-object v0, v0, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v0, :cond_15

    if-nez p1, :cond_0

    goto/16 :goto_c

    .line 7288
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v0, v0, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    const-string v1, " "

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u3000"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 7294
    const-string v1, " \\|\\| "

    const/4 v3, 0x4

    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 7295
    array-length v4, v1

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-lt v4, v5, :cond_1

    .line 7296
    aget-object v4, v1, v6

    .line 7297
    aget-object v1, v1, v7

    goto :goto_0

    :cond_1
    move-object v4, p1

    move-object v1, v2

    .line 7299
    :goto_0
    const-string v8, "yangshipin.cn"

    invoke-virtual {v4, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    const/4 v10, 0x0

    if-eqz v9, :cond_7

    .line 7301
    const-string v9, "pid="

    invoke-virtual {v4, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v11

    if-ltz v11, :cond_3

    add-int/2addr v11, v3

    move v12, v11

    .line 7304
    :goto_1
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v12, v13, :cond_2

    invoke-virtual {v4, v12}, Ljava/lang/String;->charAt(I)C

    move-result v13

    invoke-static {v13}, Ljava/lang/Character;->isDigit(C)Z

    move-result v13

    if-eqz v13, :cond_2

    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_2
    if-le v12, v11, :cond_3

    .line 7308
    invoke-virtual {v4, v11, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_3
    move-object v4, v10

    .line 7311
    :goto_2
    iget-object v11, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v11, v11, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-static {v11}, Lcom/iptv/tvplayer/WebSource;->pageFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_4

    .line 7313
    invoke-virtual {v11, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-virtual {v11, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 7314
    invoke-virtual {v11, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    add-int/2addr v8, v3

    invoke-virtual {v11, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const/16 v8, 0x26

    .line 7315
    invoke-virtual {v3, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-lez v8, :cond_5

    .line 7317
    invoke-virtual {v3, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_4
    move-object v3, v10

    :cond_5
    :goto_3
    if-eqz v3, :cond_7

    .line 7320
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    .line 7321
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u5b98\u7f51\u9875\u9762\u8df3\u5230\u4e86\u522b\u7684\u9891\u9053\uff08pid "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v4, :cond_6

    .line 7322
    const-string v4, "\u4e22\u5931"

    :cond_6
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff0c\u5e94\u4e3a "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff09"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 7321
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->bailWebPage(Ljava/lang/String;)V

    return-void

    .line 7328
    :cond_7
    const-string v3, "NAME:"

    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-ltz v3, :cond_9

    .line 7330
    const-string v2, " || "

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    if-le v2, v3, :cond_8

    add-int/lit8 v3, v3, 0x5

    .line 7331
    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_4

    :cond_8
    add-int/lit8 v3, v3, 0x5

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :goto_4
    move-object v2, p1

    .line 7333
    :cond_9
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_a

    goto :goto_5

    :cond_a
    move-object v1, v2

    .line 7337
    :goto_5
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_b

    return-void

    .line 7340
    :cond_b
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    const-string v2, "CCTV"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    .line 7343
    const-string v2, "CCTV[\\s\\-_]*?(\\d{1,2})"

    const/4 v3, -0x1

    if-eqz p1, :cond_c

    .line 7345
    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 7346
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_d

    .line 7347
    invoke-virtual {v0, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    goto :goto_6

    .line 7349
    :cond_c
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v4, v5, :cond_d

    .line 7350
    invoke-virtual {v0, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_7

    :cond_d
    :goto_6
    move-object v0, v10

    .line 7354
    :goto_7
    const-string v4, "/"

    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v4, v1

    const/4 v5, 0x0

    :goto_8
    if-ge v6, v4, :cond_13

    aget-object v8, v1, v6

    .line 7355
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 7356
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_e

    goto :goto_b

    .line 7359
    :cond_e
    invoke-virtual {v8}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    if-eqz p1, :cond_10

    if-lez v3, :cond_10

    .line 7362
    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v9

    .line 7363
    invoke-virtual {v9}, Ljava/util/regex/Matcher;->find()Z

    move-result v11

    if-eqz v11, :cond_12

    .line 7364
    invoke-virtual {v9, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    if-ne v9, v3, :cond_f

    goto :goto_9

    :cond_f
    if-nez v10, :cond_12

    goto :goto_a

    :cond_10
    if-eqz v0, :cond_12

    .line 7370
    const-string v11, "\u536b\u89c6"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_12

    .line 7371
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_11

    :goto_9
    const/4 v5, 0x1

    goto :goto_b

    :cond_11
    if-nez v10, :cond_12

    :goto_a
    move-object v10, v8

    :cond_12
    :goto_b
    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    :cond_13
    if-nez v5, :cond_15

    if-nez v10, :cond_14

    goto :goto_c

    .line 7381
    :cond_14
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u5b98\u7f51\u9875\u9762\u64ad\u7684\u662f "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff0c\u4e0d\u662f "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v0, v0, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->bailWebPage(Ljava/lang/String;)V

    :cond_15
    :goto_c
    return-void
.end method

.method private jumpAdjacentGroup(I)Z
    .locals 9

    .line 4673
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->groupAdapter:Lcom/iptv/tvplayer/GroupAdapter;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->currentGroup:Ljava/lang/String;

    if-nez v2, :cond_0

    goto/16 :goto_5

    .line 4676
    :cond_0
    invoke-virtual {v0}, Lcom/iptv/tvplayer/GroupAdapter;->getItemCount()I

    move-result v0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_1

    return v1

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_3

    .line 4682
    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->currentGroup:Ljava/lang/String;

    iget-object v5, p0, Lcom/iptv/tvplayer/MainActivity;->groupAdapter:Lcom/iptv/tvplayer/GroupAdapter;

    invoke-virtual {v5, v3}, Lcom/iptv/tvplayer/GroupAdapter;->groupAt(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    const/4 v3, -0x1

    :goto_1
    if-gez v3, :cond_4

    return v1

    :cond_4
    const/4 v4, 0x1

    :goto_2
    if-ge v4, v0, :cond_a

    mul-int v5, p1, v4

    add-int/2addr v5, v3

    .line 4692
    rem-int/2addr v5, v0

    add-int/2addr v5, v0

    rem-int/2addr v5, v0

    if-ne v5, v3, :cond_5

    goto :goto_5

    .line 4696
    :cond_5
    iget-object v6, p0, Lcom/iptv/tvplayer/MainActivity;->groupAdapter:Lcom/iptv/tvplayer/GroupAdapter;

    invoke-virtual {v6, v5}, Lcom/iptv/tvplayer/GroupAdapter;->groupAt(I)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_9

    .line 4697
    const-string v7, "\u6536\u85cf"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    goto :goto_4

    .line 4701
    :cond_6
    iget-object v7, p0, Lcom/iptv/tvplayer/MainActivity;->currentGroup:Ljava/lang/String;

    .line 4702
    iget-object v8, p0, Lcom/iptv/tvplayer/MainActivity;->groupAdapter:Lcom/iptv/tvplayer/GroupAdapter;

    invoke-virtual {v8, v5}, Lcom/iptv/tvplayer/GroupAdapter;->pickAt(I)Z

    .line 4703
    iget-object v5, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    invoke-virtual {v5}, Lcom/iptv/tvplayer/ChannelAdapter;->getData()Ljava/util/List;

    move-result-object v5

    .line 4704
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_7

    goto :goto_4

    :cond_7
    if-lez p1, :cond_8

    const/4 p1, 0x0

    goto :goto_3

    .line 4707
    :cond_8
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v2

    .line 4708
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u8de8\u9009\u5206\u7c7b\uff1a"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u2192 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\uff08\u7b2c "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, p1, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u53f0\uff09"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "PLAY"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4710
    invoke-interface {v5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/iptv/tvplayer/Channel;

    invoke-direct {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    .line 4711
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->listView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    return v2

    :cond_9
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_a
    :goto_5
    return v1
.end method

.method private synthetic lambda$showManualInput$1(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 6980
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 6981
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_0

    .line 6982
    iget-object p2, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-static {p1, p2}, Lcom/iptv/tvplayer/VoiceCommand;->parse(Ljava/lang/String;Ljava/util/List;)Lcom/iptv/tvplayer/VoiceCommand;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->applyCommand(Lcom/iptv/tvplayer/VoiceCommand;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$startKeyTrace$0(Ljava/lang/String;)V
    .locals 11

    .line 3144
    const-string v0, "KEYIN"

    .line 0
    const-string v1, "\u5f00\u59cb\u8bfb "

    .line 3144
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const/16 v3, 0x40

    .line 3145
    new-array v3, v3, [B

    .line 3147
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    const/4 v4, 0x0

    :cond_0
    rsub-int/lit8 v5, v4, 0x40

    .line 3149
    invoke-virtual {v2, v3, v4, v5}, Ljava/io/FileInputStream;->read([BII)I

    move-result v5

    if-gtz v5, :cond_1

    goto/16 :goto_1

    :cond_1
    add-int/2addr v4, v5

    :goto_0
    const/16 v5, 0x10

    if-lt v4, v5, :cond_0

    const/16 v6, 0x8

    .line 3155
    aget-byte v7, v3, v6

    and-int/lit16 v7, v7, 0xff

    const/16 v8, 0x9

    aget-byte v8, v3, v8

    and-int/lit16 v8, v8, 0xff

    shl-int/2addr v8, v6

    or-int/2addr v7, v8

    const/16 v8, 0xa

    .line 3156
    aget-byte v8, v3, v8

    and-int/lit16 v8, v8, 0xff

    const/16 v9, 0xb

    aget-byte v9, v3, v9

    and-int/lit16 v9, v9, 0xff

    shl-int/2addr v9, v6

    or-int/2addr v8, v9

    const/16 v9, 0xc

    .line 3157
    aget-byte v9, v3, v9

    and-int/lit16 v9, v9, 0xff

    const/16 v10, 0xd

    aget-byte v10, v3, v10

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v6, v10, 0x8

    or-int/2addr v6, v9

    const/16 v9, 0xe

    aget-byte v9, v3, v9

    and-int/lit16 v9, v9, 0xff

    shl-int/2addr v9, v5

    or-int/2addr v6, v9

    const/16 v9, 0xf

    aget-byte v9, v3, v9

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x18

    or-int/2addr v6, v9

    .line 3159
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " type="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " code="

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " value="

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v6, v4, -0x10

    .line 3160
    invoke-static {v3, v5, v3, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v4, v4, -0x10

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 3165
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u6253\u4e0d\u5f00 "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method private lineCountOf(Ljava/lang/String;Ljava/lang/String;)I
    .locals 4

    .line 5915
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/iptv/tvplayer/Channel;

    if-eqz p1, :cond_0

    .line 5916
    iget-object v3, v2, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v2, v2, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    if-nez p2, :cond_1

    if-nez v2, :cond_0

    goto :goto_1

    .line 5917
    :cond_1
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method private loadEpg()V
    .locals 4

    .line 6670
    const-string v0, "iptv"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 6671
    const-string v1, "epgUrl"

    const-string v2, "https://epg.pw/xmltv/epg_CN.xml"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 6672
    const-string v2, "epgBak"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_2

    .line 6673
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 6677
    :cond_0
    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->epgLoading:Z

    if-eqz v2, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x1

    .line 6680
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->epgLoading:Z

    .line 6681
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/iptv/tvplayer/MainActivity$80;

    invoke-direct {v3, p0, v1, v0}, Lcom/iptv/tvplayer/MainActivity$80;-><init>(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 6707
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void

    .line 6674
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->epg:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method private loadFavs()V
    .locals 5

    .line 5881
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->favs:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->clear()V

    .line 5882
    const-string v0, "iptv"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "favs"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 5884
    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    :goto_0
    if-ge v1, v2, :cond_1

    aget-object v3, v0, v1

    .line 5885
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    .line 5886
    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->favs:Ljava/util/LinkedHashSet;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5890
    :cond_1
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    if-eqz v0, :cond_2

    .line 5891
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->favs:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, v1}, Lcom/iptv/tvplayer/ChannelAdapter;->setFavs(Ljava/util/Set;)V

    :cond_2
    return-void
.end method

.method private loadPlaylist(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    .line 2143
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->status:Landroid/widget/TextView;

    if-eqz p3, :cond_0

    const-string v1, "\u6b63\u5728\u52a0\u8f7d\u5907\u7528\u6e90\u2026"

    goto :goto_0

    :cond_0
    const-string v1, "\u6b63\u5728\u52a0\u8f7d\u4e3b\u6e90\u2026"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2144
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/iptv/tvplayer/MainActivity$41;

    invoke-direct {v1, p0, p3, p1, p2}, Lcom/iptv/tvplayer/MainActivity$41;-><init>(Lcom/iptv/tvplayer/MainActivity;ZLjava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2389
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private loadSettings()V
    .locals 10

    .line 1485
    const-string v0, "iptv"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1486
    const-string v2, "resizeModeV2"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/iptv/tvplayer/MainActivity;->resizeMode:I

    .line 1487
    const-string v2, "softDecode"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->softDecode:Z

    .line 1488
    const-string v2, "engine"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/iptv/tvplayer/MainActivity;->engine:I

    .line 1489
    const-string v2, "decoderMode"

    const/4 v4, -0x1

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/iptv/tvplayer/MainActivity;->decoderMode:I

    if-gez v2, :cond_2

    .line 1492
    iget v2, p0, Lcom/iptv/tvplayer/MainActivity;->engine:I

    if-ne v2, v3, :cond_0

    const/4 v2, 0x2

    .line 1493
    iput v2, p0, Lcom/iptv/tvplayer/MainActivity;->decoderMode:I

    goto :goto_0

    .line 1494
    :cond_0
    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->softDecode:Z

    if-eqz v2, :cond_1

    .line 1495
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->decoderMode:I

    goto :goto_0

    :cond_1
    const/4 v2, 0x4

    .line 1497
    iput v2, p0, Lcom/iptv/tvplayer/MainActivity;->decoderMode:I

    .line 1500
    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->applyDecoderMode()V

    .line 1501
    const-string v2, "timeoutSec"

    const/16 v4, 0xf

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/iptv/tvplayer/MainActivity;->timeoutSec:I

    if-gtz v2, :cond_3

    .line 1503
    iput v4, p0, Lcom/iptv/tvplayer/MainActivity;->timeoutSec:I

    .line 1505
    :cond_3
    const-string v2, "autoBackup"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->autoBackup:Z

    .line 1506
    const-string v2, "showListOnStartV2"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->showListOnStart:Z

    .line 1507
    const-string v2, "showInfoV2"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->showInfo:Z

    .line 1508
    const-string v2, "rememberLast"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->rememberLast:Z

    .line 1509
    const-string v2, "autoMic"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->autoMic:Z

    .line 1510
    const-string v2, "voiceCmd"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->voiceCmd:Z

    .line 1511
    const-string v2, "voiceBySharjeck"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->voiceBySharjeck:Z

    .line 1512
    const-string v2, "voiceBridge"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->voiceBridge:Z

    .line 1513
    const-string v2, "asrHighAcc"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->asrHighAcc:Z

    .line 1514
    const-string v4, "asrKeyword"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    iput-boolean v5, p0, Lcom/iptv/tvplayer/MainActivity;->asrKeyword:Z

    .line 1516
    const-string v5, "offlineVoice"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    iput-boolean v6, p0, Lcom/iptv/tvplayer/MainActivity;->offlineVoice:Z

    .line 1519
    iget-boolean v6, p0, Lcom/iptv/tvplayer/MainActivity;->voiceCmd:Z

    if-eqz v6, :cond_4

    iget-boolean v6, p0, Lcom/iptv/tvplayer/MainActivity;->voiceBySharjeck:Z

    if-eqz v6, :cond_4

    .line 1520
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->asrKeyword:Z

    .line 1521
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->asrHighAcc:Z

    .line 1522
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->autoMic:Z

    .line 1524
    :cond_4
    const-string v6, "webOfficial"

    invoke-interface {v0, v6, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    iput-boolean v6, p0, Lcom/iptv/tvplayer/MainActivity;->webOfficial:Z

    .line 1526
    const-string v6, "ownSrc"

    invoke-interface {v0, v6, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    iput-boolean v7, p0, Lcom/iptv/tvplayer/MainActivity;->ownSrc:Z

    .line 1528
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v7

    const-string v8, "PLAY"

    if-eqz v7, :cond_6

    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v7

    const-string v9, "ownsrc"

    invoke-virtual {v7, v9}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 1529
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v7

    invoke-virtual {v7, v9, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v7

    if-ne v7, v3, :cond_5

    const/4 v7, 0x1

    goto :goto_1

    :cond_5
    const/4 v7, 0x0

    :goto_1
    iput-boolean v7, p0, Lcom/iptv/tvplayer/MainActivity;->ownSrc:Z

    .line 1530
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    iget-boolean v9, p0, Lcom/iptv/tvplayer/MainActivity;->ownSrc:Z

    invoke-interface {v7, v6, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1531
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u8c03\u8bd5\uff1a\u81ea\u6709\u6e90="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v7, p0, Lcom/iptv/tvplayer/MainActivity;->ownSrc:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1534
    :cond_6
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    const-string v7, "VOICEHOLD"

    if-eqz v6, :cond_8

    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    const-string v9, "offlinevoice"

    invoke-virtual {v6, v9}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 1535
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    invoke-virtual {v6, v9, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    if-ne v6, v3, :cond_7

    const/4 v6, 0x1

    goto :goto_2

    :cond_7
    const/4 v6, 0x0

    :goto_2
    iput-boolean v6, p0, Lcom/iptv/tvplayer/MainActivity;->offlineVoice:Z

    .line 1536
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    iget-boolean v9, p0, Lcom/iptv/tvplayer/MainActivity;->offlineVoice:Z

    invoke-interface {v6, v5, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1537
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u8c03\u8bd5\uff1a\u79bb\u7ebf\u8bed\u97f3="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v6, p0, Lcom/iptv/tvplayer/MainActivity;->offlineVoice:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1540
    :cond_8
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    if-eqz v5, :cond_b

    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    const-string v6, "keyword"

    invoke-virtual {v5, v6}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b

    .line 1541
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5, v6, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    if-ne v5, v3, :cond_9

    const/4 v5, 0x1

    goto :goto_3

    :cond_9
    const/4 v5, 0x0

    :goto_3
    iput-boolean v5, p0, Lcom/iptv/tvplayer/MainActivity;->asrKeyword:Z

    if-eqz v5, :cond_a

    .line 1543
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->asrHighAcc:Z

    .line 1545
    :cond_a
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    iget-boolean v6, p0, Lcom/iptv/tvplayer/MainActivity;->asrKeyword:Z

    invoke-interface {v5, v4, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    iget-boolean v5, p0, Lcom/iptv/tvplayer/MainActivity;->asrHighAcc:Z

    invoke-interface {v4, v2, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1546
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u8c03\u8bd5\uff1a\u5173\u952e\u8bcd\u6a21\u5f0f="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->asrKeyword:Z

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1549
    :cond_b
    const-string v2, "preSign"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->preSign:Z

    .line 1550
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    if-eqz v4, :cond_d

    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "presign"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 1551
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4, v5, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v3, :cond_c

    const/4 v4, 0x1

    goto :goto_4

    :cond_c
    const/4 v4, 0x0

    :goto_4
    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->preSign:Z

    .line 1552
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    iget-boolean v5, p0, Lcom/iptv/tvplayer/MainActivity;->preSign:Z

    invoke-interface {v4, v2, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1553
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u8c03\u8bd5\uff1a\u9884\u7b7e="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->preSign:Z

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1555
    :cond_d
    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->asrHighAcc:Z

    sput-boolean v2, Lcom/iptv/tvplayer/SenseAsr;->highAccuracy:Z

    .line 1556
    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->autoMic:Z

    invoke-static {v2}, Lcom/iptv/tvplayer/MicRoute;->setEnabled(Z)V

    .line 1557
    const-string v2, "mergeAllLines"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->mergeAllLines:Z

    .line 1558
    const-string v2, "smartPick"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->smartPick:Z

    .line 1559
    const-string v2, "borrowGroup"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->borrowGroup:Z

    .line 1560
    const-string v2, "borrowSrc"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->borrowSrc:Z

    .line 1561
    const-string v2, "windowMode"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->windowMode:Z

    .line 1562
    const-string v2, "showClock"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->showClock:Z

    .line 1563
    const-string v2, "listEpg"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->listEpg:Z

    .line 1564
    const-string v2, "osdEpg"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->osdEpg:Z

    .line 1565
    const-string v2, "reverseStep"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->reverseStep:Z

    .line 1566
    const-string v2, "crossGroup"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->crossGroup:Z

    .line 1568
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    if-eqz v4, :cond_f

    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "cross"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_f

    .line 1569
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4, v5, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v3, :cond_e

    const/4 v4, 0x1

    goto :goto_5

    :cond_e
    const/4 v4, 0x0

    :goto_5
    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->crossGroup:Z

    .line 1570
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    iget-boolean v5, p0, Lcom/iptv/tvplayer/MainActivity;->crossGroup:Z

    invoke-interface {v4, v2, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1571
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u8c03\u8bd5\uff1a\u8de8\u9009\u5206\u7c7b="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->crossGroup:Z

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1573
    :cond_f
    const-string v2, "rememberLine"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->rememberLine:Z

    .line 1574
    const-string v4, "webSlotMem"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->webSlotMem:Z

    .line 1576
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    if-eqz v4, :cond_11

    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "remember"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_11

    .line 1577
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4, v5, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v3, :cond_10

    const/4 v4, 0x1

    goto :goto_6

    :cond_10
    const/4 v4, 0x0

    :goto_6
    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->rememberLine:Z

    .line 1578
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    iget-boolean v5, p0, Lcom/iptv/tvplayer/MainActivity;->rememberLine:Z

    invoke-interface {v4, v2, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1579
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u8c03\u8bd5\uff1a\u8bb0\u5fc6\u591a\u6e90="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->rememberLine:Z

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_11
    const/high16 v2, 0x3f800000    # 1.0f

    .line 1582
    iput v2, p0, Lcom/iptv/tvplayer/MainActivity;->volume:F

    .line 1583
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->debugInput:Z

    .line 1584
    const-string v2, "timeshift"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->timeshift:Z

    .line 1585
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u8bfb\u5230 timeshift="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->timeshift:Z

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "TS"

    invoke-static {v4, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1586
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->hiddenGroups:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 1587
    const-string v2, "hiddenGroups"

    const-string v4, ""

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1588
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_13

    .line 1589
    const-string v2, "\u0001"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v4, 0x0

    :goto_7
    if-ge v4, v2, :cond_13

    aget-object v5, v0, v4

    .line 1590
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_12

    .line 1591
    iget-object v6, p0, Lcom/iptv/tvplayer/MainActivity;->hiddenGroups:Ljava/util/Set;

    invoke-interface {v6, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_12
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 1595
    :cond_13
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->showInfo:Z

    const/16 v2, 0x8

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->nowPlaying:Landroid/widget/TextView;

    if-eqz v0, :cond_14

    .line 1596
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1598
    :cond_14
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->tvMode:Z

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    if-eqz v0, :cond_16

    .line 1599
    iget-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->showListOnStart:Z

    if-nez v4, :cond_15

    .line 1600
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_8

    .line 1601
    :cond_15
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_16

    .line 1603
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->scheduleSidebarHide()V

    .line 1606
    :cond_16
    :goto_8
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/iptv/tvplayer/MainActivity$32;

    invoke-direct {v2, p0}, Lcom/iptv/tvplayer/MainActivity$32;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1615
    :try_start_0
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_17

    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "opensettings"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v3, :cond_17

    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->openedSettingsDebug:Z

    if-nez v0, :cond_17

    .line 1617
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->openedSettingsDebug:Z

    .line 1618
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/iptv/tvplayer/MainActivity$33;

    invoke-direct {v1, p0}, Lcom/iptv/tvplayer/MainActivity$33;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_17
    return-void
.end method

.method private localAsrNeeded()Z
    .locals 1

    .line 7667
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->sharjeckHandlesVoice()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private logMem(Ljava/lang/String;)V
    .locals 8

    .line 8326
    const-string v0, "PLAY"

    :try_start_0
    const-string v1, "activity"

    .line 8327
    invoke-virtual {p0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    .line 8328
    new-instance v2, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v2}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 8329
    invoke-virtual {v1, v2}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 8330
    new-instance v1, Landroid/os/Debug$MemoryInfo;

    invoke-direct {v1}, Landroid/os/Debug$MemoryInfo;-><init>()V

    .line 8331
    invoke-static {v1}, Landroid/os/Debug;->getMemoryInfo(Landroid/os/Debug$MemoryInfo;)V

    .line 8332
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/iptv/tvplayer/MainActivity;->memLogAt:J

    .line 8333
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u53ef\u7528 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v2, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    const-wide/32 v6, 0x100000

    div-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "MB/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v2, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    div-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "MB PSS "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8334
    invoke-virtual {v1}, Landroid/os/Debug$MemoryInfo;->getTotalPss()I

    move-result v1

    div-int/lit16 v1, v1, 0x400

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "MB"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8335
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, ""

    if-eqz v1, :cond_0

    :try_start_1
    invoke-virtual {v1}, Landroid/webkit/WebView;->getVisibility()I

    move-result v1

    if-nez v1, :cond_0

    const-string v1, " \u7f51\u9875\u5728\u753b"

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8336
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->webPageMode:Z

    if-eqz v1, :cond_1

    const-string v2, " \u5b98\u7f51\u9875"

    :cond_1
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 8333
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 8338
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u5185\u5b58\u8bfb\u53d6\u5931\u8d25\uff1a"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method private markWebFail(Z)V
    .locals 5

    .line 7399
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz v0, :cond_4

    iget-object v0, v0, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 7402
    :cond_0
    const-string v0, "iptv"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 7403
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "webfail_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v4, v4, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-eqz p1, :cond_1

    add-int/lit8 v2, v2, 0x1

    const/4 v1, 0x5

    .line 7404
    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 7405
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v3, v3, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 7406
    const-string v2, "webfailts_"

    if-eqz p1, :cond_2

    .line 7408
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v2, v2, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 7410
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v2, v2, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 7412
    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 7413
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u5b98\u7f51\u9875"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_3

    const-string p1, "\u5931\u8d25\u8bb0\u4e00\u6b21"

    goto :goto_1

    :cond_3
    const-string p1, "\u6210\u529f\uff0c\u8ba1\u6570\u6e05\u96f6"

    :goto_1
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object p1, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PLAY"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_2
    return-void
.end method

.method private markYspFail(Ljava/lang/String;)V
    .locals 3

    if-eqz p1, :cond_1

    .line 3357
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 3360
    :cond_0
    const-string v0, "iptv"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "yspfailts_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3361
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {v0, p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1
    :goto_0
    return-void
.end method

.method private nextBestSource()I
    .locals 5

    .line 3690
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-gt v0, v2, :cond_0

    return v1

    .line 3693
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->triedIdx:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v0, v3, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x0

    .line 3696
    :goto_0
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_5

    .line 3697
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->triedIdx:Ljava/util/Set;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_2

    .line 3700
    :cond_2
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/iptv/tvplayer/Channel;

    iget-object v3, v3, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    if-nez v3, :cond_3

    const-string v3, ""

    goto :goto_1

    :cond_3
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/iptv/tvplayer/Channel;

    iget-object v3, v3, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    .line 3701
    :goto_1
    const-string v4, "/proxy/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-direct {p0, v3}, Lcom/iptv/tvplayer/MainActivity;->isGuessedOnly(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4

    return v0

    :cond_4
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 3705
    :cond_5
    :goto_3
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gt v2, v0, :cond_7

    .line 3706
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    add-int/2addr v0, v2

    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    rem-int/2addr v0, v3

    .line 3707
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->triedIdx:Ljava/util/Set;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    return v0

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_7
    return v1
.end method

.method private static normChannel(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 6712
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 6715
    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, " "

    .line 6716
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u3000"

    .line 6717
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "-"

    .line 6718
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "_"

    .line 6719
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u9ad8\u6e05"

    .line 6720
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u8d85\u6e05"

    .line 6721
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u6a19\u6e05"

    .line 6722
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u6807\u6e05"

    .line 6723
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "HD"

    .line 6724
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "(4K)"

    .line 6725
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "4K"

    .line 6726
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static normalizeMulti(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 2046
    const-string v0, ""

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2047
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    .line 2048
    :cond_1
    const-string v0, "|"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "\uff5c"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p0}, Lcom/iptv/tvplayer/MainActivity;->normalizeWebMapUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2049
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v1, 0xff5c

    const/16 v2, 0x7c

    .line 2050
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\|"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v1, :cond_5

    aget-object v4, p0, v3

    .line 2051
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 2052
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_2

    .line 2053
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_4

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2054
    :cond_4
    invoke-static {v4}, Lcom/iptv/tvplayer/MainActivity;->normalizeWebMapUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 2056
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private normalizePlayUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    .line 2438
    const-string p1, ""

    return-object p1

    .line 2440
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 2441
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "/proxy/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "/relay/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 2444
    :cond_1
    const-string v0, "^https?://([^/]+):1905/(\\d{4,})/?$"

    .line 2445
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 2446
    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 2447
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2448
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "http://"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":8082/proxy/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".m3u8"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_2
    :goto_0
    return-object p1
.end method

.method static normalizeWebMapUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    if-nez p0, :cond_0

    .line 2019
    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2020
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p0

    .line 2021
    :cond_1
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "file://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 2022
    :cond_2
    const-string v0, "://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "http://"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2024
    :cond_3
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x3

    .line 2025
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2f

    .line 2026
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 2027
    const-string v3, "/webmap.txt"

    if-gez v2, :cond_4

    .line 2028
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 2030
    :cond_4
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 2031
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 2032
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "webmap.txt"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 2033
    :cond_5
    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 2034
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_6
    :goto_1
    return-object p0
.end method

.method private nudgeSystemVolume(I)V
    .locals 5

    const-string v0, "\u7cfb\u7edf\u97f3\u91cf "

    .line 4787
    const-string v1, "audio"

    .line 4788
    invoke-virtual {p0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioManager;

    if-nez v1, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x3

    .line 4793
    :try_start_0
    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v3

    .line 4794
    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v4

    add-int/2addr v4, p1

    .line 4795
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v4, 0x0

    invoke-static {v4, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 4796
    invoke-virtual {v1, v2, p1, v4}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 4797
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float p1, p1, v0

    int-to-float v0, v3

    div-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "%"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private onDigitKey(I)Z
    .locals 3

    .line 5170
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitBuf:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_0

    .line 5171
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitBuf:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 5173
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitBuf:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 5174
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->parseDigits()I

    move-result p1

    .line 5175
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->findByNumber(I)Lcom/iptv/tvplayer/Channel;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 5176
    iget-object p1, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 5177
    :goto_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitNumView:Landroid/widget/TextView;

    const/high16 v1, 0x42800000    # 64.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 5178
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->hideSwitchCardTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 5179
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitBuf:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/iptv/tvplayer/MainActivity;->showDigitOverlay(Ljava/lang/String;Ljava/lang/String;)V

    .line 5180
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitCommit:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 5181
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitCommit:Ljava/lang/Runnable;

    const-wide/16 v1, 0x898

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 p1, 0x1

    return p1
.end method

.method private onPlaybackFailed(Landroidx/media3/common/PlaybackException;)V
    .locals 0

    .line 4352
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->describe(Landroidx/media3/common/PlaybackException;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->handleFail(Ljava/lang/String;)V

    return-void
.end method

.method private onRawPress(I)V
    .locals 7

    .line 7948
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 7949
    iget-wide v2, p0, Lcom/iptv/tvplayer/MainActivity;->rawLastDownAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3c

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    return-void

    .line 7952
    :cond_0
    iput-wide v0, p0, Lcom/iptv/tvplayer/MainActivity;->rawLastDownAt:J

    .line 7953
    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->rawDir:I

    .line 7954
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->rawRepeat:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 7955
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->rawRepeat:Ljava/lang/Runnable;

    const-wide/16 v2, 0x2bc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    if-lez p1, :cond_1

    .line 7956
    const-string p1, "\u4e0b"

    goto :goto_0

    :cond_1
    const-string p1, "\u4e0a"

    :goto_0
    const-string v0, "\u6309\u4e0b "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "RAWKEY"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private onRawRelease()V
    .locals 2

    .line 7960
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->rawDir:I

    if-eqz v0, :cond_0

    .line 7961
    const-string v0, "RAWKEY"

    const-string v1, "\u62ac\u8d77"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x0

    .line 7963
    iput v0, p0, Lcom/iptv/tvplayer/MainActivity;->rawDir:I

    .line 7964
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->rawRepeat:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private openSettingsPanel()V
    .locals 1

    .line 6660
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    if-nez v0, :cond_0

    return-void

    .line 6664
    :cond_0
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->hideSidebar()V

    .line 6665
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    invoke-virtual {v0}, Lcom/iptv/tvplayer/MenuOverlay;->show()V

    return-void
.end method
.method private toggleBuiltin()V
    .locals 10

    const-string v0, "iptv"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "builtinOff"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v3, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    xor-int/lit8 v5, v1, 0x1

    sput-boolean v5, Lcom/iptv/tvplayer/BuiltinSource;->enabled:Z

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "内置央视频直连（43 路）："

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v5, :cond_bo

    const-string v7, "开（点一下关闭）"

    goto :goto_bo

    :cond_bo
    const-string v7, "关（重启 App 或重新加载清单后生效）"

    :goto_bo
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x1

    invoke-static {p0, v6, v9}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v8

    invoke-virtual {v8}, Landroid/widget/Toast;->show()V

    return-void
.end method
.method private pageCount(Ljava/lang/String;)I
    .locals 2

    .line 3779
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->webOfficial:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->webViewUsable:Z

    if-eqz v0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 3782
    :cond_0
    invoke-static {p1}, Lcom/iptv/tvplayer/WebSource;->pageFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    .line 3785
    :cond_1
    invoke-static {p1}, Lcom/iptv/tvplayer/WebSource;->altPageFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    const/4 p1, 0x2

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    :goto_0
    return p1

    :cond_3
    :goto_1
    return v1
.end method

.method private pageUrlAt(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 3790
    invoke-static {p1}, Lcom/iptv/tvplayer/WebSource;->altPageFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 3792
    :cond_0
    invoke-static {p1}, Lcom/iptv/tvplayer/WebSource;->pageFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private parseAndNormalize(Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/iptv/tvplayer/Channel;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2394
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/iptv/tvplayer/M3UParser;->parse(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2396
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iptv/tvplayer/Channel;

    .line 2397
    iget-object v2, v1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/iptv/tvplayer/MainActivity;->normalizePlayUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method private parseDigits()I
    .locals 1

    .line 5197
    :try_start_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitBuf:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 v0, -0x1

    return v0
.end method

.method private pickPage(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 7133
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->webPageSlot:I

    invoke-direct {p0, p1, v0}, Lcom/iptv/tvplayer/MainActivity;->pageUrlAt(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 7137
    :cond_0
    invoke-static {p1}, Lcom/iptv/tvplayer/WebSource;->pageFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private play(Lcom/iptv/tvplayer/Channel;Z)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    if-nez v1, :cond_0

    return-void

    .line 2670
    :cond_0
    const/4 v3, 0x0

    iput-boolean v3, v0, Lcom/iptv/tvplayer/MainActivity;->firstFrameShown:Z

    iput-boolean v3, v0, Lcom/iptv/tvplayer/MainActivity;->forceSign:Z

    iput-boolean v3, v0, Lcom/iptv/tvplayer/MainActivity;->manualPick:Z

    iget-object v3, v1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    if-eqz v3, :ysp_early_skip

    const-string v4, "ysp.cctv.cn"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :ysp_early_skip

    iget-boolean v3, v0, Lcom/iptv/tvplayer/MainActivity;->forceSign:Z

    if-eqz v3, :force_sign

    iget-object v3, v1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-static {v3}, Lcom/iptv/tvplayer/YspSource;->urlFresh(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :ysp_early_skip

    :force_sign
    iget-object v3, v1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-static {v3}, Lcom/iptv/tvplayer/YspSource;->specFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :ysp_have_spec

    iget-object v4, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v4, :ysp_early_skip

    invoke-static {v4}, Lcom/iptv/tvplayer/YspSource;->spec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :ysp_have_spec
    if-eqz v3, :ysp_early_skip

    iget v5, v0, Lcom/iptv/tvplayer/MainActivity;->playSeq:I

    add-int/lit8 v5, v5, 0x1

    iput v5, v0, Lcom/iptv/tvplayer/MainActivity;->playSeq:I

    const-string v4, "PLAY"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u5185\u7f6e\u7ebf\u8def\uff1a\u76f4\u63a5\u73b0\u573a\u7b7e\u51fa spec="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x0

    invoke-direct {v0, v1, v3, v5, v2}, Lcom/iptv/tvplayer/MainActivity;->playYspCached(Lcom/iptv/tvplayer/Channel;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    :ysp_early_skip
    iget v3, v0, Lcom/iptv/tvplayer/MainActivity;->playSeq:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, v0, Lcom/iptv/tvplayer/MainActivity;->playSeq:I

    .line 2673
    const-string v3, " "

    if-nez v2, :cond_2

    .line 2674
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u5207\u53f0#"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v6, v0, Lcom/iptv/tvplayer/MainActivity;->webSwitchCount:I

    add-int/2addr v6, v4

    iput v6, v0, Lcom/iptv/tvplayer/MainActivity;->webSwitchCount:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v6, :cond_1

    iget-object v6, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v6, "?"

    :goto_0
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Lcom/iptv/tvplayer/MainActivity;->logMem(Ljava/lang/String;)V

    :cond_2
    const/4 v5, 0x0

    .line 2676
    iput-boolean v5, v0, Lcom/iptv/tvplayer/MainActivity;->firstFrameShown:Z

    const-wide/16 v6, 0x0

    .line 2677
    iput-wide v6, v0, Lcom/iptv/tvplayer/MainActivity;->lastWebStallAt:J

    .line 2678
    iget-object v8, v0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v9, v0, Lcom/iptv/tvplayer/MainActivity;->webPollTask:Ljava/lang/Runnable;

    invoke-virtual {v8, v9}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2679
    iget-object v8, v0, Lcom/iptv/tvplayer/MainActivity;->srcTag:Landroid/widget/TextView;

    const/16 v9, 0x8

    if-eqz v8, :cond_3

    .line 2680
    iget-object v8, v0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v10, v0, Lcom/iptv/tvplayer/MainActivity;->hideSrcTagTask:Ljava/lang/Runnable;

    invoke-virtual {v8, v10}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2681
    iget-object v8, v0, Lcom/iptv/tvplayer/MainActivity;->srcTag:Landroid/widget/TextView;

    invoke-virtual {v8}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v8

    invoke-virtual {v8}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2682
    iget-object v8, v0, Lcom/iptv/tvplayer/MainActivity;->srcTag:Landroid/widget/TextView;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2684
    :cond_3
    iput-boolean v5, v0, Lcom/iptv/tvplayer/MainActivity;->tsPaused:Z

    const/4 v8, 0x0

    if-nez v2, :cond_4

    .line 2688
    iput v5, v0, Lcom/iptv/tvplayer/MainActivity;->retryCount:I

    .line 2689
    iput v5, v0, Lcom/iptv/tvplayer/MainActivity;->autoLevel:I

    .line 2690
    iput-boolean v5, v0, Lcom/iptv/tvplayer/MainActivity;->webToSmart:Z

    .line 2692
    iput-boolean v5, v0, Lcom/iptv/tvplayer/MainActivity;->webPageFailed:Z

    .line 2693
    iput-object v8, v0, Lcom/iptv/tvplayer/MainActivity;->webPageFailedFor:Ljava/lang/String;

    .line 2694
    iput v5, v0, Lcom/iptv/tvplayer/MainActivity;->cooldownRetry:I

    .line 2695
    iput-boolean v4, v0, Lcom/iptv/tvplayer/MainActivity;->useOfficial:Z

    .line 2698
    :cond_4
    iget-object v10, v0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz v10, :cond_5

    iget-object v10, v10, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    iget-object v11, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    const/4 v10, 0x1

    goto :goto_1

    :cond_5
    const/4 v10, 0x0

    .line 2700
    :goto_1
    iget-boolean v11, v0, Lcom/iptv/tvplayer/MainActivity;->routeFirst:Z

    .line 2701
    iput-boolean v5, v0, Lcom/iptv/tvplayer/MainActivity;->routeFirst:Z

    .line 2705
    const-string v14, "/"

    const-string v15, "iptv"

    const-string v8, "PLAY"

    move/from16 v16, v10

    if-nez v10, :cond_b

    .line 2707
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    .line 2708
    iget-wide v4, v0, Lcom/iptv/tvplayer/MainActivity;->lastSwitchAt:J

    const-wide/16 v12, 0x4e20

    cmp-long v19, v4, v6

    if-lez v19, :cond_6

    sub-long v4, v9, v4

    cmp-long v6, v4, v12

    if-gez v6, :cond_6

    const/4 v4, 0x1

    goto :goto_2

    :cond_6
    const/4 v4, 0x0

    :goto_2
    if-eqz v4, :cond_7

    .line 2710
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u626b\u53f0\u4e2d\uff08\u4e0a\u6b21\u6362\u53f0 "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v6, v0, Lcom/iptv/tvplayer/MainActivity;->lastSwitchAt:J

    sub-long v6, v9, v6

    const-wide/16 v17, 0x3e8

    div-long v6, v6, v17

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " \u79d2\u524d\uff09\uff0c\u8fd9\u53f0\u5148\u8d70\u8def\u7531\u7ebf\u8def\uff1a"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2713
    :cond_7
    iput-wide v9, v0, Lcom/iptv/tvplayer/MainActivity;->lastSwitchAt:J

    const/4 v5, 0x0

    .line 2714
    iput v5, v0, Lcom/iptv/tvplayer/MainActivity;->yspUpTries:I

    if-eqz v4, :cond_8

    .line 2715
    iget-boolean v4, v0, Lcom/iptv/tvplayer/MainActivity;->ownSrc:Z

    if-eqz v4, :cond_8

    iget-object v4, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v4, :cond_8

    iget-object v4, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-static {v4}, Lcom/iptv/tvplayer/YspSource;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    const/4 v4, 0x1

    goto :goto_3

    :cond_8
    const/4 v4, 0x0

    :goto_3
    iput-boolean v4, v0, Lcom/iptv/tvplayer/MainActivity;->sweepSkipYsp:Z

    .line 2716
    iget-object v4, v0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v5, v0, Lcom/iptv/tvplayer/MainActivity;->sweepSettle:Ljava/lang/Runnable;

    invoke-virtual {v4, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2717
    iget-boolean v4, v0, Lcom/iptv/tvplayer/MainActivity;->ownSrc:Z

    if-eqz v4, :cond_9

    iget-boolean v4, v1, Lcom/iptv/tvplayer/Channel;->ysp:Z

    if-nez v4, :cond_9

    iget-object v4, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v4, :cond_9

    iget-object v4, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-static {v4}, Lcom/iptv/tvplayer/YspSource;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 2719
    iget-object v4, v0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v5, v0, Lcom/iptv/tvplayer/MainActivity;->sweepSettle:Ljava/lang/Runnable;

    invoke-virtual {v4, v5, v12, v13}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_9
    const/4 v4, 0x0

    .line 2721
    iput-boolean v4, v0, Lcom/iptv/tvplayer/MainActivity;->webAltUsed:Z

    .line 2722
    iput v4, v0, Lcom/iptv/tvplayer/MainActivity;->webPageSlot:I

    .line 2723
    iput-boolean v4, v0, Lcom/iptv/tvplayer/MainActivity;->yspOffForNow:Z

    .line 2726
    iget-boolean v5, v0, Lcom/iptv/tvplayer/MainActivity;->webSlotMem:Z

    if-eqz v5, :cond_a

    iget-object v5, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v5, :cond_a

    .line 2727
    invoke-virtual {v0, v15, v4}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "webslot_"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 2728
    invoke-interface {v5, v6, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 2729
    iget-object v4, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-direct {v0, v4}, Lcom/iptv/tvplayer/MainActivity;->pageCount(Ljava/lang/String;)I

    move-result v4

    if-lez v5, :cond_a

    if-ge v5, v4, :cond_a

    .line 2731
    iput v5, v0, Lcom/iptv/tvplayer/MainActivity;->webPageSlot:I

    const/4 v6, 0x1

    .line 2732
    iput-boolean v6, v0, Lcom/iptv/tvplayer/MainActivity;->webAltUsed:Z

    .line 2733
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "\u5b98\u7f51\u9875\u8fd9\u5957\u4e0a\u6b21\u80fd\u64ad\uff08"

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/2addr v5, v6

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "\uff09\uff0c\u8fd9\u6b21\u76f4\u63a5\u7528"

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2741
    :cond_a
    iget-object v4, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-direct {v0, v4}, Lcom/iptv/tvplayer/MainActivity;->webFailCooling(Ljava/lang/String;)Z

    move-result v4

    xor-int/lit8 v5, v4, 0x1

    .line 2742
    iput-boolean v5, v0, Lcom/iptv/tvplayer/MainActivity;->useOfficial:Z

    if-eqz v4, :cond_b

    .line 2744
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u5b98\u7f51\u9875\u8fd9\u53f0 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-direct {v0, v5}, Lcom/iptv/tvplayer/MainActivity;->webFailMinutes(Ljava/lang/String;)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " \u5206\u949f\u524d\u5931\u8d25\u8fc7\uff0c\u51b7\u9759\u671f\u5185\u76f4\u63a5\u8d70\u7ebf\u8def "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    const/4 v6, 0x1

    add-int/2addr v5, v6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2748
    :cond_b
    iget-boolean v4, v0, Lcom/iptv/tvplayer/MainActivity;->directUrlOnly:Z

    const-string v5, ""

    if-eqz v4, :cond_c

    .line 2751
    iget-object v4, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 2752
    iget-object v4, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x0

    .line 2753
    iput v4, v0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    .line 2754
    iget-object v6, v0, Lcom/iptv/tvplayer/MainActivity;->triedIdx:Ljava/util/Set;

    invoke-interface {v6}, Ljava/util/Set;->clear()V

    .line 2755
    iput v4, v0, Lcom/iptv/tvplayer/MainActivity;->timeoutTries:I

    .line 2756
    iput-boolean v4, v0, Lcom/iptv/tvplayer/MainActivity;->directUrlOnly:Z

    goto/16 :goto_9

    :cond_c
    if-eqz v16, :cond_d

    .line 2757
    iget-object v4, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    if-ltz v4, :cond_d

    .line 2758
    iget-object v4, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    iput v4, v0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    goto/16 :goto_9

    .line 2760
    :cond_d
    invoke-direct/range {p0 .. p1}, Lcom/iptv/tvplayer/MainActivity;->collectSources(Lcom/iptv/tvplayer/Channel;)V

    .line 2761
    iget-object v4, v0, Lcom/iptv/tvplayer/MainActivity;->triedIdx:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->clear()V

    const/4 v4, 0x0

    .line 2762
    iput v4, v0, Lcom/iptv/tvplayer/MainActivity;->timeoutTries:I

    .line 2767
    iget-boolean v6, v0, Lcom/iptv/tvplayer/MainActivity;->rememberLine:Z

    if-eqz v6, :cond_f

    .line 2768
    invoke-virtual {v0, v15, v4}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "line_"

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2769
    invoke-interface {v6, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2770
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_f

    const/4 v6, 0x0

    .line 2771
    :goto_4
    iget-object v7, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_f

    .line 2772
    iget-object v7, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/iptv/tvplayer/Channel;

    iget-object v7, v7, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_e

    .line 2773
    iput v6, v0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    .line 2774
    iget-object v1, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iptv/tvplayer/Channel;

    const/4 v4, 0x1

    goto :goto_5

    :cond_e
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_f
    const/4 v4, 0x0

    .line 2784
    :goto_5
    iget-boolean v6, v0, Lcom/iptv/tvplayer/MainActivity;->smartPick:Z

    const-string v7, "/proxy/"

    if-eqz v6, :cond_12

    iget-object v6, v1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    if-eqz v6, :cond_12

    iget-object v6, v1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    const-string v9, "/relay/"

    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_12

    const/4 v6, 0x0

    .line 2785
    :goto_6
    iget-object v10, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    if-ge v6, v10, :cond_12

    .line 2786
    iget-object v10, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v10, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/iptv/tvplayer/Channel;

    iget-object v10, v10, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    if-nez v10, :cond_10

    move-object v10, v5

    goto :goto_7

    :cond_10
    iget-object v10, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v10, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/iptv/tvplayer/Channel;

    iget-object v10, v10, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    .line 2787
    :goto_7
    invoke-virtual {v10, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_11

    invoke-virtual {v10, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_11

    .line 2788
    invoke-direct {v0, v10}, Lcom/iptv/tvplayer/MainActivity;->isGuessedOnly(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_11

    const-string v12, "http"

    invoke-virtual {v10, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_11

    .line 2789
    iput v6, v0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    .line 2790
    iget-object v1, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iptv/tvplayer/Channel;

    goto :goto_8

    :cond_11
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 2798
    :cond_12
    :goto_8
    iget-boolean v6, v0, Lcom/iptv/tvplayer/MainActivity;->smartPick:Z

    if-eqz v6, :cond_13

    if-nez v4, :cond_13

    iget-object v4, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v6, 0x1

    if-le v4, v6, :cond_13

    iget-object v4, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    const/4 v6, 0x0

    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/iptv/tvplayer/Channel;

    iget-object v4, v4, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    if-eqz v4, :cond_13

    iget-object v4, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    .line 2799
    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/iptv/tvplayer/Channel;

    iget-object v4, v4, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_13

    iget-object v4, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    .line 2800
    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/iptv/tvplayer/Channel;

    iget-object v4, v4, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-direct {v0, v4}, Lcom/iptv/tvplayer/MainActivity;->isGuessedOnly(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_13

    .line 2801
    iput v6, v0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    .line 2802
    iget-object v1, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iptv/tvplayer/Channel;

    .line 2805
    :cond_13
    :goto_9
    iget-object v4, v0, Lcom/iptv/tvplayer/MainActivity;->triedIdx:Ljava/util/Set;

    iget v6, v0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2806
    iput-object v1, v0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    .line 2807
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "\u64ad\u653e "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u7ebf\u8def "

    .line 2808
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    const/4 v7, 0x1

    add-int/2addr v6, v7

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v6, 0x2f

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u2192 "

    .line 2809
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2810
    iget-object v6, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_14

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/iptv/tvplayer/Channel;

    .line 2811
    const-string v9, "\n  "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v7, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a

    .line 2813
    :cond_14
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2814
    iget-object v4, v0, Lcom/iptv/tvplayer/MainActivity;->nowPlaying:Landroid/widget/TextView;

    iget-object v6, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2815
    iget-object v4, v0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    invoke-virtual {v4, v1}, Lcom/iptv/tvplayer/ChannelAdapter;->setPlaying(Lcom/iptv/tvplayer/Channel;)V

    const/4 v4, 0x0

    .line 2816
    invoke-virtual {v0, v15, v4}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v6, "lastChannel"

    iget-object v7, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    .line 2817
    invoke-interface {v4, v6, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 2818
    iget-object v6, v1, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    if-nez v6, :cond_15

    move-object v6, v5

    goto :goto_b

    :cond_15
    iget-object v6, v1, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    :goto_b
    const-string v7, "lastGroup"

    invoke-interface {v4, v7, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2827
    iget-boolean v4, v0, Lcom/iptv/tvplayer/MainActivity;->ownSrc:Z

    if-eqz v4, :cond_16

    iget-boolean v4, v1, Lcom/iptv/tvplayer/Channel;->ysp:Z

    if-nez v4, :cond_16

    iget-boolean v4, v0, Lcom/iptv/tvplayer/MainActivity;->yspOffForNow:Z

    if-nez v4, :cond_16

    if-nez v11, :cond_16

    iget-boolean v4, v0, Lcom/iptv/tvplayer/MainActivity;->sweepSkipYsp:Z

    if-nez v4, :cond_16

    iget-object v4, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v4, :cond_16

    iget-object v4, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    .line 2828
    invoke-static {v4}, Lcom/iptv/tvplayer/YspSource;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_16

    iget-object v4, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-direct {v0, v4}, Lcom/iptv/tvplayer/MainActivity;->yspCooling(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_16

    .line 2829
    iget-object v4, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-static {v4}, Lcom/iptv/tvplayer/YspSource;->spec(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_c

    :cond_16
    const/4 v4, 0x0

    .line 2831
    :goto_c
    iget-boolean v6, v0, Lcom/iptv/tvplayer/MainActivity;->useOfficial:Z

    if-eqz v6, :cond_17

    iget-boolean v6, v0, Lcom/iptv/tvplayer/MainActivity;->webOfficial:Z

    if-eqz v6, :cond_17

    iget-boolean v6, v0, Lcom/iptv/tvplayer/MainActivity;->webPageFailed:Z

    if-nez v6, :cond_17

    iget-boolean v6, v0, Lcom/iptv/tvplayer/MainActivity;->webViewUsable:Z

    if-eqz v6, :cond_17

    iget-object v6, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v6, :cond_17

    .line 2832
    iget-object v6, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-direct {v0, v6}, Lcom/iptv/tvplayer/MainActivity;->pickPage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_d

    :cond_17
    const/4 v6, 0x0

    :goto_d
    if-nez v6, :cond_18

    const/4 v7, 0x0

    .line 2834
    iput-boolean v7, v0, Lcom/iptv/tvplayer/MainActivity;->useOfficial:Z

    .line 2836
    :cond_18
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "\u6e90\u5217\u8868\uff1a\u5b98\u7f51="

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v9, v0, Lcom/iptv/tvplayer/MainActivity;->useOfficial:Z

    if-eqz v9, :cond_19

    .line 2837
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u5f53\u524d "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v10, v0, Lcom/iptv/tvplayer/MainActivity;->webPageSlot:I

    const/4 v11, 0x1

    add-int/2addr v10, v11

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-direct {v0, v10}, Lcom/iptv/tvplayer/MainActivity;->pageCount(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_e

    :cond_19
    const-string v9, "\u5426"

    :goto_e
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v6, :cond_1a

    .line 2838
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, " \u9875\u9762="

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_f

    :cond_1a
    move-object v9, v5

    :goto_f
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " m3u="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    .line 2839
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " silent="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 2836
    invoke-static {v8, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v7, 0x3

    if-nez v6, :cond_1b

    .line 2844
    iget v9, v0, Lcom/iptv/tvplayer/MainActivity;->engine:I

    if-ne v9, v7, :cond_1b

    iget-boolean v9, v0, Lcom/iptv/tvplayer/MainActivity;->webToSmart:Z

    if-nez v9, :cond_1b

    const/4 v9, 0x1

    .line 2845
    iput-boolean v9, v0, Lcom/iptv/tvplayer/MainActivity;->webToSmart:Z

    const/4 v9, 0x0

    .line 2846
    iput v9, v0, Lcom/iptv/tvplayer/MainActivity;->autoLevel:I

    .line 2850
    :cond_1b
    iget v9, v0, Lcom/iptv/tvplayer/MainActivity;->engine:I

    const/4 v10, 0x2

    if-ne v9, v7, :cond_1e

    .line 2851
    iget-boolean v11, v0, Lcom/iptv/tvplayer/MainActivity;->webToSmart:Z

    if-eqz v11, :cond_1e

    .line 2852
    iget v9, v0, Lcom/iptv/tvplayer/MainActivity;->autoLevel:I

    if-lt v9, v10, :cond_1c

    const/4 v9, 0x2

    goto :goto_10

    :cond_1c
    const/4 v11, 0x1

    if-ne v9, v11, :cond_1d

    const/4 v9, 0x1

    goto :goto_10

    :cond_1d
    const/4 v9, 0x0

    :cond_1e
    :goto_10
    const/4 v13, 0x1

    iget-object v12, v1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    if-eqz v12, :cond_1i

    const-string v15, "ysp.cctv.cn"

    invoke-virtual {v12, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_27

    :cond_1i
    if-eqz v4, :cond_21

    .line 2856
    iget-boolean v3, v0, Lcom/iptv/tvplayer/MainActivity;->preSign:Z

    if-eqz v3, :cond_1f

    iget-object v3, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-direct {v0, v3}, Lcom/iptv/tvplayer/MainActivity;->cachedYspUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_11

    :cond_1f
    const/4 v3, 0x0

    :goto_11
    if-eqz v3, :cond_20

    invoke-static {v3}, Lcom/iptv/tvplayer/YspSource;->urlFresh(Ljava/lang/String;)Z

    move-result v16

    if-nez v16, :cond_20

    .line 2858
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u9884\u7b7e\u547d\u4e2d "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2859
    invoke-direct {v0, v1, v4, v3, v2}, Lcom/iptv/tvplayer/MainActivity;->playYspCached(Lcom/iptv/tvplayer/Channel;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    :cond_20
    const/4 v5, 0x0

    const-string v6, "PLAY"

    const-string v7, "\u5185\u7f6e\u7ebf\u8def\uff1a\u73b0\u573a\u7b7e\u51fa"

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {v0, v1, v4, v5, v2}, Lcom/iptv/tvplayer/MainActivity;->playYspCached(Lcom/iptv/tvplayer/Channel;Ljava/lang/String;Ljava/lang/String;Z)V
    return-void

    .line 2872
    :cond_21
    iget-boolean v11, v1, Lcom/iptv/tvplayer/Channel;->ysp:Z

    if-eqz v11, :cond_27

    .line 2874
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "\u81ea\u6709\u6e90\u64ad\u672c\u5730\u6e05\u5355 eff="

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-ne v9, v10, :cond_22

    .line 2876
    invoke-direct {v0, v1}, Lcom/iptv/tvplayer/MainActivity;->playIjk(Lcom/iptv/tvplayer/Channel;)V

    :goto_12
    const/4 v10, 0x1

    goto/16 :goto_16

    :cond_22
    const/4 v3, 0x1

    if-ne v9, v3, :cond_23

    .line 2878
    invoke-direct {v0, v1}, Lcom/iptv/tvplayer/MainActivity;->playSystem(Lcom/iptv/tvplayer/Channel;)V

    goto :goto_12

    .line 2880
    :cond_23
    iget-object v3, v0, Lcom/iptv/tvplayer/MainActivity;->playerView:Landroidx/media3/ui/PlayerView;

    const/4 v10, 0x0

    invoke-virtual {v3, v10}, Landroidx/media3/ui/PlayerView;->setVisibility(I)V

    .line 2881
    iget-object v3, v0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    const/16 v10, 0x8

    if-eqz v3, :cond_24

    .line 2882
    invoke-virtual {v3, v10}, Landroid/widget/VideoView;->setVisibility(I)V

    .line 2884
    :cond_24
    iget-object v3, v0, Lcom/iptv/tvplayer/MainActivity;->ijkView:Landroid/view/SurfaceView;

    if-eqz v3, :cond_25

    .line 2885
    invoke-virtual {v3, v10}, Landroid/view/SurfaceView;->setVisibility(I)V

    .line 2887
    :cond_25
    iget-object v3, v0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v3, :cond_26

    .line 2888
    invoke-virtual {v3, v10}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 2890
    :cond_26
    invoke-direct {v0, v1}, Lcom/iptv/tvplayer/MainActivity;->playExo(Lcom/iptv/tvplayer/Channel;)V

    goto :goto_12

    :cond_27
    if-nez v6, :cond_30

    .line 2892
    iget-boolean v3, v0, Lcom/iptv/tvplayer/MainActivity;->webViewUsable:Z

    if-eqz v3, :cond_28

    iget v3, v0, Lcom/iptv/tvplayer/MainActivity;->autoLevel:I

    if-eq v3, v7, :cond_30

    if-ne v9, v7, :cond_28

    goto :goto_15

    .line 2894
    :cond_28
    iget v3, v0, Lcom/iptv/tvplayer/MainActivity;->autoLevel:I

    if-eq v3, v10, :cond_2f

    if-ne v9, v10, :cond_29

    goto :goto_14

    :cond_29
    const/4 v10, 0x1

    if-eq v3, v10, :cond_2e

    if-ne v9, v10, :cond_2a

    goto :goto_13

    .line 2899
    :cond_2a
    iget-object v3, v0, Lcom/iptv/tvplayer/MainActivity;->playerView:Landroidx/media3/ui/PlayerView;

    const/4 v11, 0x0

    invoke-virtual {v3, v11}, Landroidx/media3/ui/PlayerView;->setVisibility(I)V

    .line 2900
    iget-object v3, v0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    const/16 v11, 0x8

    if-eqz v3, :cond_2b

    .line 2901
    invoke-virtual {v3, v11}, Landroid/widget/VideoView;->setVisibility(I)V

    .line 2903
    :cond_2b
    iget-object v3, v0, Lcom/iptv/tvplayer/MainActivity;->ijkView:Landroid/view/SurfaceView;

    if-eqz v3, :cond_2c

    .line 2904
    invoke-virtual {v3, v11}, Landroid/view/SurfaceView;->setVisibility(I)V

    .line 2906
    :cond_2c
    iget-object v3, v0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v3, :cond_2d

    .line 2907
    invoke-virtual {v3, v11}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 2909
    :cond_2d
    invoke-direct {v0, v1}, Lcom/iptv/tvplayer/MainActivity;->playExo(Lcom/iptv/tvplayer/Channel;)V

    goto :goto_16

    .line 2897
    :cond_2e
    :goto_13
    invoke-direct {v0, v1}, Lcom/iptv/tvplayer/MainActivity;->playSystem(Lcom/iptv/tvplayer/Channel;)V

    goto :goto_16

    :cond_2f
    :goto_14
    const/4 v10, 0x1

    .line 2895
    invoke-direct {v0, v1}, Lcom/iptv/tvplayer/MainActivity;->playIjk(Lcom/iptv/tvplayer/Channel;)V

    goto :goto_16

    :cond_30
    :goto_15
    const/4 v10, 0x1

    .line 2893
    invoke-direct {v0, v1, v6}, Lcom/iptv/tvplayer/MainActivity;->playWeb(Lcom/iptv/tvplayer/Channel;Ljava/lang/String;)V

    .line 2912
    :goto_16
    iget-object v3, v0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v11, v0, Lcom/iptv/tvplayer/MainActivity;->srcTimeoutTask:Ljava/lang/Runnable;

    invoke-virtual {v3, v11}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2913
    iget v3, v0, Lcom/iptv/tvplayer/MainActivity;->timeoutSec:I

    if-lez v3, :cond_37

    const-wide/16 v11, 0x2d

    if-nez v4, :cond_36

    .line 2918
    iget-boolean v3, v1, Lcom/iptv/tvplayer/Channel;->ysp:Z

    if-eqz v3, :cond_31

    goto :goto_18

    :cond_31
    if-eqz v6, :cond_35

    .line 2924
    iget-object v3, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-direct {v0, v3}, Lcom/iptv/tvplayer/MainActivity;->webFailCooling(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_32

    iget-boolean v3, v0, Lcom/iptv/tvplayer/MainActivity;->webManualPick:Z

    if-nez v3, :cond_32

    const-wide/16 v11, 0xc

    .line 2925
    :cond_32
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v13, "\u5b98\u7f51\u9875\u672c\u6b21\u7b49\u5f85 "

    invoke-direct {v3, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v13, "s\uff08"

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2926
    iget-object v13, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-direct {v0, v13}, Lcom/iptv/tvplayer/MainActivity;->webFailCooling(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_33

    const-string v13, "\u521a\u5931\u8d25\u8fc7\uff0c\u51b7\u5374\u4e2d"

    goto :goto_17

    :cond_33
    const-string v13, "\u6b63\u5e38"

    :goto_17
    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2927
    iget-boolean v13, v0, Lcom/iptv/tvplayer/MainActivity;->webManualPick:Z

    if-eqz v13, :cond_34

    const-string v5, "\uff0c\u624b\u52a8\u5207\u56de"

    :cond_34
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\uff09"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2925
    invoke-static {v8, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x0

    .line 2928
    iput-boolean v3, v0, Lcom/iptv/tvplayer/MainActivity;->webManualPick:Z

    goto :goto_19

    :cond_35
    const/4 v3, 0x0

    .line 2930
    iget v5, v0, Lcom/iptv/tvplayer/MainActivity;->timeoutSec:I

    int-to-long v11, v5

    goto :goto_19

    :cond_36
    :goto_18
    const/4 v3, 0x0

    .line 2932
    :goto_19
    iget-object v5, v0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v8, v0, Lcom/iptv/tvplayer/MainActivity;->srcTimeoutTask:Ljava/lang/Runnable;

    const-wide/16 v13, 0x3e8

    mul-long v11, v11, v13

    invoke-virtual {v5, v8, v11, v12}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1a

    :cond_37
    const/4 v3, 0x0

    :goto_1a
    if-nez v2, :cond_3d

    .line 2935
    invoke-direct {v0, v1}, Lcom/iptv/tvplayer/MainActivity;->showOsd(Lcom/iptv/tvplayer/Channel;)V

    .line 2938
    iget-boolean v2, v0, Lcom/iptv/tvplayer/MainActivity;->firstFrameShown:Z

    if-nez v2, :cond_3d

    if-nez v4, :cond_39

    .line 2939
    iget-boolean v2, v1, Lcom/iptv/tvplayer/Channel;->ysp:Z

    if-nez v2, :cond_39

    if-nez v6, :cond_38

    iget-boolean v2, v0, Lcom/iptv/tvplayer/MainActivity;->webViewUsable:Z

    if-eqz v2, :cond_39

    iget v2, v0, Lcom/iptv/tvplayer/MainActivity;->autoLevel:I

    if-eq v2, v7, :cond_38

    if-ne v9, v7, :cond_39

    :cond_38
    const/4 v3, 0x1

    :cond_39
    if-nez v4, :cond_3c

    .line 2941
    iget-boolean v1, v1, Lcom/iptv/tvplayer/Channel;->ysp:Z

    if-eqz v1, :cond_3a

    goto :goto_1b

    :cond_3a
    if-eqz v3, :cond_3b

    .line 2942
    const-string v1, "\u7f51\u9875\u8fde\u63a5\u4e2d\u2026\uff08\u5b98\u7f51\u8f83\u6162\uff0c\u6700\u591a\u7b49 45 \u79d2\uff09"

    goto :goto_1c

    :cond_3b
    const-string v1, "\u76f4\u64ad\u6e90\u8fde\u63a5\u4e2d\u2026"

    goto :goto_1c

    .line 2941
    :cond_3c
    :goto_1b
    const-string v1, "\u592e\u89c6\u9891\u76f4\u8fde\u4e2d\u2026"

    :goto_1c
    invoke-direct {v0, v1}, Lcom/iptv/tvplayer/MainActivity;->showHintSticky(Ljava/lang/String;)V

    :cond_3d
    return-void
.end method

.method private playExo(Lcom/iptv/tvplayer/Channel;)V
    .locals 2

    .line 3797
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->stopIjk()V

    .line 3798
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->stopWeb()V

    .line 3799
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    .line 3800
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 3804
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    if-nez v0, :cond_1

    .line 3805
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->buildPlayer()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    if-nez v0, :cond_1

    .line 3807
    const-string p1, "\u64ad\u653e\u5668\u8fd8\u6ca1\u51c6\u5907\u597d\uff0c\u7a0d\u540e\u518d\u8bd5"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    return-void

    .line 3811
    :cond_1
    new-instance v0, Landroidx/media3/common/MediaItem$Builder;

    invoke-direct {v0}, Landroidx/media3/common/MediaItem$Builder;-><init>()V

    iget-object v1, p1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroidx/media3/common/MediaItem$Builder;->setUri(Ljava/lang/String;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object v0

    .line 3812
    iget-object p1, p1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 3813
    const-string v1, ".m3u8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 3814
    const-string p1, "application/x-mpegURL"

    invoke-virtual {v0, p1}, Landroidx/media3/common/MediaItem$Builder;->setMimeType(Ljava/lang/String;)Landroidx/media3/common/MediaItem$Builder;

    goto :goto_0

    .line 3815
    :cond_2
    const-string v1, ".flv"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 3816
    const-string p1, "video/x-flv"

    invoke-virtual {v0, p1}, Landroidx/media3/common/MediaItem$Builder;->setMimeType(Ljava/lang/String;)Landroidx/media3/common/MediaItem$Builder;

    .line 3818
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-virtual {v0}, Landroidx/media3/common/MediaItem$Builder;->build()Landroidx/media3/common/MediaItem;

    move-result-object v0

    invoke-interface {p1, v0}, Landroidx/media3/exoplayer/ExoPlayer;->setMediaItem(Landroidx/media3/common/MediaItem;)V

    .line 3819
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->prepare()V

    .line 3820
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->play()V

    return-void
.end method

.method private playIjk(Lcom/iptv/tvplayer/Channel;)V
    .locals 3

    .line 4234
    :try_start_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->stop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4238
    :catchall_0
    :try_start_1
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    nop

    .line 4241
    :goto_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->playerView:Landroidx/media3/ui/PlayerView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroidx/media3/ui/PlayerView;->setVisibility(I)V

    .line 4242
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    if-eqz v0, :cond_0

    .line 4243
    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setVisibility(I)V

    .line 4245
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ijkView:Landroid/view/SurfaceView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/SurfaceView;->setVisibility(I)V

    .line 4246
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->stopWeb()V

    .line 4247
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    .line 4248
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 4250
    :cond_1
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->ensureIjk()V

    .line 4252
    :try_start_2
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ijk:Ltv/danmaku/ijk/media/player/IjkMediaPlayer;

    invoke-virtual {v0}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->reset()V

    .line 4253
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ijk:Ltv/danmaku/ijk/media/player/IjkMediaPlayer;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->ijkView:Landroid/view/SurfaceView;

    invoke-virtual {v1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setDisplay(Landroid/view/SurfaceHolder;)V

    .line 4254
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ijk:Ltv/danmaku/ijk/media/player/IjkMediaPlayer;

    iget v1, p0, Lcom/iptv/tvplayer/MainActivity;->volume:F

    invoke-virtual {v0, v1, v1}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setVolume(FF)V

    .line 4255
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ijk:Ltv/danmaku/ijk/media/player/IjkMediaPlayer;

    iget-object p1, p1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 4256
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ijk:Ltv/danmaku/ijk/media/player/IjkMediaPlayer;

    invoke-virtual {p1}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->prepareAsync()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p1

    .line 4258
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IJK \u542f\u52a8\u5931\u8d25\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->handleFail(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private playSystem(Lcom/iptv/tvplayer/Channel;)V
    .locals 3

    .line 4291
    :try_start_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 4295
    :catch_0
    :try_start_1
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    nop

    .line 4298
    :goto_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->playerView:Landroidx/media3/ui/PlayerView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroidx/media3/ui/PlayerView;->setVisibility(I)V

    .line 4299
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/VideoView;->setVisibility(I)V

    .line 4300
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ijkView:Landroid/view/SurfaceView;

    if-eqz v0, :cond_0

    .line 4301
    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setVisibility(I)V

    .line 4303
    :cond_0
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->stopIjk()V

    .line 4304
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->stopWeb()V

    .line 4305
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    .line 4306
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 4308
    :cond_1
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    new-instance v1, Lcom/iptv/tvplayer/MainActivity$56;

    invoke-direct {v1, p0}, Lcom/iptv/tvplayer/MainActivity$56;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 4328
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    new-instance v1, Lcom/iptv/tvplayer/MainActivity$57;

    invoke-direct {v1, p0}, Lcom/iptv/tvplayer/MainActivity$57;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnInfoListener(Landroid/media/MediaPlayer$OnInfoListener;)V

    .line 4341
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    new-instance v1, Lcom/iptv/tvplayer/MainActivity$58;

    invoke-direct {v1, p0}, Lcom/iptv/tvplayer/MainActivity$58;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 4348
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    iget-object p1, p1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;)V

    return-void
.end method

.method private playWeb(Lcom/iptv/tvplayer/Channel;Ljava/lang/String;)V
    .locals 6

    .line 3994
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->stopIjk()V

    .line 3996
    :try_start_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->stop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4000
    :catchall_0
    :try_start_1
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    nop

    .line 4003
    :goto_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->playerView:Landroidx/media3/ui/PlayerView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroidx/media3/ui/PlayerView;->setVisibility(I)V

    .line 4004
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    if-eqz v0, :cond_0

    .line 4005
    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setVisibility(I)V

    .line 4007
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ijkView:Landroid/view/SurfaceView;

    if-eqz v0, :cond_1

    .line 4008
    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setVisibility(I)V

    .line 4010
    :cond_1
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_2

    .line 4012
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->webViewUsable:Z

    .line 4013
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->webPageFailed:Z

    .line 4014
    const-string p1, "\u7cfb\u7edf WebView \u4e0d\u53ef\u7528"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->handleFail(Ljava/lang/String;)V

    return-void

    .line 4017
    :cond_2
    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 4018
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->webPlaying:Z

    const/4 v0, 0x0

    .line 4019
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->webIdentText:Ljava/lang/String;

    .line 4021
    iget-object v0, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object v0, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->webPageFailedFor:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 4022
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->webPageFailed:Z

    :cond_3
    if-eqz p2, :cond_6

    .line 4027
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->webPageMode:Z

    .line 4029
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u7f51\u9875\u6863\u8d70\u5b98\u7f51\u76f4\u64ad\u9875\uff1a"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "PLAY"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4030
    const-string v0, "  \u2192 \u7f51\u9875\u6863"

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->logMem(Ljava/lang/String;)V

    .line 4032
    :try_start_2
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    .line 4034
    :catchall_2
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->webPageMode:Z

    .line 4036
    :goto_1
    iget-boolean p2, p0, Lcom/iptv/tvplayer/MainActivity;->webPageMode:Z

    if-eqz p2, :cond_6

    .line 4038
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    new-instance p2, Lcom/iptv/tvplayer/MainActivity$50;

    invoke-direct {p2, p0}, Lcom/iptv/tvplayer/MainActivity$50;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    const-wide/16 v3, 0x9c4

    invoke-virtual {p1, p2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const-wide/high16 p1, -0x4010000000000000L    # -1.0

    .line 4061
    iput-wide p1, p0, Lcom/iptv/tvplayer/MainActivity;->webPollMax:D

    const-wide/16 p1, 0x0

    .line 4062
    iput-wide p1, p0, Lcom/iptv/tvplayer/MainActivity;->webPollAt:J

    .line 4063
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object p2, p0, Lcom/iptv/tvplayer/MainActivity;->webPollTask:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 4064
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object p2, p0, Lcom/iptv/tvplayer/MainActivity;->webPollTask:Ljava/lang/Runnable;

    const-wide/16 v3, 0xbb8

    invoke-virtual {p1, p2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 4065
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/iptv/tvplayer/MainActivity;->webPageStartAt:J

    .line 4066
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object p2, p0, Lcom/iptv/tvplayer/MainActivity;->webProgressTask:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 4067
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object p2, p0, Lcom/iptv/tvplayer/MainActivity;->webProgressTask:Ljava/lang/Runnable;

    const-wide/16 v3, 0xfa0

    invoke-virtual {p1, p2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 4070
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string p2, "webfreeze"

    invoke-virtual {p1, p2, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v1, :cond_4

    .line 4071
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    new-instance p2, Lcom/iptv/tvplayer/MainActivity$51;

    invoke-direct {p2, p0}, Lcom/iptv/tvplayer/MainActivity$51;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    const-wide/16 v3, 0x2710

    invoke-virtual {p1, p2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 4088
    :cond_4
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string p2, "webstall"

    invoke-virtual {p1, p2, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v1, :cond_5

    .line 4089
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    new-instance p2, Lcom/iptv/tvplayer/MainActivity$52;

    invoke-direct {p2, p0}, Lcom/iptv/tvplayer/MainActivity$52;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    const-wide/16 v0, 0x2328

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5
    return-void

    .line 4102
    :cond_6
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->webPageMode:Z

    .line 4103
    iget-boolean p2, p0, Lcom/iptv/tvplayer/MainActivity;->firstFrameShown:Z

    if-nez p2, :cond_7

    .line 4104
    const-string p2, "\u7f51\u9875\u8fde\u63a5\u4e2d\u2026\uff08\u5b98\u7f51\u8f83\u6162\uff0c\u6700\u591a\u7b49 45 \u79d2\uff09"

    invoke-direct {p0, p2}, Lcom/iptv/tvplayer/MainActivity;->showHintSticky(Ljava/lang/String;)V

    .line 4107
    :cond_7
    iget-object p1, p1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    const-string p2, "\""

    const-string v0, "%22"

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 4108
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "<!doctype html><html><head><meta name=\'viewport\' content=\'width=device-width,initial-scale=1\'><style>html,body{margin:0;height:100%;background:#000;overflow:hidden}video{width:100%;height:100%;object-fit:contain;background:#000}</style></head><body><video id=\'v\' src=\""

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" autoplay playsinline></video><script>var v=document.getElementById(\'v\');var ok=false;function chk(){if(!ok&&v.currentTime>0.3&&v.readyState>=2){ok=true;try{ANDROID.webPlaying();}catch(e){}}}setInterval(chk,500);var lastT=0,same=0;setInterval(function(){if(!ok)return;var t=v.currentTime;if(t>lastT+0.05){lastT=t;same=0;}else{same++;if(same>=12){same=0;try{ANDROID.webStalled();}catch(e){}}}},500);v.addEventListener(\'error\',function(){try{ANDROID.webError(\'code=\'+(v.error?v.error.code:\'?\'));}catch(e){}});v.play().catch(function(){v.muted=true;v.play().catch(function(e){try{ANDROID.webError(\'autoplay\');}catch(x){}});});setTimeout(function(){if(!ok){try{ANDROID.webNoVideo();}catch(e){}}},8000);</script></body></html>"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 4135
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    const-string v4, "utf-8"

    const/4 v5, 0x0

    const-string v1, "http://localhost/"

    const-string v3, "text/html"

    invoke-virtual/range {v0 .. v5}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private playYsp(Lcom/iptv/tvplayer/Channel;Ljava/lang/String;Z)V
    .locals 9

    .line 3017
    iget v3, p0, Lcom/iptv/tvplayer/MainActivity;->playSeq:I

    .line 3018
    iget-object v4, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    .line 3020
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u592e\u89c6\u9891\u76f4\u8fde\uff1a\u5f00\u59cb\u7b7e\u540d "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PLAY"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3021
    new-instance v7, Ljava/lang/Thread;

    new-instance v8, Lcom/iptv/tvplayer/MainActivity$44;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p2

    move-object v5, p1

    move v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/iptv/tvplayer/MainActivity$44;-><init>(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;ILjava/lang/String;Lcom/iptv/tvplayer/Channel;Z)V

    const-string p1, "ysp-ckey"

    invoke-direct {v7, v8, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 3129
    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private playYspCached(Lcom/iptv/tvplayer/Channel;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 9

    .line 3307
    iget-object v4, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    .line 3309
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u9884\u7b7e\u5730\u5740\u8d77\u64ad "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PLAY"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3310
    new-instance v7, Ljava/lang/Thread;

    new-instance v8, Lcom/iptv/tvplayer/MainActivity$48;

    move-object v0, v8

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move-object v5, p1

    move v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/iptv/tvplayer/MainActivity$48;-><init>(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/iptv/tvplayer/Channel;Z)V

    const-string p1, "ysp-cache"

    invoke-direct {v7, v8, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 3353
    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private pointerOverList(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 5029
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    .line 5032
    new-array v0, v0, [I

    .line 5033
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    invoke-virtual {v2, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 5034
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    .line 5035
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    .line 5036
    aget v3, v0, v1

    int-to-float v4, v3

    cmpl-float v4, v2, v4

    if-ltz v4, :cond_1

    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_1

    const/4 v2, 0x1

    aget v0, v0, v2

    int-to-float v3, v0

    cmpl-float v3, p1, v3

    if-ltz v3, :cond_1

    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    .line 5037
    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    add-int/2addr v0, v3

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    :goto_0
    return v1
.end method

.method private presignNext()V
    .locals 6

    .line 3189
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->preSign:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->ownSrc:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 3193
    :cond_0
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->presignIdx:I

    sget-object v2, Lcom/iptv/tvplayer/MainActivity;->PRESIGN_LIST:[Ljava/lang/String;

    array-length v3, v2

    if-lt v0, v3, :cond_1

    .line 3194
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->presignRunning:Z

    .line 3195
    const-string v0, "iptv"

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "presign_at"

    .line 3196
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3197
    const-string v0, "PLAY"

    const-string v1, "\u540e\u53f0\u9884\u7b7e\uff1a\u672c\u8f6e\u7ed3\u675f"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3200
    :cond_1
    aget-object v0, v2, v0

    .line 3201
    invoke-static {v0}, Lcom/iptv/tvplayer/YspSource;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 3202
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->presignIdx:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/iptv/tvplayer/MainActivity;->presignIdx:I

    .line 3203
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/iptv/tvplayer/MainActivity$45;

    invoke-direct {v1, p0}, Lcom/iptv/tvplayer/MainActivity$45;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    const-wide/16 v2, 0x320

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 3211
    :cond_2
    invoke-static {}, Lcom/iptv/tvplayer/YspProxy;->waitNeeded()J

    move-result-wide v1

    const-wide/16 v3, 0xbb8

    cmp-long v5, v1, v3

    if-lez v5, :cond_3

    .line 3214
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    new-instance v3, Lcom/iptv/tvplayer/MainActivity$46;

    invoke-direct {v3, p0}, Lcom/iptv/tvplayer/MainActivity$46;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    const-wide/16 v4, 0x1f4

    add-long/2addr v1, v4

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 3222
    :cond_3
    iget v1, p0, Lcom/iptv/tvplayer/MainActivity;->presignIdx:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->presignIdx:I

    .line 3223
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/iptv/tvplayer/MainActivity$47;

    invoke-direct {v2, p0, v0}, Lcom/iptv/tvplayer/MainActivity$47;-><init>(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V

    const-string v0, "presign"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 3266
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void

    .line 3190
    :cond_4
    :goto_0
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->presignRunning:Z

    return-void
.end method

.method private proxyGuess(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 110
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->proxyGuesses(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 111
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :goto_0
    return-object p1
.end method

.method private proxyGuesses(Ljava/lang/String;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 116
    const-string v0, ".m3u8"

    const-string v1, "/proxy/"

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_7

    .line 117
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_1

    .line 121
    :cond_0
    :try_start_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 122
    invoke-virtual {v3}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v4

    .line 123
    invoke-virtual {v3}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v3

    if-eqz v4, :cond_7

    if-eqz v3, :cond_7

    .line 124
    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto/16 :goto_1

    .line 129
    :cond_1
    invoke-static {v4}, Lcom/iptv/tvplayer/MainActivity;->isLanHost(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    return-object v2

    :cond_2
    const/16 v5, 0x2f

    .line 132
    invoke-virtual {v3, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    if-ltz v5, :cond_7

    .line 133
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    if-ne v5, v6, :cond_3

    goto :goto_1

    :cond_3
    add-int/lit8 v5, v5, 0x1

    .line 136
    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 137
    invoke-virtual {v3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_4

    .line 138
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x5

    invoke-virtual {v3, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 140
    :cond_4
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_7

    const-string v5, "."

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_7

    const-string v5, "proxy"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_1

    .line 143
    :cond_5
    const-string v5, "8082"

    const-string v7, "1905"

    filled-new-array {v5, v7}, [Ljava/lang/String;

    move-result-object v5

    :goto_0
    const/4 v7, 0x2

    if-ge v6, v7, :cond_7

    aget-object v7, v5, v6

    .line 144
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "http://"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ":"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 145
    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6

    invoke-interface {v2, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6

    .line 146
    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :catchall_0
    :cond_7
    :goto_1
    return-object v2
.end method

.method private pushBridgeState()V
    .locals 6

    .line 7686
    const-string v0, "VOICEHOLD"

    .line 0
    const-string v1, "\u63a8\u9001\u8bed\u97f3\u9ea6\u6865\u5f00\u5173 on="

    .line 7686
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->bridgeInstalled()Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 7690
    :cond_0
    :try_start_0
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 7692
    const-string v3, "com.peasun.aispeechgl"

    const-string v4, "com.peasun.aispeech.aimic.AIMicService"

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 7694
    const-string v3, "bridge_enabled"

    iget-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->voiceBridge:Z

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 7696
    :try_start_1
    invoke-virtual {p0, v2}, Lcom/iptv/tvplayer/MainActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    .line 7698
    :try_start_2
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1a

    if-lt v4, v5, :cond_1

    .line 7699
    invoke-static {p0, v2}, Lcom/iptv/tvplayer/BleVoice$$ExternalSyntheticApiModelOutline0;->m(Lcom/iptv/tvplayer/MainActivity;Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 7704
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceBridge:Z

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 7701
    :cond_1
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v1

    .line 7706
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u63a8\u9001\u8bed\u97f3\u9ea6\u6865\u5f00\u5173\u5931\u8d25\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method private readLocalText(Ljava/io/File;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 2601
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    .line 2602
    invoke-virtual {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz p1, :cond_1

    if-eqz v0, :cond_1

    .line 2604
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2605
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    move-object p1, v1

    :cond_1
    if-eqz p1, :cond_8

    .line 2610
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_4

    .line 2613
    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    long-to-int v1, v0

    new-array v0, v1, [B

    .line 2614
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_4

    sub-int v5, v1, v4

    .line 2617
    :try_start_0
    invoke-virtual {v2, v0, v4, v5}, Ljava/io/FileInputStream;->read([BII)I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-gez v5, :cond_3

    goto :goto_2

    :cond_3
    add-int/2addr v4, v5

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 2614
    :try_start_1
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1

    .line 2623
    :cond_4
    :goto_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 2624
    new-instance v2, Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-direct {v2, v0, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const/4 v4, 0x0

    .line 2626
    :goto_3
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    const v6, 0xfffd

    if-ge v3, v5, :cond_6

    .line 2627
    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-ne v5, v6, :cond_5

    add-int/lit8 v4, v4, 0x1

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_6
    if-lez v4, :cond_7

    .line 2633
    :try_start_2
    new-instance v3, Ljava/lang/String;

    const-string v4, "GBK"

    invoke-direct {v3, v0, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 2634
    invoke-virtual {v3, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-gez v0, :cond_7

    move-object v2, v3

    .line 2640
    :catchall_2
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u8bfb\u672c\u5730\u9891\u9053\u6587\u4ef6 "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\uff08"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u5b57\u8282\uff09"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PLAY"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 2611
    :cond_8
    :goto_4
    new-instance v0, Ljava/io/FileNotFoundException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u672c\u5730\u6587\u4ef6\u4e0d\u5b58\u5728\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p1, :cond_9

    const-string p1, ""

    goto :goto_5

    :cond_9
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    :goto_5
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private rebuildPlayer()V
    .locals 3

    .line 1457
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    .line 1458
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->playerView:Landroidx/media3/ui/PlayerView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/media3/ui/PlayerView;->setPlayer(Landroidx/media3/common/Player;)V

    .line 1459
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->release()V

    .line 1460
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->buildPlayer()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v1

    iput-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 1461
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->playerView:Landroidx/media3/ui/PlayerView;

    invoke-virtual {v2, v1}, Landroidx/media3/ui/PlayerView;->setPlayer(Landroidx/media3/common/Player;)V

    .line 1462
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    iget v2, p0, Lcom/iptv/tvplayer/MainActivity;->volume:F

    invoke-interface {v1, v2}, Landroidx/media3/exoplayer/ExoPlayer;->setVolume(F)V

    .line 1463
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->applyResize()V

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 1465
    invoke-direct {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    :cond_0
    return-void
.end method

.method private refreshCardLayout(I)V
    .locals 4

    const v0, 0x1020002

    .line 5097
    invoke-virtual {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 5098
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    goto :goto_0

    .line 5102
    :cond_0
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->digitNumView:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->forceLayout()V

    .line 5103
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->digitNameView:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->forceLayout()V

    .line 5104
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->forceLayout()V

    .line 5105
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-ne v1, v0, :cond_1

    .line 5106
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 5108
    :cond_1
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 5109
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result p1

    const/4 v2, -0x2

    const/16 v3, 0x11

    invoke-direct {v1, p1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 5112
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 5114
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    const/16 v0, 0x10

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 5116
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 5117
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->requestLayout()V

    :cond_2
    :goto_0
    return-void
.end method

.method private refreshList()V
    .locals 6

    .line 5769
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 5770
    const-string v1, "\u6536\u85cf"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5771
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 5772
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/iptv/tvplayer/Channel;

    .line 5773
    iget-object v4, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    if-eqz v4, :cond_0

    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->hiddenGroups:Ljava/util/Set;

    iget-object v5, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 5776
    :cond_1
    iget-object v4, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 5777
    iget-object v3, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 5780
    :cond_2
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->currentGroup:Ljava/lang/String;

    if-eqz v1, :cond_3

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const/4 v1, 0x0

    .line 5781
    iput-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->currentGroup:Ljava/lang/String;

    .line 5783
    :cond_3
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->groupLabels:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 5784
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->groupLabels:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 5785
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->groupAdapter:Lcom/iptv/tvplayer/GroupAdapter;

    if-eqz v1, :cond_4

    .line 5786
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->currentGroup:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lcom/iptv/tvplayer/GroupAdapter;->submit(Ljava/util/List;Ljava/lang/String;)V

    .line 5788
    :cond_4
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->filterChannels()V

    .line 5789
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->fitSidebarWidth()V

    return-void
.end method

.method private registerAssistReceiver()V
    .locals 2

    .line 2098
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->assistRx:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    return-void

    .line 2101
    :cond_0
    new-instance v0, Lcom/iptv/tvplayer/MainActivity$40;

    invoke-direct {v0, p0}, Lcom/iptv/tvplayer/MainActivity$40;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->assistRx:Landroid/content/BroadcastReceiver;

    .line 2108
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 2109
    const-string v1, "android.intent.action.ASSIST"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2110
    const-string v1, "android.speech.action.VOICE_SEARCH_HANDS_FREE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2112
    :try_start_0
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->assistRx:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/iptv/tvplayer/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 2114
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->assistRx:Landroid/content/BroadcastReceiver;

    :goto_0
    return-void
.end method

.method private releaseIjk()V
    .locals 1

    .line 4278
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ijk:Ltv/danmaku/ijk/media/player/IjkMediaPlayer;

    if-nez v0, :cond_0

    return-void

    .line 4282
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    .line 4285
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ijk:Ltv/danmaku/ijk/media/player/IjkMediaPlayer;

    return-void
.end method

.method private reloadFromPref()V
    .locals 5

    .line 2064
    const-string v0, "iptv"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2065
    const-string v2, "src"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2066
    const-string v4, "srcBak"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v2, :cond_0

    .line 2067
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    :cond_0
    move-object v2, v3

    .line 2070
    :cond_1
    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcMain:Ljava/lang/String;

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    move-object v3, v0

    .line 2071
    :goto_0
    iput-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->srcBak:Ljava/lang/String;

    const/4 v0, 0x0

    .line 2072
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    .line 2073
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->usingBackup:Z

    .line 2074
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->retryCount:I

    .line 2075
    invoke-direct {p0, v2, v3, v1}, Lcom/iptv/tvplayer/MainActivity;->loadPlaylist(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method private rememberCurrentLine()V
    .locals 3

    .line 3720
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->rememberLine:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v0, v0, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    .line 3723
    :cond_0
    const-string v0, "iptv"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "line_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v2, v2, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v2, v2, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    .line 3724
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3725
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u8bb0\u4f4f "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v1, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u2192 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v1, v1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PLAY"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method private rememberWebSlot()V
    .locals 3

    .line 7229
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->webSlotMem:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->useOfficial:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 7232
    :cond_0
    const-string v0, "iptv"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "webslot_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v2, v2, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/iptv/tvplayer/MainActivity;->webPageSlot:I

    .line 7233
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 7234
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->webPageSlot:I

    if-lez v0, :cond_1

    .line 7235
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u8bb0\u4f4f "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v1, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u7684\u5b98\u7f51\u9875 \u2192 \u7b2c "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/iptv/tvplayer/MainActivity;->webPageSlot:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u5957"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PLAY"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method

.method private requestMicIfNeeded()V
    .locals 2

    .line 2090
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    .line 2091
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-static {p0, v0}, Lcom/iptv/tvplayer/BleVoice$$ExternalSyntheticApiModelOutline0;->m(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    .line 2093
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3ea

    invoke-static {p0, v0, v1}, Lcom/iptv/tvplayer/BleVoice$$ExternalSyntheticApiModelOutline0;->m(Lcom/iptv/tvplayer/MainActivity;[Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method private resumePlayback()V
    .locals 2

    .line 4723
    :try_start_0
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->engine:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 4724
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_1

    .line 4725
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    goto :goto_0

    .line 4727
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_1

    .line 4728
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->play()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    const/4 v0, 0x0

    .line 4732
    iput-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->tsPaused:Z

    return-void
.end method

.method private static sameGroup(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    if-nez p0, :cond_1

    if-nez p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0

    .line 3659
    :cond_1
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private saveFavs()V
    .locals 3

    .line 5872
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 5873
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->favs:Ljava/util/LinkedHashSet;

    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 5874
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 5876
    :cond_0
    const-string v1, "iptv"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "favs"

    .line 5877
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private saveSettings()V
    .locals 4

    .line 1633
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1634
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->hiddenGroups:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1635
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_0

    const/4 v3, 0x1

    .line 1636
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1638
    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1640
    :cond_1
    const-string v1, "iptv"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "resizeModeV2"

    iget v3, p0, Lcom/iptv/tvplayer/MainActivity;->resizeMode:I

    .line 1641
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "softDecode"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->softDecode:Z

    .line 1642
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "engine"

    iget v3, p0, Lcom/iptv/tvplayer/MainActivity;->engine:I

    .line 1643
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "decoderMode"

    iget v3, p0, Lcom/iptv/tvplayer/MainActivity;->decoderMode:I

    .line 1644
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "timeoutSec"

    iget v3, p0, Lcom/iptv/tvplayer/MainActivity;->timeoutSec:I

    .line 1645
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "showListOnStartV2"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->showListOnStart:Z

    .line 1646
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "windowMode"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->windowMode:Z

    .line 1647
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "showClock"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->showClock:Z

    .line 1648
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "listEpg"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->listEpg:Z

    .line 1649
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "osdEpg"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->osdEpg:Z

    .line 1650
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "reverseStep"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->reverseStep:Z

    .line 1651
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "crossGroup"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->crossGroup:Z

    .line 1652
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "rememberLine"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->rememberLine:Z

    .line 1653
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "smartPick"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->smartPick:Z

    .line 1654
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "borrowGroup"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->borrowGroup:Z

    .line 1655
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "borrowSrc"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->borrowSrc:Z

    .line 1656
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "timeshift"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->timeshift:Z

    .line 1657
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "showInfoV2"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->showInfo:Z

    .line 1658
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "rememberLast"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->rememberLast:Z

    .line 1659
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "autoMic"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->autoMic:Z

    .line 1660
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "voiceCmd"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->voiceCmd:Z

    .line 1661
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "voiceBySharjeck"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->voiceBySharjeck:Z

    .line 1662
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "voiceBridge"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->voiceBridge:Z

    .line 1663
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "asrHighAcc"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->asrHighAcc:Z

    .line 1664
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "asrKeyword"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->asrKeyword:Z

    .line 1665
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "webOfficial"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->webOfficial:Z

    .line 1666
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "ownSrc"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->ownSrc:Z

    .line 1667
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "preSign"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->preSign:Z

    .line 1668
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "offlineVoice"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->offlineVoice:Z

    .line 1669
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "volume"

    iget v3, p0, Lcom/iptv/tvplayer/MainActivity;->volume:F

    .line 1670
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "hiddenGroups"

    .line 1671
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1672
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private saveVolumeSoon()V
    .locals 4

    .line 5296
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->saveVolumeTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 5297
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->saveVolumeTask:Ljava/lang/Runnable;

    const-wide/16 v2, 0x320

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private scheduleSidebarHide()V
    .locals 4

    .line 5419
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->sidebarHideTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 5420
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->searchBox:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/EditText;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 5423
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->sidebarHideTask:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f40

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private seekBy(J)V
    .locals 8

    .line 4766
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->engine:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 4767
    const-string p1, "\u7cfb\u7edf\u64ad\u653e\u5668\u4e0d\u652f\u6301\u65f6\u79fb\u8df3\u8f6c\uff0c\u8bf7\u7528 ExoPlayer \u89e3\u7801"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    return-void

    .line 4770
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    if-nez v0, :cond_1

    return-void

    .line 4774
    :cond_1
    :try_start_0
    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 4775
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v2}, Landroidx/media3/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_2

    const-wide/16 v6, 0x3e8

    sub-long/2addr v2, v6

    .line 4777
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    .line 4779
    :cond_2
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-interface {v2, v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->seekTo(J)V

    cmp-long v0, p1, v4

    if-gez v0, :cond_3

    .line 4780
    const-string p1, "\u5feb\u9000 30 \u79d2"

    goto :goto_0

    :cond_3
    const-string p1, "\u524d\u8fdb 30 \u79d2"

    :goto_0
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private setAsrState(Ljava/lang/String;)V
    .locals 2

    .line 1767
    const-string v0, "iptv"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "asrState"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private setVolume(F)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 5246
    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->volume:F

    .line 5247
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    if-eqz v0, :cond_0

    .line 5248
    invoke-interface {v0, p1}, Landroidx/media3/exoplayer/ExoPlayer;->setVolume(F)V

    .line 5250
    :cond_0
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->sysMp:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_1

    .line 5252
    :try_start_0
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->volume:F

    invoke-virtual {p1, v0, v0}, Landroid/media/MediaPlayer;->setVolume(FF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    .line 5256
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ijk:Ltv/danmaku/ijk/media/player/IjkMediaPlayer;

    if-eqz p1, :cond_2

    .line 5258
    :try_start_1
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->volume:F

    invoke-virtual {p1, v0, v0}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->setVolume(FF)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 5262
    :catchall_1
    :cond_2
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->showVolumeBar()V

    .line 5263
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->saveVolumeSoon()V

    return-void
.end method

.method private sharjeckHandlesVoice()Z
    .locals 2

    .line 7659
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->asrKeyword:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 7662
    :cond_0
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceCmd:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceBySharjeck:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->sharjeckUsable()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private sharjeckUsable()Z
    .locals 5

    .line 7636
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sharjeckOk:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    .line 7637
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    .line 7641
    :try_start_0
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.peasun.aispeech"

    const-string v4, "com.peasun.aispeech.aiopen.AIOpenService"

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x1

    .line 7647
    :catchall_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->sharjeckOk:Ljava/lang/Boolean;

    .line 7648
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u590f\u6770\u53ef\u7528="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "VOICEHOLD"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private shortAddr(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 5442
    const-string v0, ""

    if-nez p1, :cond_0

    return-object v0

    .line 5445
    :cond_0
    const-string v1, "http://"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "https://"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 5446
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x1a

    if-le v0, v1, :cond_1

    .line 5447
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u2026"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_1
    return-object p1
.end method

.method private showDigitOverlay(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 5121
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->buildDigitOverlay()V

    .line 5122
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 5125
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitNumView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez p2, :cond_1

    .line 5127
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->digitNameView:Landroid/widget/TextView;

    const-string p2, "\u6ca1\u6709\u8fd9\u4e2a\u9891\u9053"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5128
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->digitNameView:Landroid/widget/TextView;

    const p2, -0x655b4e

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 5130
    :cond_1
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->digitNameView:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5131
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->digitNameView:Landroid/widget/TextView;

    const p2, -0x904b01

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_0
    const/16 p1, 0x12c

    .line 5134
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->refreshCardLayout(I)V

    return-void
.end method

.method private showExitMenu()V
    .locals 4

    .line 6617
    new-instance v0, Landroid/app/Dialog;

    const v1, 0x1030011

    invoke-direct {v0, p0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 6619
    sget v1, Lcom/iptv/tvplayer/R$layout;->dialog_exit:I

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    .line 6620
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 6621
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setLayout(II)V

    .line 6625
    :cond_0
    sget v1, Lcom/iptv/tvplayer/R$id;->btnSet:I

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 6626
    sget v2, Lcom/iptv/tvplayer/R$id;->btnExit:I

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 6627
    new-instance v3, Lcom/iptv/tvplayer/MainActivity$76;

    invoke-direct {v3, p0}, Lcom/iptv/tvplayer/MainActivity$76;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    .line 6633
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 6634
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 6635
    new-instance v3, Lcom/iptv/tvplayer/MainActivity$77;

    invoke-direct {v3, p0, v0}, Lcom/iptv/tvplayer/MainActivity$77;-><init>(Lcom/iptv/tvplayer/MainActivity;Landroid/app/Dialog;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6642
    new-instance v3, Lcom/iptv/tvplayer/MainActivity$78;

    invoke-direct {v3, p0, v0}, Lcom/iptv/tvplayer/MainActivity$78;-><init>(Lcom/iptv/tvplayer/MainActivity;Landroid/app/Dialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6649
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 6650
    new-instance v0, Lcom/iptv/tvplayer/MainActivity$79;

    invoke-direct {v0, p0, v1}, Lcom/iptv/tvplayer/MainActivity$79;-><init>(Lcom/iptv/tvplayer/MainActivity;Landroid/widget/TextView;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private showFail(Ljava/lang/String;)V
    .locals 3

    .line 4603
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHint:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u64ad\u653e\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4604
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHint:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 4605
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->hideHintTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 4606
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->hideHintTask:Ljava/lang/Runnable;

    const-wide/16 v1, 0x2328

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private showHint(Ljava/lang/String;)V
    .locals 3

    .line 7083
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->hintSticky:Z

    if-eqz v0, :cond_0

    return-void

    .line 7086
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHint:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7087
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHint:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 7088
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->hideHintTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 7089
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->hideHintTask:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private showHintSticky(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 7107
    iput-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->hintSticky:Z

    .line 7108
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHint:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7109
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHint:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 7110
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->hideHintTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private showManualInput(Ljava/lang/String;)V
    .locals 2

    .line 6974
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 6975
    const-string v1, "\u4f8b\u5982\uff1a\u4e2d\u592e\u4e94\u53f0"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 6976
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 6977
    invoke-virtual {v1, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 6978
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v1, Lcom/iptv/tvplayer/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, v0}, Lcom/iptv/tvplayer/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/iptv/tvplayer/MainActivity;Landroid/widget/EditText;)V

    .line 6979
    const-string v0, "\u786e\u5b9a"

    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    .line 6985
    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 6986
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private showOsd(Lcom/iptv/tvplayer/Channel;)V
    .locals 8

    .line 3387
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->osdBar:Landroid/view/View;

    if-eqz v0, :cond_e

    if-nez p1, :cond_0

    goto/16 :goto_8

    .line 3390
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->osdNumber:Landroid/widget/TextView;

    const-string v1, ""

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_6

    .line 3391
    iget v0, p1, Lcom/iptv/tvplayer/Channel;->no:I

    if-lez v0, :cond_1

    .line 3393
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->osdNumber:Landroid/widget/TextView;

    iget v4, p1, Lcom/iptv/tvplayer/Channel;->no:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 3395
    :cond_1
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    invoke-virtual {v0}, Lcom/iptv/tvplayer/ChannelAdapter;->getData()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 v4, -0x1

    goto :goto_0

    .line 3396
    :cond_2
    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    :goto_0
    if-gez v4, :cond_4

    if-eqz v0, :cond_4

    .line 3397
    iget-object v5, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v5, :cond_4

    const/4 v5, 0x0

    .line 3398
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_4

    .line 3399
    iget-object v6, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/iptv/tvplayer/Channel;

    iget-object v7, v7, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    move v4, v5

    goto :goto_2

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 3405
    :cond_4
    :goto_2
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->osdNumber:Landroid/widget/TextView;

    if-ltz v4, :cond_5

    add-int/2addr v4, v3

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    :cond_5
    move-object v4, v1

    :goto_3
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3408
    :cond_6
    :goto_4
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->osdName:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 3409
    iget-object v4, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3411
    :cond_7
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->osdInfo:Landroid/widget/TextView;

    if-eqz v0, :cond_b

    .line 3412
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->osdEpg:Z

    if-eqz v0, :cond_8

    iget-object v0, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->epgMatch(Ljava/lang/String;)Lcom/iptv/tvplayer/EpgUtil$Now;

    move-result-object v0

    goto :goto_5

    :cond_8
    const/4 v0, 0x0

    :goto_5
    if-eqz v0, :cond_a

    .line 3413
    iget-object v4, v0, Lcom/iptv/tvplayer/EpgUtil$Now;->cur:Ljava/lang/String;

    if-eqz v4, :cond_a

    iget-object v4, v0, Lcom/iptv/tvplayer/EpgUtil$Now;->cur:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a

    .line 3414
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v4, "\u6b63\u5728\u64ad\u653e\uff1a"

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v0, Lcom/iptv/tvplayer/EpgUtil$Now;->cur:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3415
    iget-object v4, v0, Lcom/iptv/tvplayer/EpgUtil$Now;->next:Ljava/lang/String;

    if-eqz v4, :cond_9

    iget-object v4, v0, Lcom/iptv/tvplayer/EpgUtil$Now;->next:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_9

    .line 3416
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "   \u00b7   \u4e0b\u4e00\u6863\uff1a"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v0, Lcom/iptv/tvplayer/EpgUtil$Now;->next:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3418
    :cond_9
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->osdInfo:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6

    .line 3420
    :cond_a
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->osdInfo:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u6b63\u5728\u64ad\u653e \u00b7 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3423
    :cond_b
    :goto_6
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->osdLine:Landroid/widget/TextView;

    if-eqz p1, :cond_d

    .line 3424
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, v3, :cond_c

    .line 3425
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->osdLine:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u7ebf\u8def "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    add-int/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "   \u25c0 \u25b6 \u5207\u6362"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3426
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->osdLine:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    .line 3428
    :cond_c
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->osdLine:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3429
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->osdLine:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3432
    :cond_d
    :goto_7
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->osdBar:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 3433
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->hideOsdTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3434
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->hideOsdTask:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_e
    :goto_8
    return-void
.end method

.method private showSidebar()V
    .locals 2

    .line 5318
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 5319
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->focusCurrentChannel()V

    .line 5320
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->scheduleSidebarHide()V

    return-void
.end method

.method private showSwitchCard(Ljava/lang/String;)V
    .locals 3

    .line 5152
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->buildDigitOverlay()V

    .line 5153
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitOverlay:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 5156
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitNumView:Landroid/widget/TextView;

    const/high16 v1, 0x42280000    # 42.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 5157
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->digitNumView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5158
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->digitNameView:Landroid/widget/TextView;

    const-string v0, "\u6b63\u5728\u5207\u6362"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5159
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->digitNameView:Landroid/widget/TextView;

    const v0, -0x655b4e

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x1f4

    .line 5160
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->refreshCardLayout(I)V

    .line 5161
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->hideSwitchCardTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 5162
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->hideSwitchCardTask:Ljava/lang/Runnable;

    const-wide/16 v1, 0x708

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method

.method private showVoiceHint(Ljava/lang/String;)V
    .locals 3

    .line 7097
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHint:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7098
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHint:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 7099
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->hideHintTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 7100
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->hideHintTask:Ljava/lang/Runnable;

    const-wide/16 v1, 0xfa0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private showVolumeBar()V
    .locals 7

    .line 5268
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->audio()Landroid/media/AudioManager;

    move-result-object v0

    const/16 v1, 0xf

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const/4 v3, 0x3

    .line 5273
    :try_start_0
    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 5274
    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    :goto_0
    int-to-float v3, v0

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float v4, v4, v3

    int-to-float v1, v1

    div-float/2addr v4, v1

    .line 5278
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 5279
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u97f3\u91cf "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 5280
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "%  "

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/high16 v4, 0x41200000    # 10.0f

    mul-float v3, v3, v4

    div-float/2addr v3, v1

    .line 5281
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v3, 0x0

    :goto_1
    const/16 v4, 0xa

    if-ge v3, v4, :cond_2

    if-ge v3, v1, :cond_1

    const/16 v4, 0x2588

    goto :goto_2

    :cond_1
    const/16 v4, 0x2500

    .line 5283
    :goto_2
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    if-gtz v0, :cond_3

    .line 5286
    const-string v0, "  \u9759\u97f3"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5288
    :cond_3
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHint:Landroid/widget/TextView;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5289
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceHint:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 5290
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->hideHintTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 5291
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->hideHintTask:Ljava/lang/Runnable;

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private splitUrls(Ljava/lang/String;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2408
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_9

    .line 2409
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_6

    .line 2412
    :cond_0
    const-string v1, "\\r?\\n"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_9

    aget-object v4, p1, v3

    if-nez v4, :cond_1

    .line 2413
    const-string v4, ""

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 2414
    :goto_1
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_8

    const-string v5, "#"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_5

    .line 2417
    :cond_2
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    .line 2418
    const-string v6, "http://"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x1

    if-nez v6, :cond_4

    const-string v6, "https://"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_2

    :cond_3
    const/4 v6, 0x0

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v6, 0x1

    .line 2419
    :goto_3
    const-string v8, "file://"

    invoke-virtual {v5, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_6

    const-string v8, "/"

    invoke-virtual {v5, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_4

    :cond_5
    const/4 v7, 0x0

    :cond_6
    :goto_4
    if-nez v6, :cond_7

    if-nez v7, :cond_7

    goto :goto_5

    .line 2423
    :cond_7
    invoke-interface {v0, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    .line 2424
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_9
    :goto_6
    return-object v0
.end method

.method private startKeyTrace()V
    .locals 7

    .line 3140
    const-string v0, "/dev/input/event6"

    const-string v1, "/dev/input/event0"

    const-string v2, "/dev/input/event4"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    .line 3141
    aget-object v2, v0, v1

    .line 3142
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/iptv/tvplayer/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v4, v2}, Lcom/iptv/tvplayer/MainActivity$$ExternalSyntheticLambda6;-><init>(Ljava/lang/String;)V

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "keytrace-"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v4, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 3167
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private startKeyWatch()V
    .locals 8

    .line 7883
    const-string v0, "/dev/input/event5"

    const-string v1, "/dev/input/event4"

    const-string v2, "/dev/input/event6"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    .line 7884
    aget-object v2, v0, v1

    .line 7885
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/iptv/tvplayer/MainActivity$90;

    invoke-direct {v4, p0, v2}, Lcom/iptv/tvplayer/MainActivity$90;-><init>(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "watch"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 7890
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v4, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 7891
    invoke-virtual {v3, v7}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 7892
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private startPresign()V
    .locals 6

    .line 3175
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->preSign:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->ownSrc:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->presignRunning:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 3178
    :cond_0
    const-string v0, "iptv"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "presign_at"

    const-wide/16 v3, 0x0

    invoke-interface {v0, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    .line 3179
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    const-wide/32 v2, 0xa4cb80

    cmp-long v0, v4, v2

    if-gez v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 3182
    iput-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->presignRunning:Z

    .line 3183
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->presignIdx:I

    .line 3184
    const-string v0, "PLAY"

    const-string v1, "\u540e\u53f0\u9884\u7b7e\uff1a\u5f00\u59cb"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3185
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->presignNext()V

    :cond_2
    :goto_0
    return-void
.end method

.method private startRemoteVoice()V
    .locals 1

    .line 7531
    const-string v0, "\u8bf7\u8bf4\u9891\u9053\u540d\u2026"

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->showVoiceHint(Ljava/lang/String;)V

    .line 7532
    new-instance v0, Lcom/iptv/tvplayer/MainActivity$86;

    invoke-direct {v0, p0}, Lcom/iptv/tvplayer/MainActivity$86;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-static {p0, v0}, Lcom/iptv/tvplayer/SharjeckAsr;->start(Landroid/content/Context;Lcom/iptv/tvplayer/SharjeckAsr$Callback;)V

    return-void
.end method

.method private startSilentRetry(J)V
    .locals 4

    .line 4508
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-nez v0, :cond_0

    return-void

    .line 4511
    :cond_0
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->silentOn:Z

    if-eqz v1, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x1

    .line 4514
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->silentOn:Z

    const/4 v1, 0x0

    .line 4515
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->silentRound:I

    .line 4516
    iget-object v0, v0, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->silentTarget:Ljava/lang/String;

    .line 4517
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->silentRetryTask:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7d0

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private startVoice()V
    .locals 5

    .line 6842
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->offlineVoice:Z

    if-nez v0, :cond_0

    .line 6844
    const-string v0, "\u79bb\u7ebf\u8bed\u97f3\u5df2\u5173\u95ed\uff0c\u8bbe\u7f6e\u9762\u677f\u91cc\u53ef\u4ee5\u6253\u5f00"

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    return-void

    .line 6849
    :cond_0
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->hasMic()Z

    move-result v0

    const-string v1, "VOICEHOLD"

    if-nez v0, :cond_1

    .line 6850
    const-string v0, "\u8bed\u97f3\u6ca1\u542f\u52a8\uff1a\u6ca1\u6709\u9ea6\u514b\u98ce\u6743\u9650"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6851
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->requestMicIfNeeded()V

    .line 6852
    const-string v0, "\u8bed\u97f3\u6362\u53f0\u9700\u8981\u9ea6\u514b\u98ce\u6743\u9650\uff0c\u8bf7\u5141\u8bb8\u540e\u91cd\u6309\u8bed\u97f3\u952e"

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    return-void

    .line 6855
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u8bed\u97f3\u542f\u52a8\uff1aready="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/iptv/tvplayer/OfflineAsr;->isReady()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " loading="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    if-eqz v2, :cond_3

    .line 6856
    invoke-virtual {v2}, Lcom/iptv/tvplayer/OfflineAsr;->isLoading()Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x1

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " err="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6857
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    if-nez v2, :cond_4

    const-string v2, "null"

    goto :goto_2

    :cond_4
    invoke-virtual {v2}, Lcom/iptv/tvplayer/OfflineAsr;->getLastError()Ljava/lang/String;

    move-result-object v2

    :goto_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6855
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6859
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/iptv/tvplayer/OfflineAsr;->isReady()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 6861
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->voiceDone:Z

    .line 6862
    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->voiceEntryActive:Z

    .line 6863
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceEntryAt:J

    .line 6864
    invoke-direct {p0, v4}, Lcom/iptv/tvplayer/MainActivity;->duckForVoice(Z)V

    .line 6865
    const-string v0, "\u8bf7\u8bf4\u9891\u9053\u540d\u2026"

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->showVoiceHint(Ljava/lang/String;)V

    .line 6866
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    invoke-virtual {v0}, Lcom/iptv/tvplayer/OfflineAsr;->listen()V

    .line 6867
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->unduckTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 6868
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->unduckTask:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3a98

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 6871
    :cond_5
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/iptv/tvplayer/OfflineAsr;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 6872
    const-string v0, "\u8bed\u97f3\u5f15\u64ce\u51c6\u5907\u4e2d\uff0c\u7a0d\u7b49\u51e0\u79d2\u518d\u6309"

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 6875
    :cond_6
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->listening:Z

    if-eqz v0, :cond_7

    return-void

    .line 6879
    :cond_7
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    if-nez v0, :cond_8

    const-string v0, "\u8bed\u97f3\u5f15\u64ce\u672a\u521b\u5efa"

    goto :goto_3

    :cond_8
    invoke-virtual {v0}, Lcom/iptv/tvplayer/OfflineAsr;->getLastError()Ljava/lang/String;

    move-result-object v0

    :goto_3
    if-eqz v0, :cond_9

    .line 6880
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 6881
    :cond_9
    const-string v0, "\u8bed\u97f3\u5f15\u64ce\u672a\u5c31\u7eea"

    .line 6883
    :cond_a
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u8bed\u97f3\u4e0d\u53ef\u7528\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    .line 6884
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff0c\u53ef\u5148\u624b\u52a8\u8f93\u5165\u9891\u9053\u540d"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->showManualInput(Ljava/lang/String;)V

    return-void
.end method

.method private startVoiceEntry()V
    .locals 7

    .line 7457
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceEntryActive:Z

    const-string v1, "VOICEHOLD"

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/iptv/tvplayer/MainActivity;->voiceEntryAt:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x4e20

    cmp-long v0, v3, v5

    if-lez v0, :cond_0

    .line 7458
    const-string v0, "\u4e0a\u4e00\u6b21\u8bed\u97f3\u8d85\u8fc7 20 \u79d2\u6ca1\u7ed3\u679c\uff0c\u5f3a\u5236\u590d\u4f4d"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7459
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->voiceEntryActive:Z

    .line 7460
    invoke-direct {p0, v2}, Lcom/iptv/tvplayer/MainActivity;->duckForVoice(Z)V

    .line 7461
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->hideHint()V

    .line 7463
    :cond_0
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceEntryActive:Z

    if-nez v0, :cond_8

    invoke-static {}, Lcom/iptv/tvplayer/SenseAsr;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_2

    .line 7468
    :cond_1
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->offlineVoice:Z

    if-nez v0, :cond_3

    .line 7469
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->voiceCmd:Z

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->sharjeckUsable()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 7470
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->startRemoteVoice()V

    goto :goto_0

    .line 7472
    :cond_2
    const-string v0, "\u79bb\u7ebf\u8bed\u97f3\u5df2\u5173\u95ed\uff0c\u8bbe\u7f6e\u9762\u677f\u91cc\u53ef\u4ee5\u6253\u5f00"

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    :goto_0
    return-void

    .line 7476
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u5165\u53e3\uff1aoffline="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->offlineVoice:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " keyword="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->asrKeyword:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " asrReady="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    const/4 v4, 0x1

    if-eqz v3, :cond_4

    .line 7477
    invoke-virtual {v3}, Lcom/iptv/tvplayer/OfflineAsr;->isReady()Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x1

    goto :goto_1

    :cond_4
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " sense="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7478
    invoke-static {p0}, Lcom/iptv/tvplayer/SenseAsr;->installed(Landroid/content/Context;)Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " bridge="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->bridgeInstalled()Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " \u590f\u6770\u53ef\u7528="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7479
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->sharjeckUsable()Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 7476
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7482
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->asrKeyword:Z

    const-string v1, "\u8bf7\u8bf4\u9891\u9053\u540d\u2026"

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/iptv/tvplayer/OfflineAsr;->isReady()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 7483
    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->voiceEntryActive:Z

    .line 7484
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/iptv/tvplayer/MainActivity;->voiceEntryAt:J

    .line 7485
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->voiceDone:Z

    .line 7486
    invoke-direct {p0, v4}, Lcom/iptv/tvplayer/MainActivity;->duckForVoice(Z)V

    .line 7489
    invoke-direct {p0, v1}, Lcom/iptv/tvplayer/MainActivity;->showVoiceHint(Ljava/lang/String;)V

    .line 7490
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    invoke-virtual {v0}, Lcom/iptv/tvplayer/OfflineAsr;->listen()V

    .line 7491
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->unduckTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 7492
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->unduckTask:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3a98

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 7495
    :cond_5
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->asrKeyword:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/iptv/tvplayer/OfflineAsr;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 7496
    const-string v0, "\u8bed\u97f3\u5f15\u64ce\u51c6\u5907\u4e2d\uff0c\u518d\u7b49\u51e0\u79d2\u6309\u4e00\u6b21"

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->showVoiceHint(Ljava/lang/String;)V

    return-void

    .line 7499
    :cond_6
    invoke-static {p0}, Lcom/iptv/tvplayer/SenseAsr;->installed(Landroid/content/Context;)Z

    move-result v0

    const-string v2, "SENSE"

    if-eqz v0, :cond_7

    .line 7500
    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->voiceEntryActive:Z

    .line 7501
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/iptv/tvplayer/MainActivity;->voiceEntryAt:J

    .line 7502
    invoke-direct {p0, v1}, Lcom/iptv/tvplayer/MainActivity;->showVoiceHint(Ljava/lang/String;)V

    .line 7503
    const-string v0, "\u8d70\u672c\u5730\u6574\u53e5\u8bc6\u522b"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7504
    new-instance v0, Lcom/iptv/tvplayer/MainActivity$85;

    invoke-direct {v0, p0}, Lcom/iptv/tvplayer/MainActivity$85;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-static {p0, v0}, Lcom/iptv/tvplayer/SenseAsr;->start(Landroid/content/Context;Lcom/iptv/tvplayer/SenseAsr$Callback;)V

    return-void

    .line 7522
    :cond_7
    const-string v0, "\u6ca1\u88c5\u6a21\u578b\uff0c\u9000\u56de\u501f\u590f\u6770\u8f6c\u6587\u5b57"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7523
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->startRemoteVoice()V

    return-void

    .line 7464
    :cond_8
    :goto_2
    const-string v0, "\u8bed\u97f3\u8fd8\u5728\u8fdb\u884c\u4e2d\uff0c\u5ffd\u7565\u8fd9\u6b21\u6309\u952e"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private startVoiceIntent()V
    .locals 3

    .line 6890
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6891
    const-string v1, "android.speech.extra.LANGUAGE_MODEL"

    const-string v2, "free_form"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 6893
    const-string v1, "android.speech.extra.LANGUAGE"

    const-string v2, "zh-CN"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 6894
    const-string v1, "android.speech.extra.PROMPT"

    const-string v2, "\u8bf7\u8bf4\u9891\u9053\u540d\u6216\u6307\u4ee4"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0x3e9

    .line 6895
    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 6897
    :catch_0
    const-string v0, "\u672c\u673a\u6ca1\u6709\u8bed\u97f3\u8bc6\u522b\u670d\u52a1\uff0c\u76f4\u63a5\u8f93\u5165\u9891\u9053\u540d"

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->showManualInput(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private step(I)V
    .locals 4

    .line 4630
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->reverseStep:Z

    if-eqz v0, :cond_0

    neg-int p1, p1

    .line 4633
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    invoke-virtual {v0}, Lcom/iptv/tvplayer/ChannelAdapter;->getData()Ljava/util/List;

    move-result-object v0

    .line 4634
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 4637
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 4638
    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->indexOfCurrent(Ljava/util/List;)I

    move-result v2

    add-int/2addr v2, p1

    if-ltz v2, :cond_2

    if-lt v2, v1, :cond_4

    .line 4642
    :cond_2
    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->crossGroup:Z

    if-eqz v3, :cond_3

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->jumpAdjacentGroup(I)Z

    move-result p1

    if-eqz p1, :cond_3

    return-void

    :cond_3
    add-int/2addr v2, v1

    .line 4645
    rem-int/2addr v2, v1

    .line 4647
    :cond_4
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/iptv/tvplayer/Channel;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    .line 4648
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->listView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v2}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    return-void
.end method

.method private stepStream(I)V
    .locals 6

    const-string v0, "\u97f3\u91cf\u88ab\u7cfb\u7edf\u9501\u4f4f\uff1a"

    .line 5001
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->audio()Landroid/media/AudioManager;

    move-result-object v1

    if-nez v1, :cond_0

    .line 5003
    const-string p1, "\u627e\u4e0d\u5230\u97f3\u9891\u670d\u52a1\uff0c\u8c03\u4e0d\u4e86\u97f3\u91cf"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v2, 0x3

    .line 5007
    :try_start_0
    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v3

    .line 5008
    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v4

    add-int/2addr p1, v4

    .line 5009
    invoke-static {v3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v5, 0x0

    invoke-static {v5, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 5010
    invoke-virtual {v1, v2, p1, v5}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 5011
    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v1

    if-ne v1, v4, :cond_1

    if-eq p1, v4, :cond_1

    .line 5014
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    return-void

    :cond_1
    if-gtz p1, :cond_2

    .line 5018
    const-string p1, "\u97f3\u91cf 0% \u5df2\u9759\u97f3"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    goto :goto_0

    .line 5020
    :cond_2
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->showVolumeBar()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 5023
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u8c03\u97f3\u91cf\u51fa\u9519\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private stopIjk()V
    .locals 1

    .line 4264
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ijk:Ltv/danmaku/ijk/media/player/IjkMediaPlayer;

    if-nez v0, :cond_0

    return-void

    .line 4268
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->stop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4272
    :catchall_0
    :try_start_1
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ijk:Ltv/danmaku/ijk/media/player/IjkMediaPlayer;

    invoke-virtual {v0}, Ltv/danmaku/ijk/media/player/IjkMediaPlayer;->reset()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method

.method private stopNav()V
    .locals 2

    const/4 v0, 0x0

    .line 7834
    iput v0, p0, Lcom/iptv/tvplayer/MainActivity;->navStep:I

    .line 7835
    iput v0, p0, Lcom/iptv/tvplayer/MainActivity;->rawDir:I

    .line 7836
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->navRepeat:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 7837
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->navStop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private stopWeb()V
    .locals 2

    .line 4139
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->webPollTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 4140
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->webProgressTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 4141
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    return-void

    .line 4145
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 4146
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    const-string v1, "about:blank"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 4148
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    .line 4151
    iput-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->webPlaying:Z

    .line 4152
    iput-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->webPageMode:Z

    .line 4153
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->hideHintSticky()V

    return-void
.end method

.method private supplementUrls(Ljava/lang/String;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3444
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_3

    .line 3445
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 3449
    :cond_0
    :try_start_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 3450
    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 3451
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 3454
    :cond_1
    const-string v1, "8082"

    const-string v2, "1905"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x2

    if-ge v2, v3, :cond_3

    aget-object v3, v1, v2

    .line 3455
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "http://"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/txt"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 3456
    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 3457
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    :cond_3
    :goto_1
    return-object v0
.end method

.method private switchByVoiceText(Ljava/lang/String;)V
    .locals 2

    .line 7553
    const-string v0, ""

    if-nez p1, :cond_0

    move-object p1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 7555
    :goto_0
    const-string v1, "[\\s\u3002\uff0c\u3001\uff01\uff1f,.!?\uff1b;\uff1a:]"

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 7556
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7557
    const-string p1, "\u6ca1\u542c\u6e05\uff0c\u518d\u8bf4\u4e00\u6b21"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    return-void

    .line 7560
    :cond_1
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 7564
    :cond_2
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-direct {p0, v0, p1}, Lcom/iptv/tvplayer/MainActivity;->findByName(Ljava/util/List;Ljava/lang/String;)Lcom/iptv/tvplayer/Channel;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 7567
    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->syncSidebarTo(Lcom/iptv/tvplayer/Channel;)V

    const/4 p1, 0x0

    .line 7568
    invoke-direct {p0, v0, p1}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    return-void

    .line 7571
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u6ca1\u627e\u5230\u9891\u9053\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    return-void

    .line 7561
    :cond_4
    :goto_1
    iput-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->pendingName:Ljava/lang/String;

    return-void
.end method

.method private switchSource(I)Z
    .locals 7

    .line 3730
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 3734
    :cond_0
    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->collectSources(Lcom/iptv/tvplayer/Channel;)V

    .line 3735
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v0, v0, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->pageCount(Ljava/lang/String;)I

    move-result v0

    .line 3736
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v2, v0

    const/4 v3, 0x1

    if-gt v2, v3, :cond_1

    return v1

    .line 3742
    :cond_1
    iget-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->useOfficial:Z

    if-eqz v4, :cond_2

    iget v4, p0, Lcom/iptv/tvplayer/MainActivity;->webPageSlot:I

    goto :goto_0

    :cond_2
    iget v4, p0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    add-int/2addr v4, v0

    :goto_0
    add-int/2addr p1, v4

    add-int/2addr p1, v2

    .line 3743
    rem-int/2addr p1, v2

    if-ne p1, v4, :cond_3

    return v1

    .line 3747
    :cond_3
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->timeoutTries:I

    .line 3748
    const-string v4, "/"

    if-ge p1, v0, :cond_6

    .line 3750
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->useOfficial:Z

    .line 3751
    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->webPageSlot:I

    if-lez p1, :cond_4

    const/4 v2, 0x1

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    .line 3752
    :goto_1
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->webAltUsed:Z

    .line 3753
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->webPageFailed:Z

    const/4 v2, 0x0

    .line 3754
    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->webPageFailedFor:Ljava/lang/String;

    .line 3755
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->webToSmart:Z

    .line 3756
    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->autoLevel:I

    .line 3757
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->webManualPick:Z

    .line 3758
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    invoke-direct {p0, v1, v3}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    if-le v0, v3, :cond_5

    .line 3760
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u7ebf\u8def \u5b98\u7f51\u7f51\u9875 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/2addr p1, v3

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 3761
    :cond_5
    const-string p1, "\u7ebf\u8def \u5b98\u7f51\u7f51\u9875"

    .line 3759
    :goto_2
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    return v3

    :cond_6
    sub-int/2addr p1, v0

    .line 3765
    iget-object v5, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/iptv/tvplayer/Channel;

    .line 3766
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->useOfficial:Z

    .line 3767
    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    .line 3768
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->triedIdx:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 3771
    invoke-direct {p0, v5, v3}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    .line 3772
    invoke-direct {p0, v5}, Lcom/iptv/tvplayer/MainActivity;->showOsd(Lcom/iptv/tvplayer/Channel;)V

    .line 3773
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "\u7ebf\u8def "

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/2addr p1, v3

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-int/2addr v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\uff08\u6e90\uff09"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    return v3
.end method

.method private switchToSmartAfterWeb()Z
    .locals 6

    .line 4361
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->engine:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->autoFallback:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->webToSmart:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    .line 4364
    iput-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->webToSmart:Z

    .line 4365
    iput v2, p0, Lcom/iptv/tvplayer/MainActivity;->autoLevel:I

    .line 4366
    const-string v1, "\u7f51\u9875\u64ad\u4e0d\u4e86\uff0c\u6539\u7528\u667a\u80fd\u89e3\u7801\u2026"

    invoke-direct {p0, v1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    .line 4367
    iput v2, p0, Lcom/iptv/tvplayer/MainActivity;->retryCount:I

    .line 4368
    iput-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->webPageFailed:Z

    .line 4369
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    iget-object v1, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    :goto_0
    iput-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->webPageFailedFor:Ljava/lang/String;

    .line 4370
    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->markWebFail(Z)V

    .line 4371
    iget v1, p0, Lcom/iptv/tvplayer/MainActivity;->playSeq:I

    .line 4372
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    new-instance v3, Lcom/iptv/tvplayer/MainActivity$59;

    invoke-direct {v3, p0, v1}, Lcom/iptv/tvplayer/MainActivity$59;-><init>(Lcom/iptv/tvplayer/MainActivity;I)V

    const-wide/16 v4, 0x258

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v0

    :cond_2
    :goto_1
    return v2
.end method

.method private syncSidebarTo(Lcom/iptv/tvplayer/Channel;)V
    .locals 5

    if-eqz p1, :cond_8

    .line 7580
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 7583
    :cond_0
    iget-object v0, p1, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p1, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 7584
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->currentGroup:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 7585
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->currentGroup:Ljava/lang/String;

    .line 7586
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->groupAdapter:Lcom/iptv/tvplayer/GroupAdapter;

    if-eqz v2, :cond_4

    const/4 v2, 0x0

    .line 7587
    :goto_2
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->groupAdapter:Lcom/iptv/tvplayer/GroupAdapter;

    invoke-virtual {v3}, Lcom/iptv/tvplayer/GroupAdapter;->getItemCount()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 7588
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->groupAdapter:Lcom/iptv/tvplayer/GroupAdapter;

    invoke-virtual {v3, v2}, Lcom/iptv/tvplayer/GroupAdapter;->groupAt(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 7589
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->groupAdapter:Lcom/iptv/tvplayer/GroupAdapter;

    invoke-virtual {v3, v2}, Lcom/iptv/tvplayer/GroupAdapter;->select(I)V

    goto :goto_3

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 7594
    :cond_4
    :goto_3
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->filterChannels()V

    .line 7595
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u8bed\u97f3\u6362\u53f0\u540c\u6b65\u5206\u7ec4 \u2192 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff08"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    .line 7596
    invoke-virtual {v0}, Lcom/iptv/tvplayer/ChannelAdapter;->getData()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u53f0\uff09"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 7595
    const-string v2, "PLAY"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7598
    :cond_5
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    invoke-virtual {v0}, Lcom/iptv/tvplayer/ChannelAdapter;->getData()Ljava/util/List;

    move-result-object v0

    .line 7599
    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    if-gez v2, :cond_7

    .line 7600
    iget-object v3, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    if-eqz v3, :cond_7

    .line 7601
    :goto_4
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_7

    .line 7602
    iget-object v3, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/iptv/tvplayer/Channel;

    iget-object v4, v4, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    move v2, v1

    goto :goto_5

    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 7608
    :cond_7
    :goto_5
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    invoke-virtual {v0, p1}, Lcom/iptv/tvplayer/ChannelAdapter;->setPlaying(Lcom/iptv/tvplayer/Channel;)V

    if-ltz v2, :cond_8

    .line 7610
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->listView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v2}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_8
    :goto_6
    return-void
.end method

.method static syncWebMapFromSettings()V
    .locals 2

    .line 1993
    sget-object v0, Lcom/iptv/tvplayer/MainActivity;->INSTANCE:Lcom/iptv/tvplayer/MainActivity;

    if-nez v0, :cond_0

    return-void

    .line 1997
    :cond_0
    new-instance v1, Lcom/iptv/tvplayer/MainActivity$39;

    invoke-direct {v1, v0}, Lcom/iptv/tvplayer/MainActivity$39;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/iptv/tvplayer/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 8320
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private toggleFav(Ljava/lang/String;)V
    .locals 4

    if-eqz p1, :cond_5

    .line 5850
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    .line 5854
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->favs:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 5855
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->favs:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 5860
    :goto_0
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->saveFavs()V

    .line 5861
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_2

    const-string v3, "\u6536\u85cf "

    goto :goto_1

    :cond_2
    const-string v3, "\u53d6\u6d88\u6536\u85cf "

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\uff08\u5171 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->favs:Ljava/util/LinkedHashSet;

    .line 5862
    invoke-virtual {v3}, Ljava/util/LinkedHashSet;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u4e2a\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 5861
    const-string v3, "PLAY"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5863
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    if-eqz v2, :cond_3

    .line 5864
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->favs:Ljava/util/LinkedHashSet;

    invoke-virtual {v2, v3}, Lcom/iptv/tvplayer/ChannelAdapter;->setFavs(Ljava/util/Set;)V

    .line 5866
    :cond_3
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->refreshList()V

    if-eqz v0, :cond_4

    .line 5867
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u5df2\u6536\u85cf\uff1a"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u5df2\u53d6\u6d88\u6536\u85cf\uff1a"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_2
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 5868
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_5
    :goto_3
    return-void
.end method

.method private toggleSidebar()V
    .locals 1

    .line 5309
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 5310
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->hideSidebar()V

    goto :goto_0

    .line 5312
    :cond_0
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->showSidebar()V

    :goto_0
    return-void
.end method

.method private toggleTimeshiftPause()V
    .locals 5

    .line 4736
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->engine:I

    const-string v1, "\u5df2\u6682\u505c\uff08\u65f6\u79fb\uff09"

    const-string v2, "\u7ee7\u7eed\u64ad\u653e"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v0, v4, :cond_2

    .line 4737
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    if-nez v0, :cond_0

    return-void

    .line 4740
    :cond_0
    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4741
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V

    .line 4742
    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->tsPaused:Z

    .line 4743
    invoke-direct {p0, v1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    goto :goto_0

    .line 4745
    :cond_1
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    .line 4746
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->tsPaused:Z

    .line 4747
    invoke-direct {p0, v2}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    :goto_0
    return-void

    .line 4751
    :cond_2
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    if-nez v0, :cond_3

    return-void

    .line 4754
    :cond_3
    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 4755
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->pause()V

    .line 4756
    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->tsPaused:Z

    .line 4757
    invoke-direct {p0, v1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    goto :goto_1

    .line 4759
    :cond_4
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->play()V

    .line 4760
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->tsPaused:Z

    .line 4761
    invoke-direct {p0, v2}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private tryAltOfficialPage(Ljava/lang/String;)Z
    .locals 4

    .line 7146
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->useOfficial:Z

    if-eqz v2, :cond_2

    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->webAltUsed:Z

    if-eqz v2, :cond_0

    goto :goto_0

    .line 7149
    :cond_0
    iget-object v0, v0, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-static {v0}, Lcom/iptv/tvplayer/WebSource;->altPageFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    const/4 v2, 0x1

    .line 7153
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->webAltUsed:Z

    .line 7154
    iput v2, p0, Lcom/iptv/tvplayer/MainActivity;->webPageSlot:I

    .line 7155
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->webPageFailed:Z

    const/4 v3, 0x0

    .line 7156
    iput-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->webPageFailedFor:Ljava/lang/String;

    .line 7157
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->webPlaying:Z

    .line 7158
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->firstFrameShown:Z

    .line 7159
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u5b98\u7f51\u8fd9\u5957\u4e0d\u884c\uff08"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\uff09\uff0c\u6362\u53e6\u4e00\u5957\u5b98\u7f51\u9875\uff1a"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PLAY"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7160
    const-string p1, "\u5b98\u7f51\u9875\u8fd9\u5957\u64ad\u4e0d\u4e86\uff0c\u6362\u5b98\u7f51\u53e6\u4e00\u5957\u2026"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    .line 7161
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    invoke-direct {p0, p1, v2}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    return v2

    :cond_2
    :goto_0
    return v1
.end method

.method private updateSrcTag()V
    .locals 8

    .line 7173
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcTag:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 7176
    :cond_0
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->firstFrameShown:Z

    if-nez v1, :cond_1

    const/16 v1, 0x8

    .line 7177
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 7180
    :cond_1
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 7182
    :goto_0
    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->useOfficial:Z

    const-string v3, "/"

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_5

    .line 7183
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-nez v0, :cond_3

    move-object v0, v4

    goto :goto_1

    :cond_3
    iget-object v0, v0, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    :goto_1
    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->pageCount(Ljava/lang/String;)I

    move-result v0

    if-le v0, v5, :cond_4

    .line 7184
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "\u5f53\u524d\uff1a\u5b98\u7f51\u7f51\u9875 "

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v6, p0, Lcom/iptv/tvplayer/MainActivity;->webPageSlot:I

    add-int/2addr v6, v5

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_4
    const-string v0, "\u5f53\u524d\uff1a\u5b98\u7f51\u7f51\u9875"

    goto :goto_2

    .line 7185
    :cond_5
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz v2, :cond_6

    iget-boolean v2, v2, Lcom/iptv/tvplayer/Channel;->ysp:Z

    if-eqz v2, :cond_6

    .line 7188
    const-string v0, "\u5f53\u524d\uff1a\u81ea\u6709\u6e90\uff08\u672c\u673a\u7b7e\u51fa\uff09"

    goto :goto_2

    :cond_6
    if-le v0, v5, :cond_7

    .line 7190
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "\u5f53\u524d\uff1a\u76f4\u64ad\u6e90 "

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v6, p0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    add-int/2addr v6, v5

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 7192
    :cond_7
    const-string v0, "\u5f53\u524d\uff1a\u76f4\u64ad\u6e90"

    .line 7197
    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\u89e3\u7801\uff1a"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->useOfficial:Z

    if-eqz v0, :cond_8

    const-string v0, "\u7f51\u9875"

    goto :goto_3

    :cond_8
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->engineNowLabel()Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 7198
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcTag:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 7202
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-nez v2, :cond_9

    goto :goto_4

    :cond_9
    iget-object v4, v2, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    .line 7203
    :goto_4
    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->useOfficial:Z

    if-eqz v2, :cond_a

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "web"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/iptv/tvplayer/MainActivity;->webPageSlot:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    .line 7204
    :cond_a
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz v2, :cond_b

    iget-boolean v2, v2, Lcom/iptv/tvplayer/Channel;->ysp:Z

    if-eqz v2, :cond_b

    const-string v2, "ysp"

    goto :goto_5

    :cond_b
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "m3u"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 7205
    :goto_5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "|"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 7206
    const-string v3, "\u6e90\u6807\u8bb0\uff1a"

    const-string v5, "PLAY"

    if-eqz v4, :cond_d

    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->srcTagShownKey:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    goto :goto_6

    .line 7210
    :cond_c
    iput-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcTagShownKey:Ljava/lang/String;

    .line 7212
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcTag:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 7213
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcTag:Landroid/widget/TextView;

    const v4, 0x3f6147ae    # 0.88f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setAlpha(F)V

    .line 7214
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcTag:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 7215
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->hideSrcTagTask:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 7216
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->hideSrcTagTask:Ljava/lang/Runnable;

    const-wide/16 v6, 0x1388

    invoke-virtual {v1, v2, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 7217
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 7207
    :cond_d
    :goto_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff08\u6e90\u6ca1\u53d8\uff0c\u4e0d\u63d0\u793a\uff09"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static voiceKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 11

    .line 2484
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 2487
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2488
    const-string v1, "[\\s\\-_\u00b7\u2014()\uff08\uff09\\[\\]\u3010\u3011]"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 2490
    const-string v1, "\u821e\u53f0"

    const-string v2, "\u4e94\u53f0"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u4e94\u592a"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u65e0\u53f0"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u4f53\u80b2\u53f0"

    const-string v2, "\u4f53\u80b2"

    .line 2491
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u6559\u80b2\u53f0"

    const-string v2, "\u6559\u80b2"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 2492
    const-string v1, "\u4e2d\u592e\u7535\u89c6\u53f0"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u4e2d\u592e"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u592e\u89c6"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 2495
    const-string v9, "\u516b"

    const-string v10, "\u4e5d"

    const-string v1, "\u96f6"

    const-string v2, "\u4e00"

    const-string v3, "\u4e8c"

    const-string v4, "\u4e09"

    const-string v5, "\u56db"

    const-string v6, "\u4e94"

    const-string v7, "\u516d"

    const-string v8, "\u4e03"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x11

    :goto_0
    const/4 v3, 0x1

    .line 2496
    const-string v4, "\u5957"

    const-string v5, "\u53f0"

    if-lt v2, v3, :cond_3

    .line 2497
    const-string v3, "\u5341"

    const/16 v6, 0xa

    if-gt v2, v6, :cond_2

    if-ne v2, v6, :cond_1

    goto :goto_1

    :cond_1
    aget-object v3, v1, v2

    goto :goto_1

    :cond_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v3, v2, -0xa

    aget-object v3, v1, v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2498
    :goto_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 2500
    :cond_3
    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 2501
    :cond_4
    const-string p0, "1"

    .line 2503
    :cond_5
    const-string v1, "^\\d+$"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 2504
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cctv"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2506
    :cond_6
    const-string v1, "\u9ad8\u6e05"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u6807\u6e05"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u8d85\u6e05"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u84dd\u5149"

    .line 2507
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "4k"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "hd"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private voiceTip()Ljava/lang/String;
    .locals 1

    .line 2134
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/iptv/tvplayer/OfflineAsr;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2135
    const-string v0, "\u6309\u4f4f\u8bed\u97f3\u952e\u8bf4\uff1a\u4e2d\u592e\u4e94\u53f0 / \u4e0b\u4e00\u4e2a / \u58f0\u97f3\u5927\u70b9"

    return-object v0

    .line 2137
    :cond_0
    const-string v0, "\u8bed\u97f3\u5f15\u64ce\u51c6\u5907\u4e2d\u2026"

    return-object v0
.end method

.method private watchNode(Ljava/lang/String;)V
    .locals 16

    move-object/from16 v1, p1

    .line 7897
    const-string v2, "RAWKEY"

    .line 0
    const-string v0, "\u5df2\u6253\u5f00 "

    const/4 v3, 0x0

    .line 7899
    :try_start_0
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 7900
    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 7903
    invoke-static {}, Lcom/iptv/tvplayer/BleVoice$$ExternalSyntheticApiModelOutline0;->m()Z

    move-result v0

    const/16 v3, 0x18

    const/16 v5, 0x10

    if-eqz v0, :cond_0

    const/16 v6, 0x18

    goto :goto_0

    :cond_0
    const/16 v6, 0x10

    :goto_0
    const/16 v7, 0x8

    if-eqz v0, :cond_1

    const/16 v8, 0x10

    goto :goto_1

    :cond_1
    const/16 v8, 0x8

    :goto_1
    if-eqz v0, :cond_2

    const/16 v9, 0x12

    goto :goto_2

    :cond_2
    const/16 v9, 0xa

    :goto_2
    if-eqz v0, :cond_3

    const/16 v0, 0x14

    goto :goto_3

    :cond_3
    const/16 v0, 0xc

    .line 7908
    :goto_3
    new-array v10, v6, [B

    .line 7910
    :goto_4
    invoke-virtual {v4, v10}, Ljava/io/FileInputStream;->read([B)I

    move-result v11

    if-gtz v11, :cond_4

    .line 7912
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " read \u8fd4\u56de "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 7940
    :try_start_2
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-object/from16 v11, p0

    goto/16 :goto_9

    :cond_4
    if-ge v11, v6, :cond_5

    goto :goto_4

    .line 7918
    :cond_5
    :try_start_3
    aget-byte v11, v10, v8

    and-int/lit16 v11, v11, 0xff

    add-int/lit8 v12, v8, 0x1

    aget-byte v12, v10, v12

    and-int/lit16 v12, v12, 0xff

    shl-int/2addr v12, v7

    or-int/2addr v11, v12

    const/4 v12, 0x1

    if-eq v11, v12, :cond_6

    goto :goto_4

    .line 7922
    :cond_6
    aget-byte v11, v10, v9

    and-int/lit16 v11, v11, 0xff

    add-int/lit8 v13, v9, 0x1

    aget-byte v13, v10, v13

    and-int/lit16 v13, v13, 0xff

    shl-int/2addr v13, v7

    or-int/2addr v11, v13

    .line 7923
    aget-byte v13, v10, v0

    and-int/lit16 v13, v13, 0xff

    add-int/lit8 v14, v0, 0x1

    aget-byte v14, v10, v14

    and-int/lit16 v14, v14, 0xff

    shl-int/2addr v14, v7

    or-int/2addr v13, v14

    add-int/lit8 v14, v0, 0x2

    aget-byte v14, v10, v14

    and-int/lit16 v14, v14, 0xff

    shl-int/2addr v14, v5

    or-int/2addr v13, v14

    add-int/lit8 v14, v0, 0x3

    aget-byte v14, v10, v14

    and-int/lit16 v14, v14, 0xff

    shl-int/2addr v14, v3

    or-int/2addr v13, v14

    const/16 v14, 0x6c

    if-eq v11, v14, :cond_7

    const/16 v15, 0x67

    if-eq v11, v15, :cond_7

    goto :goto_4

    .line 7928
    :cond_7
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " code="

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " value="

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-ne v13, v12, :cond_9

    if-ne v11, v14, :cond_8

    goto :goto_5

    :cond_8
    const/4 v12, -0x1

    :goto_5
    move-object/from16 v11, p0

    .line 7930
    :try_start_4
    invoke-direct {v11, v12}, Lcom/iptv/tvplayer/MainActivity;->onRawPress(I)V

    goto :goto_6

    :cond_9
    move-object/from16 v11, p0

    if-nez v13, :cond_a

    .line 7932
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->onRawRelease()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v0

    goto :goto_7

    :cond_a
    :goto_6
    const/16 v3, 0x18

    goto/16 :goto_4

    :catchall_2
    move-exception v0

    move-object/from16 v11, p0

    :goto_7
    move-object v3, v4

    goto :goto_8

    :catchall_3
    move-exception v0

    move-object/from16 v11, p0

    .line 7936
    :goto_8
    :try_start_5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8bfb\u4e0d\u4e86 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff1a"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    if-eqz v3, :cond_b

    .line 7940
    :try_start_6
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :catchall_4
    :cond_b
    :goto_9
    return-void

    :catchall_5
    move-exception v0

    if-eqz v3, :cond_c

    :try_start_7
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 7944
    :catchall_6
    :cond_c
    throw v0
.end method

.method private webFailCooling(Ljava/lang/String;)Z
    .locals 6

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 7258
    :cond_0
    const-string v1, "iptv"

    invoke-virtual {p0, v1, v0}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 7259
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "webfail_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x1

    if-ge v2, v3, :cond_1

    return v0

    .line 7262
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "webfailts_"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-wide/16 v4, 0x0

    invoke-interface {v1, p1, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    cmp-long p1, v1, v4

    if-gtz p1, :cond_2

    return v0

    .line 7266
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v1

    const-wide/32 v1, 0x927c0

    cmp-long p1, v4, v1

    if-gez p1, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0
.end method

.method private webFailCount(Ljava/lang/String;)I
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 7244
    :cond_0
    const-string v1, "iptv"

    invoke-virtual {p0, v1, v0}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "webfail_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method private webFailMinutes(Ljava/lang/String;)J
    .locals 7

    .line 7271
    const-string v0, "iptv"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "webfailts_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-wide/16 v1, 0x0

    invoke-interface {v0, p1, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long p1, v3, v1

    if-gtz p1, :cond_0

    return-wide v1

    .line 7275
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v3

    const-wide/32 v3, 0xea60

    div-long/2addr v5, v3

    invoke-static {v1, v2, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method private yspCooling(Ljava/lang/String;)Z
    .locals 6

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 3365
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 3368
    :cond_0
    const-string v1, "iptv"

    invoke-virtual {p0, v1, v0}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "yspfailts_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-wide/16 v2, 0x0

    invoke-interface {v1, p1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long p1, v4, v2

    if-lez p1, :cond_1

    .line 3369
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v4

    const-wide/32 v3, 0x15f90

    cmp-long p1, v1, v3

    if-gez p1, :cond_1

    const/4 v0, 0x1

    :cond_1
    :goto_0
    return v0
.end method


# virtual methods
.method appVersion()Ljava/lang/String;
    .locals 4

    .line 2081
    const-string v0, ""

    :try_start_0
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 2082
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 2083
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-object v0
.end method

.method public chooseDecoder(I)V
    .locals 5

    .line 5628
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->decoderMode:I

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 5631
    iput v0, p0, Lcom/iptv/tvplayer/MainActivity;->autoLevel:I

    .line 5632
    iput-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->webToSmart:Z

    .line 5633
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->engine:I

    .line 5634
    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->decoderMode:I

    .line 5635
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->applyDecoderMode()V

    .line 5636
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->saveSettings()V

    .line 5637
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->decoderLabels()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 5638
    iget v2, p0, Lcom/iptv/tvplayer/MainActivity;->engine:I

    const/4 v3, 0x1

    const-string v4, "\u5df2\u5207\u5230\uff1a"

    if-eq v0, v2, :cond_2

    .line 5641
    :try_start_0
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 5645
    :catch_0
    :try_start_1
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    invoke-virtual {p1}, Landroid/widget/VideoView;->stopPlayback()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    nop

    .line 5648
    :goto_0
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->stopIjk()V

    .line 5649
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz p1, :cond_1

    .line 5650
    invoke-direct {p0, p1, v3}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    .line 5652
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    const/4 v0, 0x2

    if-eq p1, v0, :cond_4

    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    goto :goto_1

    .line 5660
    :cond_3
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->rebuildPlayer()V

    .line 5661
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff0c\u6b63\u5728\u91cd\u8f7d\u2026"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    goto :goto_2

    .line 5655
    :cond_4
    :goto_1
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz p1, :cond_5

    .line 5656
    invoke-direct {p0, p1, v3}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    .line 5658
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method public chooseDisplay(I)V
    .locals 3

    const/4 v0, 0x0

    const/16 v1, 0x8

    const/4 v2, 0x1

    if-eqz p1, :cond_6

    if-eq p1, v2, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    goto :goto_2

    .line 6174
    :cond_0
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->osdEpg:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->osdEpg:Z

    .line 6175
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->osdBar:Landroid/view/View;

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_8

    .line 6176
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showOsd(Lcom/iptv/tvplayer/Channel;)V

    goto :goto_2

    .line 6170
    :cond_1
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->listEpg:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->listEpg:Z

    .line 6171
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->applyListEpg()V

    goto :goto_2

    .line 6166
    :cond_2
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->showClock:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->showClock:Z

    .line 6167
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->applyClock()V

    goto :goto_2

    .line 6162
    :cond_3
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->windowMode:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->windowMode:Z

    .line 6163
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->applyWindowMode()V

    goto :goto_2

    .line 6158
    :cond_4
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->showInfo:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->showInfo:Z

    .line 6159
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->nowPlaying:Landroid/widget/TextView;

    if-eqz p1, :cond_5

    goto :goto_0

    :cond_5
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    .line 6152
    :cond_6
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->showListOnStart:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->showListOnStart:Z

    .line 6153
    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->tvMode:Z

    if-eqz v2, :cond_8

    .line 6154
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    if-eqz p1, :cond_7

    goto :goto_1

    :cond_7
    const/16 v0, 0x8

    :goto_1
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 6182
    :cond_8
    :goto_2
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->saveSettings()V

    return-void
.end method

.method public chooseLine(I)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ltz p1, :cond_0

    .line 5498
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge p1, v2, :cond_0

    .line 5499
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/iptv/tvplayer/Channel;

    .line 5500
    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    .line 5501
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->triedIdx:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v3, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5502
    iput v0, p0, Lcom/iptv/tvplayer/MainActivity;->timeoutTries:I

    .line 5503
    invoke-direct {p0, v2, v1}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->manualPick:Z

    .line 5504
    invoke-direct {p0, v2}, Lcom/iptv/tvplayer/MainActivity;->showOsd(Lcom/iptv/tvplayer/Channel;)V

    return-void

    .line 5508
    :cond_0
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr p1, v2

    if-nez p1, :cond_1

    .line 5509
    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->usingBackup:Z

    if-eqz v2, :cond_1

    .line 5510
    iput-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->usingBackup:Z

    .line 5511
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->srcMain:Ljava/lang/String;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->srcBak:Ljava/lang/String;

    invoke-direct {p0, p1, v1, v0}, Lcom/iptv/tvplayer/MainActivity;->loadPlaylist(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    :cond_1
    if-ne p1, v1, :cond_2

    .line 5512
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->srcBak:Ljava/lang/String;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->usingBackup:Z

    if-nez p1, :cond_2

    .line 5513
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->usingBackup:Z

    .line 5514
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->srcMain:Ljava/lang/String;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcBak:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->loadPlaylist(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method public choosePref(I)V
    .locals 5

    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->prefLabels()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    if-ne p1, v1, :cond_cp

    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->toggleBuiltin()V

    return-void

    :cond_cp
    const-string v0, "package:"

    .line 6335
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->prefLabels()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x3

    if-ne p1, v1, :cond_1

    .line 6336
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz p1, :cond_0

    .line 6337
    iget-object p1, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->toggleFav(Ljava/lang/String;)V

    :cond_0
    return-void

    .line 6341
    :cond_1
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->prefLabels()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ne p1, v1, :cond_2

    .line 6342
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->confirmClearData()V

    return-void

    :cond_2
    const/4 v1, 0x0

    .line 6345
    const-string v3, "iptv"

    const/4 v4, 0x0

    packed-switch p1, :pswitch_data_0

    return-void

    .line 6512
    :pswitch_0
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->preSign:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->preSign:Z

    if-eqz p1, :cond_3

    .line 6513
    const-string p1, "\u540e\u53f0\u9884\u7b7e\u5df2\u5f00\uff1a\u542f\u52a8\u540e\u4f1a\u628a\u5e38\u7528\u53f0\u5148\u7b7e\u597d\u518d\u5207"

    goto :goto_0

    .line 6514
    :cond_3
    const-string p1, "\u540e\u53f0\u9884\u7b7e\u5df2\u5173\uff1a\u6362\u53f0\u65f6\u518d\u73b0\u573a\u7b7e\uff0c\u4fbf\u4e8e\u5bf9\u6bd4"

    .line 6513
    :goto_0
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    .line 6515
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->preSign:Z

    if-eqz p1, :cond_4

    .line 6516
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->startPresign()V

    goto/16 :goto_6

    .line 6518
    :cond_4
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->clearPresignCache()V

    goto/16 :goto_6

    .line 6502
    :pswitch_1
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->ownSrc:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->ownSrc:Z

    if-eqz p1, :cond_5

    .line 6503
    const-string p1, "\u81ea\u6709\u6e90\u5df2\u5f00\uff1a\u592e\u89c6/\u536b\u89c6\u5148\u7531 App \u81ea\u5df1\u7b7e\u540d\u76f4\u8fde"

    goto :goto_1

    .line 6504
    :cond_5
    const-string p1, "\u81ea\u6709\u6e90\u5df2\u5173\uff1a\u6309\u6e05\u5355\u91cc\u7684\u5730\u5740\u64ad"

    .line 6503
    :goto_1
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    .line 6505
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz p1, :cond_13

    .line 6507
    iget-object p1, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->findChannelByName(Ljava/lang/String;)Lcom/iptv/tvplayer/Channel;

    move-result-object p1

    if-eqz p1, :cond_6

    goto :goto_2

    .line 6508
    :cond_6
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    :goto_2
    invoke-direct {p0, p1, v2}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    goto/16 :goto_6

    .line 6495
    :pswitch_2
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->webOfficial:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->webOfficial:Z

    if-eqz p1, :cond_7

    .line 6496
    const-string p1, "\u7f51\u9875\u6863\u5c06\u4f18\u5148\u8d70\u7535\u89c6\u53f0\u5b98\u7f51\u76f4\u64ad\u9875"

    goto :goto_3

    :cond_7
    const-string p1, "\u7f51\u9875\u6863\u6539\u4e3a\u76f4\u63a5\u64ad\u7ebf\u8def\u5730\u5740"

    :goto_3
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    .line 6497
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz p1, :cond_13

    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->engine:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_8

    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->autoLevel:I

    if-lt v0, v1, :cond_13

    .line 6498
    :cond_8
    invoke-direct {p0, p1, v2}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    goto/16 :goto_6

    .line 6447
    :pswitch_3
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceBySharjeck:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceBySharjeck:Z

    if-eqz p1, :cond_a

    .line 6450
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->voiceCmd:Z

    .line 6451
    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->autoMic:Z

    .line 6452
    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->asrKeyword:Z

    .line 6453
    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->asrHighAcc:Z

    .line 6454
    invoke-static {v4}, Lcom/iptv/tvplayer/MicRoute;->setEnabled(Z)V

    .line 6455
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->hideHint()V

    .line 6456
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    if-eqz p1, :cond_9

    .line 6458
    :try_start_0
    invoke-virtual {p1}, Lcom/iptv/tvplayer/OfflineAsr;->shutdown()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 6461
    :catchall_0
    iput-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    .line 6463
    :cond_9
    const-string p1, "\u5df2\u4ea4\u7ed9\u590f\u6770"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->setAsrState(Ljava/lang/String;)V

    .line 6464
    const-string p1, "\u8bed\u97f3\u5df2\u5207\u5230\u590f\u6770\uff08\u4e91\u7aef\u8bc6\u522b\uff09"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    goto/16 :goto_6

    .line 6466
    :cond_a
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->voiceCmd:Z

    .line 6467
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->autoMic:Z

    .line 6468
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->offlineVoice:Z

    if-nez p1, :cond_b

    .line 6469
    const-string p1, "\u5148\u628a\u300c\u79bb\u7ebf\u8bed\u97f3\u300d\u90a3\u6761\u6253\u5f00\uff0c\u672c\u5730\u5f15\u64ce\u624d\u4f1a\u52a0\u8f7d"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    goto :goto_4

    .line 6470
    :cond_b
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->bridgeInstalled()Z

    move-result p1

    if-nez p1, :cond_c

    .line 6471
    const-string p1, "\u672c\u5730\u8bed\u97f3\u9700\u8981\u8bed\u97f3\u9ea6\u6865\uff0c\u672a\u5b89\u88c5\u65f6\u8bed\u97f3\u952e\u4e0d\u751f\u6548"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    goto :goto_4

    .line 6473
    :cond_c
    const-string p1, "\u8bed\u97f3\u5df2\u5207\u5230\u672c\u5730\u8bc6\u522b\uff0c\u6b63\u5728\u52a0\u8f7d\u6a21\u578b"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    .line 6474
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->pushBridgeState()V

    .line 6476
    :goto_4
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/iptv/tvplayer/MainActivity$74;

    invoke-direct {v0, p0}, Lcom/iptv/tvplayer/MainActivity$74;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 6491
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto/16 :goto_6

    .line 6428
    :pswitch_4
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->autoBoot()Z

    move-result p1

    xor-int/2addr p1, v2

    .line 6429
    invoke-virtual {p0, v3, v4}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "autoBoot"

    .line 6430
    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz p1, :cond_13

    .line 6432
    invoke-static {p0}, Lcom/iptv/tvplayer/BleVoice$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_13

    .line 6433
    const-string p1, "\u5f00\u673a\u81ea\u542f\u9700\u8981\u300c\u663e\u793a\u5728\u5176\u4ed6\u5e94\u7528\u4e0a\u5c42\u300d\u6743\u9650\uff0c\u6b63\u5728\u6253\u5f00\u8bbe\u7f6e"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    .line 6435
    :try_start_1
    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6437
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 6438
    invoke-virtual {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto/16 :goto_6

    .line 6440
    :catchall_1
    const-string p1, "\u8bf7\u5728\u7cfb\u7edf\u8bbe\u7f6e\u91cc\u7ed9\u672c\u5e94\u7528\u6253\u5f00\u300c\u663e\u793a\u5728\u5176\u4ed6\u5e94\u7528\u4e0a\u5c42\u300d"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    goto/16 :goto_6

    .line 6422
    :pswitch_5
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->timeshift:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->timeshift:Z

    if-nez p1, :cond_13

    .line 6424
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->resumePlayback()V

    goto/16 :goto_6

    .line 6408
    :pswitch_6
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->rememberLine:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->rememberLine:Z

    if-nez p1, :cond_13

    .line 6411
    invoke-virtual {p0, v3, v4}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 6412
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 6413
    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 6414
    const-string v2, "line_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_e

    const-string v2, "webslot_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 6415
    :cond_e
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_5

    .line 6418
    :cond_f
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_6

    .line 6372
    :pswitch_7
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->offlineVoice:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->offlineVoice:Z

    if-nez p1, :cond_11

    .line 6375
    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->asrKeyword:Z

    .line 6376
    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->asrHighAcc:Z

    .line 6377
    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->autoMic:Z

    .line 6378
    invoke-static {v4}, Lcom/iptv/tvplayer/MicRoute;->setEnabled(Z)V

    .line 6380
    iput-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->voiceEntryActive:Z

    .line 6381
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->voiceDone:Z

    .line 6382
    invoke-direct {p0, v4}, Lcom/iptv/tvplayer/MainActivity;->duckForVoice(Z)V

    .line 6383
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->hideHint()V

    .line 6384
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    if-eqz p1, :cond_10

    .line 6386
    :try_start_2
    invoke-virtual {p1}, Lcom/iptv/tvplayer/OfflineAsr;->shutdown()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 6389
    :catchall_2
    iput-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    .line 6391
    :cond_10
    const-string p1, "\u79bb\u7ebf\u8bed\u97f3\u5df2\u5173\u95ed"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->setAsrState(Ljava/lang/String;)V

    .line 6392
    const-string p1, "\u79bb\u7ebf\u8bed\u97f3\u5df2\u5173\uff0c\u4e0d\u518d\u52a0\u8f7d\u672c\u673a\u6a21\u578b"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    goto :goto_6

    .line 6394
    :cond_11
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->asrKeyword:Z

    .line 6395
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->asrHighAcc:Z

    .line 6396
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->autoMic:Z

    .line 6397
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->bridgeInstalled()Z

    move-result p1

    if-nez p1, :cond_12

    .line 6398
    const-string p1, "\u79bb\u7ebf\u8bed\u97f3\u9700\u8981\u8bed\u97f3\u9ea6\u6865\uff0c\u672a\u5b89\u88c5\u65f6\u8bed\u97f3\u952e\u4e0d\u751f\u6548"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    goto :goto_6

    .line 6400
    :cond_12
    invoke-static {v2}, Lcom/iptv/tvplayer/MicRoute;->setEnabled(Z)V

    .line 6401
    const-string p1, "\u79bb\u7ebf\u8bed\u97f3\u5df2\u5f00\uff0c\u6b63\u5728\u52a0\u8f7d\u5173\u952e\u8bcd\u6a21\u578b"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    .line 6402
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->initOfflineAsr()V

    goto :goto_6

    .line 6368
    :pswitch_8
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->borrowSrc:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->borrowSrc:Z

    goto :goto_6

    .line 6365
    :pswitch_9
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->borrowGroup:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->borrowGroup:Z

    goto :goto_6

    .line 6359
    :pswitch_a
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->smartPick:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->smartPick:Z

    .line 6360
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz p1, :cond_13

    .line 6361
    invoke-direct {p0, p1, v2}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    goto :goto_6

    .line 6356
    :pswitch_b
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->toggleMergeAllLines()V

    goto :goto_6

    .line 6353
    :pswitch_c
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->crossGroup:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->crossGroup:Z

    goto :goto_6

    .line 6350
    :pswitch_d
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->reverseStep:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->reverseStep:Z

    goto :goto_6

    .line 6347
    :pswitch_e
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->rememberLast:Z

    xor-int/2addr p1, v2

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->rememberLast:Z

    .line 6524
    :cond_13
    :goto_6
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->saveSettings()V

    .line 6525
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->refreshList()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public chooseRatio(I)V
    .locals 0

    .line 5535
    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->resizeMode:I

    .line 5536
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->applyResize()V

    .line 5537
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->saveSettings()V

    return-void
.end method

.method public chooseTimeout(I)V
    .locals 5

    .line 5694
    sget-object v0, Lcom/iptv/tvplayer/MainActivity;->TIMEOUT_OPTS:[I

    array-length v1, v0

    if-ne p1, v1, :cond_1

    .line 5695
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->autoBackup:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->autoBackup:Z

    .line 5696
    const-string p1, "iptv"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "autoBackup"

    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->autoBackup:Z

    .line 5697
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5698
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->autoBackup:Z

    if-eqz p1, :cond_0

    const-string p1, "\u4e3b\u6e90\u90fd\u64ad\u4e0d\u4e86\u65f6\u4f1a\u6362\u5230\u5907\u7528\u6e90"

    goto :goto_0

    :cond_0
    const-string p1, "\u5df2\u5173\u95ed\uff1a\u4e3b\u6e90\u64ad\u4e0d\u4e86\u4e0d\u518d\u6362\u5907\u7528\u6e90"

    :goto_0
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    return-void

    :cond_1
    if-ltz p1, :cond_3

    .line 5701
    array-length v1, v0

    if-lt p1, v1, :cond_2

    goto :goto_1

    .line 5704
    :cond_2
    aget p1, v0, p1

    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->timeoutSec:I

    .line 5705
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->saveSettings()V

    .line 5706
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz p1, :cond_3

    .line 5707
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcTimeoutTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 5708
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcTimeoutTask:Ljava/lang/Runnable;

    iget v1, p0, Lcom/iptv/tvplayer/MainActivity;->timeoutSec:I

    int-to-long v1, v1

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    :goto_1
    return-void
.end method

.method public decoderIndex()I
    .locals 1

    .line 5623
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->decoderMode:I

    return v0
.end method

.method public decoderLabels()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 5554
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 5555
    const-string v1, "\u8f6f\u89e3"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5556
    const-string v1, "\u786c\u89e3"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5557
    const-string v1, "\u539f\u751f"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5558
    const-string v1, "\u5185\u7f6e"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5559
    const-string v1, "\u667a\u80fd"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5560
    const-string v1, "\u81ea\u52a8"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5561
    const-string v1, "\u517c\u5bb9"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5562
    const-string v1, "IJK\uff08\u6700\u6297\u65ad\uff09"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5563
    const-string v1, "\u7f51\u9875\uff08\u5b98\u7f51\u76f4\u64ad\u9875\u00b7\u6700\u7a33\uff09"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    const/16 v0, 0x9

    .line 4930
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v2, v0, v1

    if-nez v2, :cond_0

    const/16 v0, 0x1a

    .line 4932
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    .line 4934
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const/16 v3, 0x8

    if-eq v2, v3, :cond_1

    cmpl-float v2, v0, v1

    if-nez v2, :cond_1

    .line 4935
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 4937
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/iptv/tvplayer/MainActivity;->lastScrollAt:J

    .line 4939
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->pointerOverList(Landroid/view/MotionEvent;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 4940
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->scheduleSidebarHide()V

    .line 4941
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 4943
    :cond_2
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/iptv/tvplayer/MenuOverlay;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 4944
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_3
    cmpl-float p1, v0, v1

    if-nez p1, :cond_4

    const/high16 v0, 0x3f800000    # 1.0f

    .line 4950
    :cond_4
    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->doScrollVolume(F)V

    const/4 p1, 0x1

    return p1
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

    .line 7795
    :try_start_0
    const-string v0, "KEYIN"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    invoke-static {v2}, Landroid/view/KeyEvent;->keyCodeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " action="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7796
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " repeat="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " scan="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7797
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getScanCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " src="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getSource()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 7795
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    .line 7800
    :goto_0
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->handleVoiceHoldKey(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 7803
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 11

    .line 4809
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 4810
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_0

    .line 4811
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->pointerOverList(Landroid/view/MotionEvent;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/4 v4, 0x0

    if-nez v0, :cond_6

    .line 4813
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    iput v5, p0, Lcom/iptv/tvplayer/MainActivity;->touchDownY:F

    .line 4814
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/iptv/tvplayer/MainActivity;->touchDownT:J

    .line 4816
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    .line 4817
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    if-nez v1, :cond_2

    cmpl-float v1, v5, v4

    if-lez v1, :cond_2

    .line 4818
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/iptv/tvplayer/MenuOverlay;->isShowing()Z

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    const v7, 0x3f3851ec    # 0.72f

    if-eqz v1, :cond_3

    mul-float v8, v5, v7

    cmpl-float v8, v6, v8

    if-ltz v8, :cond_3

    const/4 v8, 0x1

    goto :goto_2

    :cond_3
    const/4 v8, 0x0

    .line 4819
    :goto_2
    iput-boolean v8, p0, Lcom/iptv/tvplayer/MainActivity;->volDragActive:Z

    if-eqz v1, :cond_4

    const v1, 0x3e8f5c29    # 0.28f

    mul-float v1, v1, v5

    cmpl-float v1, v6, v1

    if-ltz v1, :cond_4

    mul-float v5, v5, v7

    cmpg-float v1, v6, v5

    if-gez v1, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    .line 4820
    :goto_3
    iput-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->chDragActive:Z

    .line 4821
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->volDragLastY:F

    .line 4822
    iput v4, p0, Lcom/iptv/tvplayer/MainActivity;->volDragAccum:F

    .line 4823
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->chDragLastY:F

    .line 4824
    iput v4, p0, Lcom/iptv/tvplayer/MainActivity;->chDragAccum:F

    .line 4825
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->volDragged:Z

    .line 4826
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->chDragged:Z

    .line 4829
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lcom/iptv/tvplayer/MenuOverlay;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    const/4 v3, 0x0

    :goto_4
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->menuDragActive:Z

    .line 4830
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->menuDragLastY:F

    .line 4831
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, p0, Lcom/iptv/tvplayer/MainActivity;->menuDragStartY:F

    .line 4832
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->menuScrolled:Z

    goto/16 :goto_b

    :cond_6
    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x2

    if-ne v0, v6, :cond_8

    .line 4833
    iget-boolean v7, p0, Lcom/iptv/tvplayer/MainActivity;->menuDragActive:Z

    if-eqz v7, :cond_8

    .line 4834
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v1, p0, Lcom/iptv/tvplayer/MainActivity;->menuDragLastY:F

    sub-float/2addr v0, v1

    .line 4835
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->menuDragLastY:F

    .line 4836
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    if-eqz p1, :cond_7

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v5

    if-ltz p1, :cond_7

    .line 4837
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    neg-int v0, v0

    invoke-virtual {p1, v0}, Lcom/iptv/tvplayer/MenuOverlay;->scrollPanel(I)Z

    .line 4838
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->menuScrolled:Z

    :cond_7
    return v3

    :cond_8
    const/4 v7, -0x1

    if-ne v0, v6, :cond_b

    .line 4842
    iget-boolean v8, p0, Lcom/iptv/tvplayer/MainActivity;->volDragActive:Z

    if-eqz v8, :cond_b

    .line 4843
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->volDragAccum:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v2, p0, Lcom/iptv/tvplayer/MainActivity;->volDragLastY:F

    sub-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/iptv/tvplayer/MainActivity;->volDragAccum:F

    .line 4844
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->volDragLastY:F

    .line 4846
    :goto_5
    iget p1, p0, Lcom/iptv/tvplayer/MainActivity;->volDragAccum:F

    const/high16 v0, 0x41c00000    # 24.0f

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_9

    sub-float/2addr p1, v0

    .line 4847
    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->volDragAccum:F

    .line 4848
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->volDragged:Z

    .line 4849
    invoke-direct {p0, v7}, Lcom/iptv/tvplayer/MainActivity;->stepStream(I)V

    goto :goto_5

    .line 4851
    :cond_9
    :goto_6
    iget p1, p0, Lcom/iptv/tvplayer/MainActivity;->volDragAccum:F

    const/high16 v1, -0x3e400000    # -24.0f

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_a

    add-float/2addr p1, v0

    .line 4852
    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->volDragAccum:F

    .line 4853
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->volDragged:Z

    .line 4854
    invoke-direct {p0, v3}, Lcom/iptv/tvplayer/MainActivity;->stepStream(I)V

    goto :goto_6

    :cond_a
    return v3

    :cond_b
    if-ne v0, v6, :cond_d

    .line 4857
    iget-boolean v6, p0, Lcom/iptv/tvplayer/MainActivity;->chDragActive:Z

    if-eqz v6, :cond_d

    .line 4859
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->touchDownY:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/16 v0, 0x10

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result v0

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_c

    .line 4860
    iput-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->chDragged:Z

    :cond_c
    return v3

    :cond_d
    const/4 v6, 0x3

    if-eq v0, v3, :cond_e

    if-ne v0, v6, :cond_10

    .line 4863
    :cond_e
    iget-boolean v8, p0, Lcom/iptv/tvplayer/MainActivity;->menuDragActive:Z

    if-eqz v8, :cond_10

    .line 4866
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v4, p0, Lcom/iptv/tvplayer/MainActivity;->menuDragStartY:F

    sub-float/2addr v1, v4

    .line 4867
    iget-boolean v4, p0, Lcom/iptv/tvplayer/MainActivity;->menuScrolled:Z

    .line 4868
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->menuDragActive:Z

    .line 4869
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->menuScrolled:Z

    if-ne v0, v3, :cond_1a

    if-nez v4, :cond_f

    .line 4871
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/4 v2, 0x6

    invoke-direct {p0, v2}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_1a

    .line 4873
    :cond_f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/iptv/tvplayer/MainActivity;->lastScrollAt:J

    return v3

    :cond_10
    if-eq v0, v3, :cond_11

    if-ne v0, v6, :cond_12

    .line 4876
    :cond_11
    iget-boolean v8, p0, Lcom/iptv/tvplayer/MainActivity;->volDragActive:Z

    if-nez v8, :cond_15

    iget-boolean v8, p0, Lcom/iptv/tvplayer/MainActivity;->chDragActive:Z

    if-eqz v8, :cond_12

    goto :goto_8

    :cond_12
    if-ne v0, v3, :cond_1a

    .line 4901
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v7, p0, Lcom/iptv/tvplayer/MainActivity;->touchDownY:F

    sub-float/2addr v2, v7

    .line 4902
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    iget-wide v9, p0, Lcom/iptv/tvplayer/MainActivity;->touchDownT:J

    sub-long/2addr v7, v9

    if-nez v1, :cond_1a

    .line 4906
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Lcom/iptv/tvplayer/MenuOverlay;->isShowing()Z

    move-result v1

    if-nez v1, :cond_1a

    :cond_13
    const-wide/16 v9, 0x190

    cmp-long v1, v7, v9

    if-gtz v1, :cond_1a

    .line 4907
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v7, 0x41000000    # 8.0f

    cmpl-float v1, v1, v7

    if-ltz v1, :cond_1a

    .line 4908
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/iptv/tvplayer/MainActivity;->lastScrollAt:J

    .line 4910
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v0, 0x41c80000    # 25.0f

    div-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    cmpg-float v0, v2, v4

    if-gez v0, :cond_14

    goto :goto_7

    :cond_14
    const/high16 v5, -0x40800000    # -1.0f

    .line 4911
    :goto_7
    invoke-static {v6, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-direct {p0, v5, p1}, Lcom/iptv/tvplayer/MainActivity;->doScrollVolume(FI)V

    return v3

    .line 4880
    :cond_15
    :goto_8
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->chDragActive:Z

    if-eqz v1, :cond_17

    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->chDragged:Z

    if-eqz v1, :cond_17

    .line 4881
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->touchDownY:F

    sub-float/2addr p1, v0

    cmpg-float p1, p1, v4

    if-gez p1, :cond_16

    const/4 v7, 0x1

    .line 4882
    :cond_16
    invoke-direct {p0, v7}, Lcom/iptv/tvplayer/MainActivity;->step(I)V

    .line 4883
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->volDragActive:Z

    .line 4884
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->chDragActive:Z

    .line 4885
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->volDragged:Z

    .line 4886
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->chDragged:Z

    .line 4887
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/iptv/tvplayer/MainActivity;->lastScrollAt:J

    return v3

    .line 4891
    :cond_17
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->volDragged:Z

    if-nez v1, :cond_19

    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->chDragged:Z

    if-eqz v1, :cond_18

    goto :goto_9

    :cond_18
    const/4 v1, 0x0

    goto :goto_a

    :cond_19
    :goto_9
    const/4 v1, 0x1

    .line 4892
    :goto_a
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->volDragActive:Z

    .line 4893
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->chDragActive:Z

    .line 4894
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->volDragged:Z

    .line 4895
    iput-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->chDragged:Z

    if-eqz v1, :cond_1a

    .line 4897
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/iptv/tvplayer/MainActivity;->lastScrollAt:J

    return v3

    :cond_1a
    :goto_b
    if-nez v0, :cond_1c

    .line 4916
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1b

    .line 4917
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->scheduleSidebarHide()V

    .line 4919
    :cond_1b
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Lcom/iptv/tvplayer/MenuOverlay;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 4920
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    invoke-virtual {v0}, Lcom/iptv/tvplayer/MenuOverlay;->noteActivity()V

    .line 4923
    :cond_1c
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public displayIndex()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public displayLabels()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 6133
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 6134
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->showListOnStart:Z

    if-eqz v1, :cond_0

    const-string v1, "\u2713 \u542f\u52a8\u65f6\u5c55\u5f00\u9891\u9053\u5217\u8868"

    goto :goto_0

    :cond_0
    const-string v1, "\u2715 \u542f\u52a8\u65f6\u5c55\u5f00\u9891\u9053\u5217\u8868"

    :goto_0
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6135
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->showInfo:Z

    if-eqz v1, :cond_1

    const-string v1, "\u2713 \u663e\u793a\u9891\u9053\u540d\u6d6e\u5c42"

    goto :goto_1

    :cond_1
    const-string v1, "\u2715 \u663e\u793a\u9891\u9053\u540d\u6d6e\u5c42"

    :goto_1
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6136
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->windowMode:Z

    if-eqz v1, :cond_2

    const-string v1, "\u2713 \u7a97\u53e3\u64ad\u653e\uff08\u753b\u9762\u7f29\u6210\u4e2d\u95f4\u4e00\u5757\uff09"

    goto :goto_2

    :cond_2
    const-string v1, "\u2715 \u7a97\u53e3\u64ad\u653e\uff08\u753b\u9762\u7f29\u6210\u4e2d\u95f4\u4e00\u5757\uff09"

    :goto_2
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6137
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->showClock:Z

    if-eqz v1, :cond_3

    const-string v1, "\u2713 \u663e\u793a\u65f6\u95f4"

    goto :goto_3

    :cond_3
    const-string v1, "\u2715 \u663e\u793a\u65f6\u95f4"

    :goto_3
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6138
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->listEpg:Z

    if-eqz v1, :cond_4

    const-string v1, "\u2713 \u9891\u9053\u5217\u8868\u663e\u793a EPG"

    goto :goto_4

    :cond_4
    const-string v1, "\u2715 \u9891\u9053\u5217\u8868\u663e\u793a EPG"

    :goto_4
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6139
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->osdEpg:Z

    if-eqz v1, :cond_5

    const-string v1, "\u2713 \u6362\u53f0\u63d0\u793a\u663e\u793a EPG"

    goto :goto_5

    :cond_5
    const-string v1, "\u2715 \u6362\u53f0\u63d0\u793a\u663e\u793a EPG"

    :goto_5
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public engineNowName()Ljava/lang/String;
    .locals 2

    .line 5617
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->useOfficial:Z

    if-eqz v0, :cond_0

    const-string v0, "\u7f51\u9875"

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->engineNowLabel()Ljava/lang/String;

    move-result-object v0

    .line 5618
    :goto_0
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->decoderSetLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, ""

    :cond_1
    return-object v0
.end method

.method public epgLabel()Ljava/lang/String;
    .locals 4

    .line 6285
    const-string v0, "iptv"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "epgUrl"

    const-string v3, "https://epg.pw/xmltv/epg_CN.xml"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 6286
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 6289
    :cond_0
    const-string v2, "http://"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "https://"

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 6290
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x1e

    if-le v2, v3, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u2026"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0

    .line 6287
    :cond_2
    :goto_0
    const-string v0, "\u672a\u8bbe\u7f6e"

    return-object v0
.end method

.method public groupLabels()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 5714
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 5715
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/iptv/tvplayer/Channel;

    .line 5716
    iget-object v3, v2, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    if-eqz v3, :cond_0

    iget-object v3, v2, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 5717
    iget-object v2, v2, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 5720
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v1
.end method

.method public isGroupHidden(I)Z
    .locals 1

    .line 5730
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->groupAt(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 5731
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->hiddenGroups:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public lineIndex()I
    .locals 1

    .line 5493
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    return v0
.end method

.method public lineLabels()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 5454
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 5457
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz v1, :cond_0

    .line 5458
    invoke-direct {p0, v1}, Lcom/iptv/tvplayer/MainActivity;->collectSources(Lcom/iptv/tvplayer/Channel;)V

    .line 5460
    :cond_0
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 5461
    const-string v1, "\uff08\u8fd9\u4e2a\u53f0\u6ca1\u6709\u53ef\u7528\u7ebf\u8def\uff09"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    :cond_1
    const/4 v1, 0x0

    .line 5466
    :goto_0
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_8

    .line 5467
    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/iptv/tvplayer/Channel;

    .line 5468
    iget-object v3, v2, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    if-nez v3, :cond_2

    const-string v3, ""

    goto :goto_1

    :cond_2
    iget-object v3, v2, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    .line 5469
    :goto_1
    const-string v4, "/relay/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v3, "\u4e2d\u7ee7"

    goto :goto_2

    .line 5470
    :cond_3
    const-string v4, "/proxy/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v3, "\u5185\u7f51\u4ee3\u7406"

    goto :goto_2

    .line 5471
    :cond_4
    const-string v4, "http"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v3, "\u76f4\u8fde"

    goto :goto_2

    :cond_5
    const-string v3, "\u5176\u4ed6"

    .line 5472
    :goto_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v5, v1, 0x1

    .line 5473
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v6, 0x2f

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "  "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5474
    iget-object v6, v2, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    if-eqz v6, :cond_6

    iget-object v6, v2, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_6

    .line 5475
    const-string v6, "["

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v2, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5477
    :cond_6
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5478
    iget v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    if-ne v1, v2, :cond_7

    .line 5479
    const-string v1, "  \u25c0 \u6b63\u5728\u7528"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5481
    :cond_7
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v1, v5

    goto/16 :goto_0

    .line 5484
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->usingBackup:Z

    if-eqz v2, :cond_9

    const-string v2, "\u5207\u6362\uff1a\u4e3b\u6e90 "

    goto :goto_3

    :cond_9
    const-string v2, "\u2713 \u4e3b\u6e90 "

    :goto_3
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcMain:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/iptv/tvplayer/MainActivity;->shortAddr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5485
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->srcBak:Ljava/lang/String;

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b

    .line 5486
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v2, p0, Lcom/iptv/tvplayer/MainActivity;->usingBackup:Z

    if-eqz v2, :cond_a

    const-string v2, "\u2713 \u5907\u7528\u6e90 "

    goto :goto_4

    :cond_a
    const-string v2, "\u5207\u6362\uff1a\u5907\u7528\u6e90 "

    :goto_4
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcBak:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/iptv/tvplayer/MainActivity;->shortAddr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_b
    return-object v0
.end method

.method public mergeAllLines()Z
    .locals 1

    .line 5749
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->mergeAllLines:Z

    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 6991
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x3eb

    const/4 v1, -0x1

    if-ne p1, v0, :cond_1

    if-ne p2, v1, :cond_0

    .line 6995
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->loadSettings()V

    .line 6996
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->applyWindowMode()V

    .line 6997
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->reloadFromPref()V

    :cond_0
    return-void

    :cond_1
    const/16 v0, 0x3e9

    if-ne p1, v0, :cond_3

    if-ne p2, v1, :cond_2

    if-eqz p3, :cond_2

    .line 7003
    const-string p1, "android.speech.extra.RESULTS"

    .line 7004
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 7005
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2

    const/4 p2, 0x0

    .line 7006
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iget-object p2, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-static {p1, p2}, Lcom/iptv/tvplayer/VoiceCommand;->parse(Ljava/lang/String;Ljava/util/List;)Lcom/iptv/tvplayer/VoiceCommand;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->applyCommand(Lcom/iptv/tvplayer/VoiceCommand;)V

    return-void

    .line 7010
    :cond_2
    const-string p1, "\u6ca1\u6709\u542c\u5230\uff0c\u76f4\u63a5\u8f93\u5165\u9891\u9053\u540d"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showManualInput(Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public onBackgroundTap()V
    .locals 2

    .line 6605
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 6608
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    .line 6609
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 6610
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->focusCurrentChannel()V

    .line 6612
    :cond_1
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->scheduleSidebarHide()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 20

    move-object/from16 v1, p0

    .line 701
    const-string v2, "switchcard"

    const-string v3, "VOICEHOLD"

    .line 0
    const-string v4, "WebView \u5185\u6838\uff1a"

    .line 701
    invoke-super/range {p0 .. p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 702
    sput-object v1, Lcom/iptv/tvplayer/MainActivity;->INSTANCE:Lcom/iptv/tvplayer/MainActivity;

    .line 703
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v5, 0x80

    invoke-virtual {v0, v5}, Landroid/view/Window;->addFlags(I)V

    .line 704
    sget v0, Lcom/iptv/tvplayer/R$layout;->activity_main:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->setContentView(I)V

    const/4 v5, 0x0

    .line 708
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_0

    move-object v0, v5

    goto :goto_0

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v6, "channel"

    invoke-virtual {v0, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    .line 709
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    .line 710
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->pendingName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 716
    :catchall_0
    :cond_1
    invoke-static/range {p0 .. p0}, Lcom/iptv/tvplayer/LiveVoiceService;->registerToSharjeck(Landroid/content/Context;)V

    .line 718
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->startKeyTrace()V

    const/4 v6, 0x2

    .line 721
    :try_start_1
    new-instance v0, Landroid/content/IntentFilter;

    const-string v7, "com.iptv.tvplayer.action.DUCK"

    invoke-direct {v0, v7}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 724
    :try_start_2
    iget-object v7, v1, Lcom/iptv/tvplayer/MainActivity;->duckRx:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v7}, Lcom/iptv/tvplayer/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 727
    :catchall_1
    :try_start_3
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x21

    if-lt v7, v8, :cond_2

    .line 728
    iget-object v7, v1, Lcom/iptv/tvplayer/MainActivity;->duckRx:Landroid/content/BroadcastReceiver;

    invoke-static {v1, v7, v0, v6}, Lcom/iptv/tvplayer/BleVoice$$ExternalSyntheticApiModelOutline0;->m(Lcom/iptv/tvplayer/MainActivity;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_1

    .line 730
    :cond_2
    iget-object v7, v1, Lcom/iptv/tvplayer/MainActivity;->duckRx:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v7, v0}, Lcom/iptv/tvplayer/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    .line 733
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u6ce8\u518c\u95ea\u907f\u5e7f\u64ad\u5931\u8d25\uff1a"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 738
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v7, Lcom/iptv/tvplayer/MainActivity$10;

    invoke-direct {v7, v1}, Lcom/iptv/tvplayer/MainActivity$10;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v0, v7}, Landroid/view/View;->setOnGenericMotionListener(Landroid/view/View$OnGenericMotionListener;)V

    .line 756
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->hideSystemBars()V

    .line 759
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->startKeyWatch()V

    .line 761
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    const/16 v7, 0x258

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-lt v0, v7, :cond_3

    const/4 v0, 0x1

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    :goto_2
    iput-boolean v0, v1, Lcom/iptv/tvplayer/MainActivity;->tvMode:Z

    .line 763
    sget v0, Lcom/iptv/tvplayer/R$id;->playerView:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/media3/ui/PlayerView;

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->playerView:Landroidx/media3/ui/PlayerView;

    .line 764
    sget v0, Lcom/iptv/tvplayer/R$id;->listView:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->listView:Landroidx/recyclerview/widget/RecyclerView;

    .line 765
    sget v0, Lcom/iptv/tvplayer/R$id;->fastScroll:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/iptv/tvplayer/FastScrollBar;

    if-eqz v0, :cond_4

    .line 767
    iget-object v7, v1, Lcom/iptv/tvplayer/MainActivity;->listView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v7}, Lcom/iptv/tvplayer/FastScrollBar;->attach(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 769
    :cond_4
    sget v0, Lcom/iptv/tvplayer/R$id;->sidebar:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    .line 771
    sget v0, Lcom/iptv/tvplayer/R$id;->appVer:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_5

    .line 773
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->appVersion()Ljava/lang/String;

    move-result-object v7

    .line 774
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "v"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 776
    :cond_5
    sget v0, Lcom/iptv/tvplayer/R$id;->btnMenu:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->btnMenu:Landroid/widget/Button;

    .line 777
    sget v0, Lcom/iptv/tvplayer/R$id;->btnVoice:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->btnVoice:Landroid/widget/Button;

    .line 778
    sget v0, Lcom/iptv/tvplayer/R$id;->searchInput:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->searchBox:Landroid/widget/EditText;

    .line 779
    sget v0, Lcom/iptv/tvplayer/R$id;->status:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->status:Landroid/widget/TextView;

    .line 780
    sget v0, Lcom/iptv/tvplayer/R$id;->nowPlaying:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->nowPlaying:Landroid/widget/TextView;

    .line 781
    sget v0, Lcom/iptv/tvplayer/R$id;->voiceHint:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->voiceHint:Landroid/widget/TextView;

    .line 782
    sget v0, Lcom/iptv/tvplayer/R$id;->srcTag:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->srcTag:Landroid/widget/TextView;

    .line 783
    sget v0, Lcom/iptv/tvplayer/R$id;->btnSettings:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->btnSettings:Landroid/widget/Button;

    .line 784
    sget v0, Lcom/iptv/tvplayer/R$id;->osdBar:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->osdBar:Landroid/view/View;

    .line 785
    sget v0, Lcom/iptv/tvplayer/R$id;->osdNumber:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->osdNumber:Landroid/widget/TextView;

    .line 786
    sget v0, Lcom/iptv/tvplayer/R$id;->osdName:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->osdName:Landroid/widget/TextView;

    .line 787
    sget v0, Lcom/iptv/tvplayer/R$id;->osdLine:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->osdLine:Landroid/widget/TextView;

    .line 788
    sget v0, Lcom/iptv/tvplayer/R$id;->osdInfo:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->osdInfo:Landroid/widget/TextView;

    .line 790
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->buildPlayer()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 791
    iget-object v7, v1, Lcom/iptv/tvplayer/MainActivity;->playerView:Landroidx/media3/ui/PlayerView;

    invoke-virtual {v7, v0}, Landroidx/media3/ui/PlayerView;->setPlayer(Landroidx/media3/common/Player;)V

    .line 792
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    iget v7, v1, Lcom/iptv/tvplayer/MainActivity;->volume:F

    invoke-interface {v0, v7}, Landroidx/media3/exoplayer/ExoPlayer;->setVolume(F)V

    .line 793
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->applyResize()V

    .line 796
    new-instance v0, Landroid/widget/VideoView;

    invoke-direct {v0, v1}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    .line 797
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->playerView:Landroidx/media3/ui/PlayerView;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/view/ViewGroup;

    .line 798
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v0, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 801
    iget-object v11, v1, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    iget-object v12, v1, Lcom/iptv/tvplayer/MainActivity;->playerView:Landroidx/media3/ui/PlayerView;

    invoke-virtual {v7, v12}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v12

    add-int/2addr v12, v8

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v13

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    invoke-virtual {v7, v11, v12, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 802
    iget-object v11, v1, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    const/16 v12, 0x8

    invoke-virtual {v11, v12}, Landroid/widget/VideoView;->setVisibility(I)V

    .line 805
    new-instance v11, Landroid/view/SurfaceView;

    invoke-direct {v11, v1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    iput-object v11, v1, Lcom/iptv/tvplayer/MainActivity;->ijkView:Landroid/view/SurfaceView;

    .line 806
    invoke-virtual {v11, v12}, Landroid/view/SurfaceView;->setVisibility(I)V

    .line 807
    iget-object v11, v1, Lcom/iptv/tvplayer/MainActivity;->ijkView:Landroid/view/SurfaceView;

    iget-object v13, v1, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    invoke-virtual {v7, v13}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v13

    add-int/2addr v13, v8

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v14

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    invoke-virtual {v7, v11, v13, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 813
    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v13, 0x1a

    const-string v14, "PLAY"

    if-ge v11, v13, :cond_6

    .line 817
    iput-object v5, v1, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    .line 818
    iput-boolean v9, v1, Lcom/iptv/tvplayer/MainActivity;->webViewUsable:Z

    .line 819
    const-string v0, "Android 7 \u53ca\u4ee5\u4e0b\u4e0d\u542f\u7528 WebView \u7f51\u9875\u6863"

    invoke-static {v14, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    .line 822
    :cond_6
    :try_start_4
    new-instance v11, Landroid/webkit/WebView;

    invoke-direct {v11, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v11, v1, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    .line 825
    :try_start_5
    invoke-static {v8}, Landroid/webkit/WebView;->setWebContentsDebuggingEnabled(Z)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 828
    :catchall_3
    :try_start_6
    iget-object v11, v1, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    const/high16 v15, -0x1000000

    invoke-virtual {v11, v15}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 829
    iget-object v11, v1, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v11, v12}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 830
    iget-object v11, v1, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v11}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v11

    .line 831
    invoke-virtual {v11, v8}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 833
    invoke-virtual {v11, v9}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 834
    invoke-virtual {v11, v8}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    .line 838
    :try_start_7
    invoke-virtual {v11, v8}, Landroid/webkit/WebSettings;->setCacheMode(I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 846
    :catchall_4
    :try_start_8
    const-string v15, "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Safari/537.36"

    invoke-virtual {v11, v15}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 851
    :catchall_5
    :try_start_9
    invoke-virtual {v11, v9}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    .line 855
    :try_start_a
    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v11, v13, :cond_8

    .line 856
    invoke-static {}, Lcom/iptv/tvplayer/BleVoice$$ExternalSyntheticApiModelOutline0;->m()Landroid/content/pm/PackageInfo;

    move-result-object v11

    if-eqz v11, :cond_7

    const/4 v11, 0x1

    goto :goto_3

    :cond_7
    const/4 v11, 0x0

    :goto_3
    iput-boolean v11, v1, Lcom/iptv/tvplayer/MainActivity;->webViewUsable:Z

    .line 858
    :cond_8
    iget-boolean v11, v1, Lcom/iptv/tvplayer/MainActivity;->webViewUsable:Z

    if-nez v11, :cond_9

    .line 859
    const-string v4, "\u7cfb\u7edf\u6ca1\u6709\u53ef\u7528 WebView\uff0c\u7f51\u9875\u6863\u8fd9\u6b21\u4e0d\u7528"

    invoke-static {v14, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 861
    :cond_9
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v4}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v4

    invoke-virtual {v4}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v14, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    goto :goto_4

    .line 864
    :catchall_6
    :try_start_b
    iput-boolean v9, v1, Lcom/iptv/tvplayer/MainActivity;->webViewUsable:Z

    .line 866
    :goto_4
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    new-instance v11, Lcom/iptv/tvplayer/MainActivity$WebBridge;

    invoke-direct {v11, v1}, Lcom/iptv/tvplayer/MainActivity$WebBridge;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    iput-object v11, v1, Lcom/iptv/tvplayer/MainActivity;->webBridge:Lcom/iptv/tvplayer/MainActivity$WebBridge;

    const-string v13, "ANDROID"

    invoke-virtual {v4, v11, v13}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 868
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    new-instance v11, Lcom/iptv/tvplayer/MainActivity$11;

    invoke-direct {v11, v1}, Lcom/iptv/tvplayer/MainActivity$11;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v4, v11}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 876
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    new-instance v11, Lcom/iptv/tvplayer/MainActivity$12;

    invoke-direct {v11, v1}, Lcom/iptv/tvplayer/MainActivity$12;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v4, v11}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 899
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    iget-object v11, v1, Lcom/iptv/tvplayer/MainActivity;->ijkView:Landroid/view/SurfaceView;

    invoke-virtual {v7, v11}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v11

    add-int/2addr v11, v8

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v13

    invoke-static {v11, v13}, Ljava/lang/Math;->min(II)I

    move-result v11

    invoke-virtual {v7, v4, v11, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    goto :goto_5

    :catchall_7
    move-exception v0

    .line 901
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v11, "WebView \u521d\u59cb\u5316\u5931\u8d25\uff0c\u7f51\u9875\u6863\u505c\u7528\uff1a"

    invoke-direct {v4, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 902
    iput-boolean v9, v1, Lcom/iptv/tvplayer/MainActivity;->webViewUsable:Z

    .line 903
    iput-object v5, v1, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    .line 909
    :goto_5
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->playerView:Landroidx/media3/ui/PlayerView;

    invoke-direct {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->bindScrollVolume(Landroid/view/View;)V

    .line 910
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    invoke-direct {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->bindScrollVolume(Landroid/view/View;)V

    .line 911
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->ijkView:Landroid/view/SurfaceView;

    invoke-direct {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->bindScrollVolume(Landroid/view/View;)V

    .line 912
    invoke-direct {v1, v7}, Lcom/iptv/tvplayer/MainActivity;->bindScrollVolume(Landroid/view/View;)V

    .line 917
    new-instance v0, Lcom/iptv/tvplayer/MainActivity$13;

    invoke-direct {v0, v1}, Lcom/iptv/tvplayer/MainActivity$13;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    .line 957
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->playerView:Landroidx/media3/ui/PlayerView;

    invoke-virtual {v4, v0}, Landroidx/media3/ui/PlayerView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 958
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->sysView:Landroid/widget/VideoView;

    invoke-virtual {v4, v0}, Landroid/widget/VideoView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 959
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->ijkView:Landroid/view/SurfaceView;

    invoke-virtual {v4, v0}, Landroid/view/SurfaceView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 963
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v4, :cond_a

    .line 964
    invoke-virtual {v4, v0}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 965
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v9}, Landroid/webkit/WebView;->setFocusable(Z)V

    .line 966
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v9}, Landroid/webkit/WebView;->setFocusableInTouchMode(Z)V

    .line 967
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v9}, Landroid/webkit/WebView;->setClickable(Z)V

    .line 971
    :cond_a
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->clockView:Landroid/widget/TextView;

    .line 972
    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 973
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->clockView:Landroid/widget/TextView;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 974
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->clockView:Landroid/widget/TextView;

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v11, -0x34000000    # -3.3554432E7f

    const/high16 v13, 0x40800000    # 4.0f

    const/4 v15, 0x0

    invoke-virtual {v0, v13, v15, v4, v11}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 975
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->clockView:Landroid/widget/TextView;

    invoke-direct {v1, v12}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v1, v6}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v1, v12}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result v13

    invoke-direct {v1, v6}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result v15

    invoke-virtual {v0, v4, v11, v13, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 976
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v0, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const v4, 0x800035

    .line 979
    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v4, 0xe

    .line 980
    invoke-direct {v1, v4}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result v4

    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/16 v4, 0x12

    .line 981
    invoke-direct {v1, v4}, Lcom/iptv/tvplayer/MainActivity;->dp(I)I

    move-result v4

    iput v4, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 982
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->clockView:Landroid/widget/TextView;

    invoke-virtual {v7, v4, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 983
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->clockView:Landroid/widget/TextView;

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setVisibility(I)V

    .line 985
    new-instance v0, Lcom/iptv/tvplayer/ChannelAdapter;

    new-instance v4, Lcom/iptv/tvplayer/MainActivity$14;

    invoke-direct {v4, v1}, Lcom/iptv/tvplayer/MainActivity$14;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-direct {v0, v4}, Lcom/iptv/tvplayer/ChannelAdapter;-><init>(Lcom/iptv/tvplayer/ChannelAdapter$OnPick;)V

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    .line 998
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->favs:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, v4}, Lcom/iptv/tvplayer/ChannelAdapter;->setFavs(Ljava/util/Set;)V

    .line 1001
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    new-instance v4, Lcom/iptv/tvplayer/MainActivity$15;

    invoke-direct {v4, v1}, Lcom/iptv/tvplayer/MainActivity$15;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v0, v4}, Lcom/iptv/tvplayer/ChannelAdapter;->setOnTopEdge(Ljava/lang/Runnable;)V

    .line 1011
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->loadFavs()V

    .line 1013
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 1014
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "fav"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 1015
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_d

    .line 1016
    const-string v4, "\\|"

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v4, v0

    const/4 v7, 0x0

    :goto_6
    if-ge v7, v4, :cond_c

    aget-object v11, v0, v7

    .line 1017
    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_b

    .line 1018
    iget-object v13, v1, Lcom/iptv/tvplayer/MainActivity;->favs:Ljava/util/LinkedHashSet;

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v13, v11}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_b
    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    .line 1021
    :cond_c
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->saveFavs()V

    .line 1022
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->favs:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, v4}, Lcom/iptv/tvplayer/ChannelAdapter;->setFavs(Ljava/util/Set;)V

    .line 1025
    :cond_d
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->listView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v4, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v4, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 1026
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->listView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 1027
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->adapterSetEpg()V

    .line 1029
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->listView:Landroidx/recyclerview/widget/RecyclerView;

    const/high16 v4, 0x40000

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->setDescendantFocusability(I)V

    .line 1031
    sget v0, Lcom/iptv/tvplayer/R$id;->groupView:I

    invoke-virtual {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->groupView:Landroidx/recyclerview/widget/RecyclerView;

    .line 1032
    new-instance v0, Lcom/iptv/tvplayer/GroupAdapter;

    new-instance v7, Lcom/iptv/tvplayer/MainActivity$16;

    invoke-direct {v7, v1}, Lcom/iptv/tvplayer/MainActivity$16;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-direct {v0, v7}, Lcom/iptv/tvplayer/GroupAdapter;-><init>(Lcom/iptv/tvplayer/GroupAdapter$OnPick;)V

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->groupAdapter:Lcom/iptv/tvplayer/GroupAdapter;

    .line 1046
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->groupView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v7, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v7, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v7}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 1047
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->groupView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v7, v1, Lcom/iptv/tvplayer/MainActivity;->groupAdapter:Lcom/iptv/tvplayer/GroupAdapter;

    invoke-virtual {v0, v7}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 1049
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->groupAdapter:Lcom/iptv/tvplayer/GroupAdapter;

    new-instance v7, Lcom/iptv/tvplayer/MainActivity$17;

    invoke-direct {v7, v1}, Lcom/iptv/tvplayer/MainActivity$17;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v0, v7}, Lcom/iptv/tvplayer/GroupAdapter;->setOnTopEdge(Ljava/lang/Runnable;)V

    .line 1057
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->groupView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->setDescendantFocusability(I)V

    .line 1059
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->groupView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v4, Lcom/iptv/tvplayer/MainActivity$18;

    invoke-direct {v4, v1}, Lcom/iptv/tvplayer/MainActivity$18;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->addOnItemTouchListener(Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;)V

    .line 1094
    new-instance v0, Lcom/iptv/tvplayer/MainActivity$19;

    invoke-direct {v0, v1}, Lcom/iptv/tvplayer/MainActivity$19;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    .line 1102
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->listView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v4, v0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    .line 1103
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->groupView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v4, v0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    .line 1105
    iget-boolean v0, v1, Lcom/iptv/tvplayer/MainActivity;->tvMode:Z

    if-nez v0, :cond_e

    .line 1106
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    invoke-virtual {v0, v12}, Landroid/view/View;->setVisibility(I)V

    .line 1108
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->btnMenu:Landroid/widget/Button;

    invoke-virtual {v0, v12}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_7

    .line 1110
    :cond_e
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->btnMenu:Landroid/widget/Button;

    invoke-virtual {v0, v12}, Landroid/widget/Button;->setVisibility(I)V

    .line 1113
    :goto_7
    invoke-static/range {p0 .. p0}, Lcom/iptv/tvplayer/BuiltinSource;->init(Landroid/content/Context;)V

    const-string v0, "iptv"

    invoke-virtual {v1, v0, v9}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 1114
    const-string v7, "src"

    const-string v11, ""

    invoke-interface {v4, v7, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/iptv/tvplayer/BuiltinSource;->chooseMain(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v1, Lcom/iptv/tvplayer/MainActivity;->srcMain:Ljava/lang/String;

    .line 1115
    const-string v12, "srcBak"

    invoke-interface {v4, v12, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v1, Lcom/iptv/tvplayer/MainActivity;->srcBak:Ljava/lang/String;

    .line 1116
    const-string v13, "srcBak2"

    invoke-interface {v4, v13, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iput-object v13, v1, Lcom/iptv/tvplayer/MainActivity;->srcBak2:Ljava/lang/String;

    .line 1119
    const-string v13, "sources"

    invoke-interface {v4, v13, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v1, v13}, Lcom/iptv/tvplayer/MainActivity;->splitUrls(Ljava/lang/String;)Ljava/util/List;

    move-result-object v13

    .line 1120
    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_f

    .line 1121
    invoke-interface {v13, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    iput-object v13, v1, Lcom/iptv/tvplayer/MainActivity;->srcMain:Ljava/lang/String;

    .line 1124
    :cond_f
    const-string v13, "cfgVer"

    invoke-interface {v4, v13, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    if-ge v8, v6, :cond_10

    .line 1126
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8, v13, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1130
    :cond_10
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v8

    if-nez v8, :cond_11

    move-object v8, v5

    goto :goto_8

    :cond_11
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v8

    const-string v15, "webmapurl"

    invoke-virtual {v8, v15}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1131
    :goto_8
    const-string v15, "webmap"

    if-eqz v8, :cond_13

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_13

    .line 1133
    const-string v5, "-"

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "webmapUrl"

    if-eqz v5, :cond_12

    .line 1134
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v6}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v15}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_9

    .line 1136
    :cond_12
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5, v6, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1139
    :cond_13
    :goto_9
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    if-nez v5, :cond_14

    const/4 v5, 0x0

    goto :goto_a

    :cond_14
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5, v15}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_a
    if-eqz v5, :cond_15

    .line 1140
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_15

    .line 1141
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6, v15, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1143
    :cond_15
    invoke-interface {v4, v15, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/iptv/tvplayer/WebSource;->loadMap(Ljava/lang/String;)V

    .line 1144
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->refreshWebMap()V

    .line 1146
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->requestMicIfNeeded()V

    .line 1147
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->registerAssistReceiver()V

    .line 1149
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->btnMenu:Landroid/widget/Button;

    new-instance v5, Lcom/iptv/tvplayer/MainActivity$20;

    invoke-direct {v5, v1}, Lcom/iptv/tvplayer/MainActivity$20;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1155
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->btnVoice:Landroid/widget/Button;

    new-instance v5, Lcom/iptv/tvplayer/MainActivity$21;

    invoke-direct {v5, v1}, Lcom/iptv/tvplayer/MainActivity$21;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1161
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->btnSettings:Landroid/widget/Button;

    if-eqz v4, :cond_16

    .line 1162
    new-instance v5, Lcom/iptv/tvplayer/MainActivity$22;

    invoke-direct {v5, v1}, Lcom/iptv/tvplayer/MainActivity$22;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1170
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->btnSettings:Landroid/widget/Button;

    new-instance v5, Lcom/iptv/tvplayer/MainActivity$23;

    invoke-direct {v5, v1}, Lcom/iptv/tvplayer/MainActivity$23;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 1193
    :cond_16
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->btnVoice:Landroid/widget/Button;

    if-eqz v4, :cond_17

    .line 1194
    new-instance v5, Lcom/iptv/tvplayer/MainActivity$24;

    invoke-direct {v5, v1}, Lcom/iptv/tvplayer/MainActivity$24;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 1236
    :cond_17
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->searchBox:Landroid/widget/EditText;

    new-instance v5, Lcom/iptv/tvplayer/MainActivity$25;

    invoke-direct {v5, v1}, Lcom/iptv/tvplayer/MainActivity$25;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    invoke-static/range {p0 .. p0}, Lcom/iptv/tvplayer/BuiltinSource;->init(Landroid/content/Context;)V

    .line 1251
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->loadSettings()V

    .line 1254
    :try_start_c
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    if-nez v4, :cond_18

    const/4 v4, -0x1

    goto :goto_b

    :cond_18
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "decoder"

    invoke-virtual {v4, v5, v10}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    :goto_b
    if-ltz v4, :cond_19

    .line 1255
    :try_start_d
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->decoderLabels()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_19

    .line 1256
    iput v4, v1, Lcom/iptv/tvplayer/MainActivity;->decoderMode:I

    .line 1257
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->applyDecoderMode()V

    .line 1258
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->saveSettings()V

    .line 1259
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8c03\u8bd5\u6307\u5b9a\u89e3\u7801\u6863\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v1, Lcom/iptv/tvplayer/MainActivity;->decoderMode:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u2192 engine="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v1, Lcom/iptv/tvplayer/MainActivity;->engine:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v14, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    goto :goto_c

    :catchall_8
    nop

    move-object v15, v2

    move-object/from16 v19, v3

    goto/16 :goto_14

    .line 1261
    :cond_19
    :goto_c
    :try_start_e
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    if-nez v4, :cond_1a

    const/4 v4, 0x0

    goto :goto_d

    :cond_1a
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "chname"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    :goto_d
    if-eqz v4, :cond_1b

    .line 1262
    :try_start_f
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1b

    .line 1263
    iput-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->pendingName:Ljava/lang/String;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    .line 1265
    :cond_1b
    :try_start_10
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    if-nez v5, :cond_1c

    const/4 v5, 0x0

    goto :goto_e

    :cond_1c
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    const-string v6, "group"

    invoke-virtual {v5, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_e
    iput-object v5, v1, Lcom/iptv/tvplayer/MainActivity;->debugGroup:Ljava/lang/String;

    .line 1269
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    if-nez v5, :cond_1d

    goto :goto_f

    :cond_1d
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    const-string v6, "webfail"

    invoke-virtual {v5, v6, v10}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v10

    .line 1270
    :goto_f
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    move v8, v10

    const-wide/16 v9, -0x1

    if-nez v5, :cond_1e

    goto :goto_10

    :cond_1e
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    const-string v15, "webfailage"

    invoke-virtual {v5, v15, v9, v10}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v9

    :goto_10
    const-wide/16 v17, 0x0

    if-gez v8, :cond_1f

    cmp-long v5, v9, v17

    if-ltz v5, :cond_23

    :cond_1f
    if-eqz v4, :cond_23

    .line 1271
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_23

    const/4 v5, 0x0

    .line 1273
    invoke-virtual {v1, v0, v5}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v15

    invoke-interface {v15}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    if-ltz v8, :cond_20

    .line 1275
    :try_start_11
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "webfail_"

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    :cond_20
    cmp-long v6, v9, v17

    if-ltz v6, :cond_21

    .line 1278
    :try_start_12
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "webfailts_"

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    move-object v15, v2

    move-object/from16 v19, v3

    sub-long v2, v17, v9

    :try_start_13
    invoke-interface {v5, v6, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    goto :goto_11

    :cond_21
    move-object v15, v2

    move-object/from16 v19, v3

    if-nez v8, :cond_22

    .line 1280
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "webfailts_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v5, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1282
    :cond_22
    :goto_11
    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1283
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8c03\u8bd5\u5199\u5b98\u7f51\u9875\u5931\u8d25\u8ba1\u6570 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "\uff0c\u65f6\u95f4\u8ddd\u4eca "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/32 v3, 0xea60

    div-long/2addr v9, v3

    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " \u5206\u949f"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_12

    :cond_23
    move-object v15, v2

    move-object/from16 v19, v3

    .line 1287
    :goto_12
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    if-nez v2, :cond_24

    const/4 v5, 0x0

    goto :goto_13

    :cond_24
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_13
    if-eqz v5, :cond_25

    .line 1288
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_25

    const/4 v2, 0x0

    .line 1289
    invoke-virtual {v1, v0, v2}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1290
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v7, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v12, v11}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v2, 0x2

    .line 1291
    invoke-interface {v0, v13, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1292
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8c03\u8bd5\u6539\u4e3b\u6e90 \u2192 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_a

    goto :goto_14

    :catchall_9
    move-object v15, v2

    move-object/from16 v19, v3

    :catchall_a
    nop

    .line 1297
    :cond_25
    :goto_14
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->pushBridgeState()V

    .line 1298
    new-instance v0, Lcom/iptv/tvplayer/MenuOverlay;

    invoke-direct {v0, v1, v1}, Lcom/iptv/tvplayer/MenuOverlay;-><init>(Landroid/app/Activity;Lcom/iptv/tvplayer/MenuOverlay$Host;)V

    iput-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    .line 1300
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->srcMain:Ljava/lang/String;

    if-eqz v0, :cond_27

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_26

    goto :goto_15

    .line 1305
    :cond_26
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->srcMain:Ljava/lang/String;

    iget-object v2, v1, Lcom/iptv/tvplayer/MainActivity;->srcBak:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-direct {v1, v0, v2, v3}, Lcom/iptv/tvplayer/MainActivity;->loadPlaylist(Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_16

    .line 1302
    :cond_27
    :goto_15
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->status:Landroid/widget/TextView;

    const-string v2, "\u8bf7\u5148\u586b\u5199\u76f4\u64ad\u6e90"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1303
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/iptv/tvplayer/SettingsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v2, 0x3eb

    invoke-virtual {v1, v0, v2}, Lcom/iptv/tvplayer/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 1308
    :goto_16
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->initPinyinTable()V

    .line 1309
    iget-boolean v0, v1, Lcom/iptv/tvplayer/MainActivity;->offlineVoice:Z

    if-nez v0, :cond_28

    .line 1311
    const-string v0, "\u79bb\u7ebf\u8bed\u97f3\u5df2\u5173\u95ed\uff0c\u672c\u673a\u5f15\u64ce\u4e0d\u52a0\u8f7d"

    move-object/from16 v2, v19

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1312
    const-string v0, "\u79bb\u7ebf\u8bed\u97f3\u5df2\u5173\u95ed"

    invoke-direct {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->setAsrState(Ljava/lang/String;)V

    goto :goto_17

    :cond_28
    move-object/from16 v2, v19

    .line 1313
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->sharjeckHandlesVoice()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 1316
    const-string v0, "\u8bed\u97f3\u952e\u7531\u590f\u6770\u63a5\u7ba1\uff0c\u672c\u673a\u79bb\u7ebf\u5f15\u64ce\u4e0d\u52a0\u8f7d"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1317
    const-string v0, "\u5df2\u4ea4\u7ed9\u590f\u6770"

    invoke-direct {v1, v0}, Lcom/iptv/tvplayer/MainActivity;->setAsrState(Ljava/lang/String;)V

    goto :goto_17

    .line 1318
    :cond_29
    iget-boolean v0, v1, Lcom/iptv/tvplayer/MainActivity;->asrKeyword:Z

    if-eqz v0, :cond_2a

    .line 1319
    const-string v0, "\u5173\u952e\u8bcd\u6a21\u5f0f\uff1a\u7528 KWS \u8bcd\u8868\u649e\u53f0\u540d\uff0c\u4e0d\u52a0\u8f7d\u6574\u53e5\u6a21\u578b"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1320
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->initOfflineAsr()V

    goto :goto_17

    .line 1322
    :cond_2a
    invoke-static/range {p0 .. p0}, Lcom/iptv/tvplayer/SenseAsr;->warmup(Landroid/content/Context;)V

    .line 1323
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->initOfflineAsr()V

    .line 1325
    :goto_17
    invoke-direct/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->buildDigitOverlay()V

    const-wide/16 v2, 0x5dc

    .line 1330
    :try_start_14
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_2b

    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    move-object v4, v15

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2b

    .line 1331
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1332
    iget-object v4, v1, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    new-instance v5, Lcom/iptv/tvplayer/MainActivity$26;

    invoke-direct {v5, v1, v0}, Lcom/iptv/tvplayer/MainActivity$26;-><init>(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v4, v5, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_b

    .line 1342
    :catchall_b
    :cond_2b
    :try_start_15
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_2c

    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "menu"

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 1343
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    new-instance v4, Lcom/iptv/tvplayer/MainActivity$27;

    invoke-direct {v4, v1}, Lcom/iptv/tvplayer/MainActivity$27;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_c

    .line 1354
    :catchall_c
    :cond_2c
    :try_start_16
    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_2d

    invoke-virtual/range {p0 .. p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "list"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 1355
    iget-object v0, v1, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/iptv/tvplayer/MainActivity$28;

    invoke-direct {v2, v1}, Lcom/iptv/tvplayer/MainActivity$28;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    const-wide/16 v3, 0x4b0

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_d

    :catchall_d
    :cond_2d
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 8409
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 8410
    invoke-virtual {v0}, Lcom/iptv/tvplayer/OfflineAsr;->shutdown()V

    .line 8411
    iput-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->asr:Lcom/iptv/tvplayer/OfflineAsr;

    .line 8413
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->assistRx:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_1

    .line 8415
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 8418
    :catch_0
    iput-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->assistRx:Landroid/content/BroadcastReceiver;

    :cond_1
    const/4 v0, 0x0

    .line 8420
    iput-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->listening:Z

    .line 8421
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sr:Landroid/speech/SpeechRecognizer;

    if-eqz v0, :cond_2

    .line 8423
    :try_start_1
    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->cancel()V

    .line 8424
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sr:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->destroy()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 8427
    :catch_1
    iput-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->sr:Landroid/speech/SpeechRecognizer;

    .line 8429
    :cond_2
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    if-eqz v0, :cond_3

    .line 8430
    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->release()V

    .line 8431
    iput-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 8433
    :cond_3
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->releaseIjk()V

    .line 8434
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->stopWeb()V

    .line 8435
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_4

    .line 8437
    :try_start_2
    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 8440
    :catchall_0
    iput-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    .line 8442
    :cond_4
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 8443
    sget-object v0, Lcom/iptv/tvplayer/MainActivity;->INSTANCE:Lcom/iptv/tvplayer/MainActivity;

    if-ne v0, p0, :cond_5

    .line 8444
    sput-object v1, Lcom/iptv/tvplayer/MainActivity;->INSTANCE:Lcom/iptv/tvplayer/MainActivity;

    .line 8446
    :cond_5
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 5042
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    .line 5044
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/iptv/tvplayer/MainActivity;->lastScrollAt:J

    const/4 p1, 0x1

    return p1

    .line 5047
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 11

    const/16 v0, 0x17

    const/16 v1, 0x16

    const/16 v2, 0x15

    const/16 v3, 0x13

    if-eq p1, v3, :cond_0

    const/16 v4, 0x14

    if-eq p1, v4, :cond_0

    if-eq p1, v2, :cond_0

    if-eq p1, v1, :cond_0

    if-eq p1, v0, :cond_0

    const/16 v4, 0x18

    if-eq p1, v4, :cond_0

    const/16 v4, 0x19

    if-eq p1, v4, :cond_0

    .line 8015
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u6309\u952e "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " repeat="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "KEY"

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 8018
    :cond_0
    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    const/4 v5, 0x4

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Lcom/iptv/tvplayer/MenuOverlay;->isShowing()Z

    move-result v4

    if-nez v4, :cond_2

    .line 8019
    :cond_1
    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v4

    if-nez v4, :cond_2

    if-eq p1, v5, :cond_2

    .line 8021
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->scheduleSidebarHide()V

    .line 8025
    :cond_2
    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    const/16 v6, 0x52

    const/4 v7, 0x1

    if-eqz v4, :cond_8

    invoke-virtual {v4}, Lcom/iptv/tvplayer/MenuOverlay;->isShowing()Z

    move-result v4

    if-eqz v4, :cond_8

    .line 8027
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    invoke-virtual {v0}, Lcom/iptv/tvplayer/MenuOverlay;->noteActivity()V

    if-ne p1, v5, :cond_3

    .line 8029
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    invoke-virtual {p1}, Lcom/iptv/tvplayer/MenuOverlay;->handleBack()Z

    return v7

    :cond_3
    if-eq p1, v6, :cond_7

    const/16 v0, 0xa5

    if-ne p1, v0, :cond_4

    goto :goto_1

    :cond_4
    if-eq p1, v2, :cond_6

    if-ne p1, v1, :cond_5

    goto :goto_0

    .line 8041
    :cond_5
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 8038
    :cond_6
    :goto_0
    iget-object p2, p0, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    invoke-virtual {p2, p1}, Lcom/iptv/tvplayer/MenuOverlay;->handleKey(I)Z

    return v7

    .line 8033
    :cond_7
    :goto_1
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->menu:Lcom/iptv/tvplayer/MenuOverlay;

    invoke-virtual {p1}, Lcom/iptv/tvplayer/MenuOverlay;->hide()V

    return v7

    .line 8043
    :cond_8
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->isVoiceKey(I)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 8046
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_9

    .line 8047
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->startVoice()V

    :cond_9
    return v7

    .line 8053
    :cond_a
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    const/16 v2, 0x42

    const/4 v4, -0x1

    const/4 v8, 0x0

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_13

    .line 8054
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->searchBox:Landroid/widget/EditText;

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Landroid/widget/EditText;->hasFocus()Z

    move-result v1

    if-eqz v1, :cond_b

    const/4 v1, 0x1

    goto :goto_2

    :cond_b
    const/4 v1, 0x0

    :goto_2
    if-eq p1, v2, :cond_12

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    if-nez v1, :cond_c

    .line 8065
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->groupView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 8066
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->focusCurrentChannel()V

    return v7

    .line 8069
    :cond_c
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :pswitch_1
    if-nez v1, :cond_d

    .line 8058
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->groupView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->hasFocus()Z

    move-result v0

    if-nez v0, :cond_d

    .line 8059
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->focusGroup()V

    return v7

    .line 8062
    :cond_d
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :pswitch_2
    if-nez v1, :cond_11

    .line 8076
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->focusInNavZone()Z

    move-result v0

    if-eqz v0, :cond_11

    if-ne p1, v3, :cond_e

    goto :goto_3

    :cond_e
    const/4 v4, 0x1

    .line 8078
    :goto_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    .line 8079
    iget-wide v0, p0, Lcom/iptv/tvplayer/MainActivity;->navLastDownAt:J

    const-wide/16 v2, 0x0

    cmp-long v5, v0, v2

    if-lez v5, :cond_f

    sub-long v0, p1, v0

    const-wide/16 v2, 0x320

    cmp-long v5, v0, v2

    if-gez v5, :cond_f

    const/4 v8, 0x1

    .line 8080
    :cond_f
    iput-wide p1, p0, Lcom/iptv/tvplayer/MainActivity;->navLastDownAt:J

    .line 8081
    iput v4, p0, Lcom/iptv/tvplayer/MainActivity;->navStep:I

    .line 8082
    invoke-direct {p0, v4}, Lcom/iptv/tvplayer/MainActivity;->doSidebarStep(I)V

    .line 8083
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object p2, p0, Lcom/iptv/tvplayer/MainActivity;->navStop:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-eqz v8, :cond_10

    .line 8085
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object p2, p0, Lcom/iptv/tvplayer/MainActivity;->navRepeat:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 8086
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object p2, p0, Lcom/iptv/tvplayer/MainActivity;->navRepeat:Ljava/lang/Runnable;

    const-wide/16 v0, 0x2bc

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_10
    return v7

    .line 8090
    :cond_11
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 8093
    :cond_12
    :pswitch_3
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 8100
    :cond_13
    :goto_4
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    const/16 v3, 0x10

    if-nez v1, :cond_14

    const/4 v1, 0x7

    if-lt p1, v1, :cond_14

    if-gt p1, v3, :cond_14

    sub-int/2addr p1, v1

    .line 8102
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->onDigitKey(I)Z

    move-result p1

    return p1

    .line 8104
    :cond_14
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    if-nez v1, :cond_15

    const/16 v1, 0x90

    if-lt p1, v1, :cond_15

    const/16 v9, 0x99

    if-gt p1, v9, :cond_15

    sub-int/2addr p1, v1

    .line 8106
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->onDigitKey(I)Z

    move-result p1

    return p1

    :cond_15
    if-eq p1, v0, :cond_16

    if-eq p1, v2, :cond_16

    const/16 v0, 0xa0

    if-ne p1, v0, :cond_17

    .line 8110
    :cond_16
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->commitDigitNow()Z

    move-result v0

    if-eqz v0, :cond_17

    return v7

    :cond_17
    const/4 v0, 0x3

    if-eq p1, v5, :cond_3b

    if-eq p1, v2, :cond_32

    if-eq p1, v6, :cond_30

    const/16 v1, 0x55

    if-eq p1, v1, :cond_2c

    const/16 v1, 0x5c

    if-eq p1, v1, :cond_2b

    const/16 v1, 0x5d

    if-eq p1, v1, :cond_2a

    const/16 v1, 0x7e

    if-eq p1, v1, :cond_2c

    const/16 v1, 0x7f

    if-eq p1, v1, :cond_2c

    const/16 v1, 0x112

    const-wide/16 v5, 0x7530

    if-eq p1, v1, :cond_28

    const/16 v1, 0x113

    const-wide/16 v9, -0x7530

    if-eq p1, v1, :cond_26

    .line 8113
    const-string v1, "\u8fd9\u4e2a\u53f0\u53ea\u6709\u4e00\u6761\u7ebf\u8def\uff1b\u957f\u6309\u5de6\u53f3\u952e\u662f\u5feb\u9000/\u5feb\u8fdb\uff08\u9700\u5148\u5f00\u542f\u65f6\u79fb\uff09"

    packed-switch p1, :pswitch_data_1

    packed-switch p1, :pswitch_data_2

    packed-switch p1, :pswitch_data_3

    const/16 v0, 0x8

    if-lt p1, v0, :cond_19

    if-gt p1, v3, :cond_19

    sub-int/2addr p1, v0

    .line 8292
    iget-object p2, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    invoke-virtual {p2}, Lcom/iptv/tvplayer/ChannelAdapter;->getData()Ljava/util/List;

    move-result-object p2

    .line 8293
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_18

    .line 8294
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/iptv/tvplayer/Channel;

    invoke-direct {p0, p1, v8}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    :cond_18
    return v7

    .line 8298
    :cond_19
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 8162
    :pswitch_4
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->audio()Landroid/media/AudioManager;

    move-result-object p1

    if-eqz p1, :cond_1b

    .line 8165
    :try_start_0
    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result p2

    if-lez p2, :cond_1a

    int-to-float p2, p2

    .line 8167
    iput p2, p0, Lcom/iptv/tvplayer/MainActivity;->lastVolume:F

    .line 8168
    invoke-virtual {p1, v0, v8, v8}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 8169
    const-string p1, "\u97f3\u91cf 0% \u5df2\u9759\u97f3"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    goto :goto_5

    .line 8171
    :cond_1a
    iget p2, p0, Lcom/iptv/tvplayer/MainActivity;->lastVolume:F

    const/high16 v1, 0x3f800000    # 1.0f

    .line 8172
    invoke-static {v1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    float-to-int p2, p2

    .line 8171
    invoke-virtual {p1, v0, p2, v8}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 8173
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->showVolumeBar()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1b
    :goto_5
    return v7

    .line 8159
    :pswitch_5
    invoke-direct {p0, v4}, Lcom/iptv/tvplayer/MainActivity;->stepStream(I)V

    return v7

    .line 8156
    :pswitch_6
    invoke-direct {p0, v7}, Lcom/iptv/tvplayer/MainActivity;->stepStream(I)V

    return v7

    .line 8139
    :pswitch_7
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->timeshift:Z

    if-eqz p1, :cond_1e

    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->tsPaused:Z

    if-nez p1, :cond_1c

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-lez p1, :cond_1e

    .line 8140
    :cond_1c
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-gt p1, v7, :cond_1d

    .line 8141
    invoke-direct {p0, v5, v6}, Lcom/iptv/tvplayer/MainActivity;->seekBy(J)V

    :cond_1d
    return v7

    .line 8145
    :cond_1e
    invoke-direct {p0, v7}, Lcom/iptv/tvplayer/MainActivity;->switchSource(I)Z

    move-result p1

    if-eqz p1, :cond_1f

    return v7

    .line 8148
    :cond_1f
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->timeshift:Z

    if-eqz p1, :cond_20

    .line 8149
    invoke-direct {p0, v5, v6}, Lcom/iptv/tvplayer/MainActivity;->seekBy(J)V

    return v7

    .line 8152
    :cond_20
    invoke-direct {p0, v1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    return v7

    .line 8123
    :pswitch_8
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->timeshift:Z

    if-eqz p1, :cond_23

    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->tsPaused:Z

    if-nez p1, :cond_21

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-lez p1, :cond_23

    .line 8124
    :cond_21
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-gt p1, v7, :cond_22

    .line 8125
    invoke-direct {p0, v9, v10}, Lcom/iptv/tvplayer/MainActivity;->seekBy(J)V

    :cond_22
    return v7

    .line 8129
    :cond_23
    invoke-direct {p0, v4}, Lcom/iptv/tvplayer/MainActivity;->switchSource(I)Z

    move-result p1

    if-eqz p1, :cond_24

    return v7

    .line 8132
    :cond_24
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->timeshift:Z

    if-eqz p1, :cond_25

    .line 8133
    invoke-direct {p0, v9, v10}, Lcom/iptv/tvplayer/MainActivity;->seekBy(J)V

    return v7

    .line 8136
    :cond_25
    invoke-direct {p0, v1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    return v7

    .line 8119
    :pswitch_9
    invoke-direct {p0, v7}, Lcom/iptv/tvplayer/MainActivity;->step(I)V

    return v7

    .line 8116
    :pswitch_a
    invoke-direct {p0, v4}, Lcom/iptv/tvplayer/MainActivity;->step(I)V

    return v7

    .line 8217
    :cond_26
    :pswitch_b
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->timeshift:Z

    if-eqz v0, :cond_27

    .line 8218
    invoke-direct {p0, v9, v10}, Lcom/iptv/tvplayer/MainActivity;->seekBy(J)V

    return v7

    .line 8221
    :cond_27
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 8224
    :cond_28
    :pswitch_c
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->timeshift:Z

    if-eqz v0, :cond_29

    .line 8225
    invoke-direct {p0, v5, v6}, Lcom/iptv/tvplayer/MainActivity;->seekBy(J)V

    return v7

    .line 8228
    :cond_29
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 8183
    :cond_2a
    :pswitch_d
    invoke-direct {p0, v7}, Lcom/iptv/tvplayer/MainActivity;->step(I)V

    return v7

    .line 8188
    :cond_2b
    :pswitch_e
    invoke-direct {p0, v4}, Lcom/iptv/tvplayer/MainActivity;->step(I)V

    return v7

    .line 8243
    :cond_2c
    iget-boolean p1, p0, Lcom/iptv/tvplayer/MainActivity;->timeshift:Z

    if-eqz p1, :cond_2d

    .line 8244
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->toggleTimeshiftPause()V

    return v7

    .line 8247
    :cond_2d
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    if-eqz p1, :cond_2f

    .line 8248
    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_2e

    .line 8249
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->pause()V

    goto :goto_6

    .line 8251
    :cond_2e
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->play()V

    :cond_2f
    :goto_6
    return v7

    .line 8231
    :cond_30
    :pswitch_f
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-lez p1, :cond_31

    .line 8233
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/iptv/tvplayer/SettingsActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 p2, 0x3eb

    invoke-virtual {p0, p1, p2}, Lcom/iptv/tvplayer/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_7

    .line 8236
    :cond_31
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->toggleSidebar()V

    :goto_7
    return v7

    .line 8193
    :cond_32
    :pswitch_10
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->timeshift:Z

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_33

    .line 8194
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->toggleTimeshiftPause()V

    return v7

    .line 8197
    :cond_33
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_34

    .line 8198
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->showSidebar()V

    return v7

    .line 8202
    :cond_34
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-ge v0, v7, :cond_36

    .line 8203
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getFlags()I

    move-result v0

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_35

    goto :goto_8

    .line 8214
    :cond_35
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 8204
    :cond_36
    :goto_8
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x0

    if-nez p1, :cond_37

    move-object p1, p2

    goto :goto_9

    .line 8206
    :cond_37
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->listView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->findContainingViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p1

    :goto_9
    if-nez p1, :cond_38

    goto :goto_a

    .line 8207
    :cond_38
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result v4

    .line 8208
    :goto_a
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->adapter:Lcom/iptv/tvplayer/ChannelAdapter;

    if-nez p1, :cond_39

    goto :goto_b

    :cond_39
    invoke-virtual {p1}, Lcom/iptv/tvplayer/ChannelAdapter;->getData()Ljava/util/List;

    move-result-object p2

    :goto_b
    if-eqz p2, :cond_3a

    if-ltz v4, :cond_3a

    .line 8209
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v4, p1, :cond_3a

    .line 8210
    invoke-interface {p2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/iptv/tvplayer/Channel;

    iget-object p1, p1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->toggleFav(Ljava/lang/String;)V

    :cond_3a
    return v7

    .line 8259
    :cond_3b
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    if-eqz p1, :cond_3c

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_3c

    .line 8260
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->hideSidebar()V

    return v7

    .line 8266
    :cond_3c
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_40

    .line 8267
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    .line 8268
    iget-wide v1, p0, Lcom/iptv/tvplayer/MainActivity;->backBurstAt:J

    sub-long v1, p1, v1

    const-wide/16 v3, 0x7d0

    cmp-long v5, v1, v3

    if-lez v5, :cond_3d

    .line 8269
    iput v8, p0, Lcom/iptv/tvplayer/MainActivity;->backBurst:I

    .line 8271
    :cond_3d
    iput-wide p1, p0, Lcom/iptv/tvplayer/MainActivity;->backBurstAt:J

    .line 8272
    iget p1, p0, Lcom/iptv/tvplayer/MainActivity;->backBurst:I

    add-int/2addr p1, v7

    iput p1, p0, Lcom/iptv/tvplayer/MainActivity;->backBurst:I

    .line 8273
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object p2, p0, Lcom/iptv/tvplayer/MainActivity;->exitMenuDelay:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 8274
    iget p1, p0, Lcom/iptv/tvplayer/MainActivity;->backBurst:I

    if-lt p1, v0, :cond_3e

    .line 8275
    const-string p1, "PLAY"

    const-string p2, "\u8fde\u6309\u8fd4\u56de 3 \u6b21\uff0c\u9000\u51fa App"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 8276
    iput v8, p0, Lcom/iptv/tvplayer/MainActivity;->backBurst:I

    .line 8277
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->hideHint()V

    .line 8278
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->finish()V

    return v7

    :cond_3e
    const/4 p2, 0x2

    if-ne p1, p2, :cond_3f

    .line 8282
    const-string p1, "\u518d\u6309 1 \u6b21\u8fd4\u56de\u9000\u51fa"

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    .line 8284
    :cond_3f
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object p2, p0, Lcom/iptv/tvplayer/MainActivity;->exitMenuDelay:Ljava/lang/Runnable;

    const-wide/16 v0, 0x2bc

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_40
    return v7

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x13
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_10
        :pswitch_6
        :pswitch_5
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x57
        :pswitch_d
        :pswitch_e
        :pswitch_b
        :pswitch_c
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0xa4
        :pswitch_4
        :pswitch_f
        :pswitch_d
        :pswitch_e
    .end packed-switch
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 4

    .line 7994
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->isVoiceKey(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/16 v0, 0x13

    if-eq p1, v0, :cond_1

    const/16 v0, 0x14

    if-ne p1, v0, :cond_2

    .line 8000
    :cond_1
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->navStep:I

    if-eqz v0, :cond_2

    .line 8001
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->navStop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 8002
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->navStop:Ljava/lang/Runnable;

    const-wide/16 v2, 0x140

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 8005
    :cond_2
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onLowMemory()V
    .locals 1

    .line 8382
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onLowMemory()V

    const/16 v0, 0x50

    .line 8383
    invoke-virtual {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->onTrimMemory(I)V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 5

    .line 535
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 536
    invoke-virtual {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->setIntent(Landroid/content/Intent;)V

    if-nez p1, :cond_0

    return-void

    .line 541
    :cond_0
    invoke-static {p0}, Lcom/iptv/tvplayer/LiveVoiceService;->registerToSharjeck(Landroid/content/Context;)V

    .line 542
    const-string v0, "channel"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_6

    .line 543
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6

    .line 544
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 545
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 546
    iput-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->pendingName:Ljava/lang/String;

    return-void

    .line 550
    :cond_1
    const-string v0, "\\d{1,4}"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 551
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->findByNumber(I)Lcom/iptv/tvplayer/Channel;

    move-result-object v2

    :cond_2
    if-nez v2, :cond_3

    .line 554
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-direct {p0, v0, p1}, Lcom/iptv/tvplayer/MainActivity;->findByName(Ljava/util/List;Ljava/lang/String;)Lcom/iptv/tvplayer/Channel;

    move-result-object v2

    :cond_3
    if-nez v2, :cond_4

    .line 556
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v3, :cond_4

    const-string v0, "\u53f0"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 557
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->all:Ljava/util/List;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v3

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/iptv/tvplayer/MainActivity;->findByName(Ljava/util/List;Ljava/lang/String;)Lcom/iptv/tvplayer/Channel;

    move-result-object v2

    :cond_4
    if-eqz v2, :cond_5

    .line 561
    invoke-direct {p0, v2}, Lcom/iptv/tvplayer/MainActivity;->syncSidebarTo(Lcom/iptv/tvplayer/Channel;)V

    .line 562
    invoke-direct {p0, v2, v1}, Lcom/iptv/tvplayer/MainActivity;->play(Lcom/iptv/tvplayer/Channel;Z)V

    goto :goto_0

    .line 564
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u6ca1\u627e\u5230\u9891\u9053\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->showHint(Ljava/lang/String;)V

    :goto_0
    return-void

    .line 568
    :cond_6
    const-string v0, "cmd"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1f

    .line 570
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 572
    const-string v0, "scoprobe"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 573
    invoke-static {p0}, Lcom/iptv/tvplayer/ScoProbe;->run(Landroid/content/Context;)V

    return-void

    .line 577
    :cond_7
    const-string v0, "blesniff"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 578
    invoke-static {p0}, Lcom/iptv/tvplayer/BleSniff;->run(Landroid/content/Context;)V

    return-void

    .line 582
    :cond_8
    const-string v0, "playwav"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 583
    invoke-virtual {p0}, Lcom/iptv/tvplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "path"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_9

    .line 584
    const-string p1, "/sdcard/tjty.wav"

    :cond_9
    invoke-static {p0, p1}, Lcom/iptv/tvplayer/PlayWav;->play(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 588
    :cond_a
    const-string v0, "micprobe5"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 589
    invoke-static {p0}, Lcom/iptv/tvplayer/MicProbe5;->run(Landroid/content/Context;)V

    return-void

    .line 593
    :cond_b
    const-string v0, "audiodiag"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 594
    invoke-static {p0}, Lcom/iptv/tvplayer/AudioDiag;->run(Landroid/content/Context;)V

    return-void

    .line 598
    :cond_c
    const-string v0, "blevoice"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 599
    invoke-static {p0}, Lcom/iptv/tvplayer/BleVoice;->run(Landroid/content/Context;)V

    return-void

    .line 603
    :cond_d
    const-string v0, "bleprobe"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 604
    invoke-static {p0}, Lcom/iptv/tvplayer/BleProbe;->run(Landroid/content/Context;)V

    return-void

    .line 608
    :cond_e
    const-string v0, "menu"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 609
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->openSettingsPanel()V

    return-void

    .line 613
    :cond_f
    const-string v0, "lines"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 614
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz p1, :cond_10

    .line 615
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->collectSources(Lcom/iptv/tvplayer/Channel;)V

    .line 617
    :cond_10
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u624b\u52a8 dump\uff1a\u7ebf\u8def\u6570="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u547d\u4e2d="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "LINE"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 618
    :goto_1
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v1, p1, :cond_11

    .line 619
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "  ["

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/iptv/tvplayer/Channel;

    iget-object v3, v3, Lcom/iptv/tvplayer/Channel;->group:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    .line 620
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iptv/tvplayer/Channel;

    iget-object v1, v1, Lcom/iptv/tvplayer/Channel;->url:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 619
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move v1, v2

    goto :goto_1

    :cond_11
    return-void

    .line 624
    :cond_12
    const-string v0, "micprobe4"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 625
    invoke-static {p0}, Lcom/iptv/tvplayer/MicProbe;->runDual(Landroid/content/Context;)V

    return-void

    .line 628
    :cond_13
    const-string v0, "micprobe3"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 629
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/iptv/tvplayer/MainActivity$7;

    invoke-direct {v0, p0}, Lcom/iptv/tvplayer/MainActivity$7;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    const-string v1, "probe3"

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 634
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void

    .line 638
    :cond_14
    const-string v0, "micprobe2"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 639
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/iptv/tvplayer/MainActivity$8;

    invoke-direct {v0, p0}, Lcom/iptv/tvplayer/MainActivity$8;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    const-string v1, "probe2"

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 645
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void

    .line 649
    :cond_15
    const-string v0, "playtest"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "tvtest.wav"

    if-eqz v0, :cond_16

    .line 650
    new-instance p1, Ljava/io/File;

    .line 651
    invoke-virtual {p0, v2}, Lcom/iptv/tvplayer/MainActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v0, 0x1388

    .line 650
    invoke-static {p0, p1, v0}, Lcom/iptv/tvplayer/MicProbe;->runWithPlayback(Landroid/content/Context;Ljava/io/File;I)V

    return-void

    .line 654
    :cond_16
    const-string v0, "loopplay"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 655
    new-instance p1, Ljava/io/File;

    .line 656
    invoke-virtual {p0, v2}, Lcom/iptv/tvplayer/MainActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v0, 0x61a8

    .line 655
    invoke-static {p0, p1, v0}, Lcom/iptv/tvplayer/MicProbe;->runWithPlayback(Landroid/content/Context;Ljava/io/File;I)V

    return-void

    .line 660
    :cond_17
    const-string v0, "micprobe"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 661
    invoke-static {p0}, Lcom/iptv/tvplayer/MicProbe;->run(Landroid/content/Context;)V

    return-void

    .line 665
    :cond_18
    const-string v0, "voice"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1e

    const-string v0, "\u8bed\u97f3"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_3

    .line 670
    :cond_19
    const-string v0, "asrtest"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 671
    new-instance p1, Ljava/lang/Thread;

    new-instance v1, Lcom/iptv/tvplayer/MainActivity$9;

    invoke-direct {v1, p0}, Lcom/iptv/tvplayer/MainActivity$9;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    invoke-direct {p1, v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 688
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void

    .line 691
    :cond_1a
    const-string v0, "next"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1d

    const-string v0, "\u4e0b\u4e00"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1d

    const-string v0, "\u4e0b\u4e2a"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_2

    .line 693
    :cond_1b
    const-string v0, "prev"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1c

    const-string v0, "\u4e0a\u4e00"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1c

    const-string v0, "\u4e0a\u4e2a"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1f

    :cond_1c
    const/4 p1, -0x1

    .line 694
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->step(I)V

    goto :goto_4

    .line 692
    :cond_1d
    :goto_2
    invoke-direct {p0, v3}, Lcom/iptv/tvplayer/MainActivity;->step(I)V

    goto :goto_4

    .line 666
    :cond_1e
    :goto_3
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->startVoiceEntry()V

    :cond_1f
    :goto_4
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 2121
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x3ea

    if-ne p1, p2, :cond_0

    .line 2123
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->hideHint()V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 8388
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 8390
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->presignBootDone:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 8391
    iput-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->presignBootDone:Z

    .line 8392
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/iptv/tvplayer/MainActivity$91;

    invoke-direct {v1, p0}, Lcom/iptv/tvplayer/MainActivity$91;-><init>(Lcom/iptv/tvplayer/MainActivity;)V

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 8399
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    .line 8401
    :try_start_0
    invoke-virtual {v0}, Landroid/webkit/WebView;->resumeTimers()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public onShown(Z)V
    .locals 4

    if-eqz p1, :cond_0

    .line 6577
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 6578
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->hideSidebar()V

    .line 6580
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->listView:Landroidx/recyclerview/widget/RecyclerView;

    const/high16 v1, 0x60000

    const/high16 v2, 0x40000

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    const/high16 v3, 0x60000

    goto :goto_0

    :cond_1
    const/high16 v3, 0x40000

    .line 6581
    :goto_0
    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setDescendantFocusability(I)V

    .line 6585
    :cond_2
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->groupView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_4

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    const/high16 v1, 0x40000

    .line 6586
    :goto_1
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setDescendantFocusability(I)V

    :cond_4
    if-nez p1, :cond_5

    .line 6590
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->sidebar:Landroid/view/View;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_5

    .line 6591
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->focusCurrentChannel()V

    .line 6592
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->scheduleSidebarHide()V

    goto :goto_2

    :cond_5
    if-eqz p1, :cond_6

    .line 6595
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->sidebarHideTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 6597
    :cond_6
    :goto_2
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->searchBox:Landroid/widget/EditText;

    if-eqz v0, :cond_7

    xor-int/lit8 p1, p1, 0x1

    .line 6598
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setFocusable(Z)V

    :cond_7
    return-void
.end method

.method public onTrimMemory(I)V
    .locals 4

    .line 8348
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onTrimMemory(I)V

    .line 8349
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/16 v1, 0xa

    .line 8353
    const-string v2, "PLAY"

    const-string v3, "\u5185\u5b58\u538b\u529b "

    if-lt p1, v1, :cond_2

    .line 8356
    :try_start_0
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->webPageMode:Z

    if-nez v1, :cond_1

    .line 8357
    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 8358
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    const-string v1, "about:blank"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 8359
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V

    .line 8360
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 8362
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u5df2\u56de\u6536"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->logMem(Ljava/lang/String;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_2
    const/4 v1, 0x5

    if-lt p1, v1, :cond_4

    .line 8364
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->webPageMode:Z

    if-nez v1, :cond_3

    const/4 v1, 0x0

    .line 8365
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 8367
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u6e05\u8f7b\u91cf\u7f13\u5b58"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->logMem(Ljava/lang/String;)V

    :cond_4
    :goto_0
    const/16 v0, 0x14

    if-lt p1, v0, :cond_5

    .line 8372
    iget-object p1, p0, Lcom/iptv/tvplayer/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->pauseTimers()V

    .line 8373
    const-string p1, "\u754c\u9762\u8f6c\u540e\u53f0\uff0cWebView \u5b9a\u65f6\u5668\u5df2\u6682\u505c"

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 8376
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5185\u5b58\u56de\u6536\u5931\u8d25\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_2
    return-void
.end method

.method public openSettings()V
    .locals 2

    .line 5430
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/iptv/tvplayer/SettingsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v1, 0x3eb

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public prefIndex()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public prefLabels()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 6295
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 6296
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->rememberLast:Z

    if-eqz v1, :cond_0

    const-string v1, "\u2713 \u8bb0\u4f4f\u4e0a\u6b21\u770b\u7684\u9891\u9053"

    goto :goto_0

    :cond_0
    const-string v1, "\u2715 \u8bb0\u4f4f\u4e0a\u6b21\u770b\u7684\u9891\u9053"

    :goto_0
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6297
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->reverseStep:Z

    if-eqz v1, :cond_1

    const-string v1, "\u2713 \u6362\u53f0\u53cd\u8f6c\uff08\u4e0a\u4e0b\u952e\u5bf9\u8c03\uff09"

    goto :goto_1

    :cond_1
    const-string v1, "\u2715 \u6362\u53f0\u53cd\u8f6c\uff08\u4e0a\u4e0b\u952e\u5bf9\u8c03\uff09"

    :goto_1
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6298
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->crossGroup:Z

    if-eqz v1, :cond_2

    const-string v1, "\u2713 \u8de8\u9009\u5206\u7c7b\uff08\u7ffb\u5230\u5934\u8df3\u76f8\u90bb\u5206\u7ec4\uff09"

    goto :goto_2

    :cond_2
    const-string v1, "\u2715 \u8de8\u9009\u5206\u7c7b\uff08\u7ffb\u5230\u5934\u8df3\u76f8\u90bb\u5206\u7ec4\uff09"

    :goto_2
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6299
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->mergeAllLines:Z

    if-eqz v1, :cond_3

    const-string v1, "\u2713 \u5408\u5e76\u540c\u540d\u53f0\u7ebf\u8def\uff08\u4e0d\u540c\u5206\u7ec4\u4e5f\u5f53\u4e00\u4e2a\u53f0\uff09"

    goto :goto_3

    :cond_3
    const-string v1, "\u2715 \u5408\u5e76\u540c\u540d\u53f0\u7ebf\u8def\uff08\u4e0d\u540c\u5206\u7ec4\u4e5f\u5f53\u4e00\u4e2a\u53f0\uff09"

    :goto_3
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6300
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->smartPick:Z

    if-eqz v1, :cond_4

    const-string v1, "\u2713 \u81ea\u52a8\u6311\u7ebf\uff08\u76f4\u8fde\u4f18\u5148\u3001\u4e2d\u7ee7\u57ab\u5e95\uff09"

    goto :goto_4

    :cond_4
    const-string v1, "\u2715 \u81ea\u52a8\u6311\u7ebf\uff08\u76f4\u8fde\u4f18\u5148\u3001\u4e2d\u7ee7\u57ab\u5e95\uff09"

    :goto_4
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6301
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->borrowGroup:Z

    if-eqz v1, :cond_5

    const-string v1, "\u2713 \u8de8\u7ec4\u501f\u7ebf\uff08\u672c\u7ec4\u7ebf\u8def\u5168\u6302\u4e86\uff0c\u518d\u501f\u522b\u7ec4\u7684\u540c\u540d\u53f0\uff09"

    goto :goto_5

    .line 6302
    :cond_5
    const-string v1, "\u2715 \u8de8\u7ec4\u501f\u7ebf\uff08\u672c\u7ec4\u7ebf\u8def\u5168\u6302\u4e86\uff0c\u518d\u501f\u522b\u7ec4\u7684\u540c\u540d\u53f0\uff09"

    .line 6301
    :goto_5
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6303
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->borrowSrc:Z

    if-eqz v1, :cond_6

    const-string v1, "\u2713 \u8de8\u6e90\u501f\u7ebf\uff08\u501f\u540c\u4e00\u670d\u52a1 txt \u548c\u5907\u7528\u6e90\u7684\u540c\u540d\u53f0\uff09"

    goto :goto_6

    .line 6304
    :cond_6
    const-string v1, "\u2715 \u8de8\u6e90\u501f\u7ebf\uff08\u501f\u540c\u4e00\u670d\u52a1 txt \u548c\u5907\u7528\u6e90\u7684\u540c\u540d\u53f0\uff09"

    .line 6303
    :goto_6
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6305
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->offlineVoice:Z

    if-eqz v1, :cond_7

    const-string v1, "\u2713 \u79bb\u7ebf\u8bed\u97f3\uff08\u672c\u673a\u6a21\u578b\uff0c\u76d2\u5b50\u6162\u53ef\u4ee5\u5148\u5173\u6389\uff09"

    goto :goto_7

    .line 6306
    :cond_7
    const-string v1, "\u2715 \u79bb\u7ebf\u8bed\u97f3\uff08\u5173\u6389\u540e\u4e0d\u52a0\u8f7d\u672c\u673a\u6a21\u578b\uff0c\u8bed\u97f3\u952e\u4ea4\u590f\u6770\uff09"

    .line 6305
    :goto_7
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6307
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->rememberLine:Z

    if-eqz v1, :cond_8

    const-string v1, "\u2713 \u8bb0\u5fc6\u591a\u6e90\uff08\u8bb0\u4f4f\u6bcf\u4e2a\u53f0\u7528\u7b2c\u51e0\u6761\u7ebf\u8def\u3001\u54ea\u5957\u5b98\u7f51\u9875\uff09"

    goto :goto_8

    :cond_8
    const-string v1, "\u2715 \u8bb0\u5fc6\u591a\u6e90\uff08\u8bb0\u4f4f\u6bcf\u4e2a\u53f0\u7528\u7b2c\u51e0\u6761\u7ebf\u8def\u3001\u54ea\u5957\u5b98\u7f51\u9875\uff09"

    :goto_8
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6308
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->timeshift:Z

    if-eqz v1, :cond_9

    const-string v1, "\u2713 \u5f00\u542f\u65f6\u79fb\uff08\u786e\u8ba4\u952e\u6682\u505c\uff1b\u6682\u505c\u540e\u5de6\u53f3\u952e 30 \u79d2\u5feb\u9000/\u5feb\u8fdb\uff0c\u76f4\u64ad\u65f6\u5de6\u53f3\u952e\u4ecd\u662f\u5207\u7ebf\u8def\uff09"

    goto :goto_9

    .line 6309
    :cond_9
    const-string v1, "\u2715 \u5f00\u542f\u65f6\u79fb\uff08\u786e\u8ba4\u952e\u6682\u505c\uff1b\u6682\u505c\u540e\u5de6\u53f3\u952e 30 \u79d2\u5feb\u9000/\u5feb\u8fdb\uff0c\u76f4\u64ad\u65f6\u5de6\u53f3\u952e\u4ecd\u662f\u5207\u7ebf\u8def\uff09"

    .line 6308
    :goto_9
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6310
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->autoBoot()Z

    move-result v1

    if-eqz v1, :cond_a

    const-string v1, "\u2713 \u5f00\u673a\u81ea\u52a8\u542f\u52a8"

    goto :goto_a

    :cond_a
    const-string v1, "\u2715 \u5f00\u673a\u81ea\u52a8\u542f\u52a8"

    :goto_a
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6311
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->voiceBySharjeck:Z

    if-eqz v1, :cond_b

    const-string v1, "\u2713 \u8bed\u97f3\u8bc6\u522b\uff1a\u590f\u6770\uff08\u4e91\u7aef\uff0c\u8bc6\u522b\u51c6\uff09"

    goto :goto_b

    .line 6312
    :cond_b
    const-string v1, "\u2715 \u8bed\u97f3\u8bc6\u522b\uff1a\u672c\u5730\uff08\u79bb\u7ebf\uff0c\u4e0d\u8054\u7f51\u4e5f\u80fd\u7528\uff09"

    .line 6311
    :goto_b
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6313
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->webOfficial:Z

    if-eqz v1, :cond_c

    const-string v1, "\u2713 \u5b98\u7f51\u76f4\u64ad\u9875\uff08\u7f51\u9875\u6863\u8d70\u592e\u89c6\u5b98\u7f51\uff0c\u6d41\u81ea\u5df1\u91cd\u8fde\uff0c\u6700\u7a33\uff09"

    goto :goto_c

    .line 6314
    :cond_c
    const-string v1, "\u2715 \u5b98\u7f51\u76f4\u64ad\u9875\uff08\u7f51\u9875\u6863\u76f4\u63a5\u64ad\u7ebf\u8def\u5730\u5740\uff09"

    .line 6313
    :goto_c
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6315
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->ownSrc:Z

    if-eqz v1, :cond_d

    const-string v1, "\u2713 \u81ea\u6709\u6e90\uff08\u592e\u89c6/\u536b\u89c6\u7531 App \u81ea\u5df1\u7b7e\u540d\u76f4\u8fde\uff0c\u4e0d\u4f9d\u8d56\u5916\u90e8\u7f51\u5173\uff09"

    goto :goto_d

    .line 6316
    :cond_d
    const-string v1, "\u2715 \u81ea\u6709\u6e90\uff08\u5173\u6389\u540e\u4e25\u683c\u6309\u6e05\u5355\u91cc\u7684\u5730\u5740\u64ad\uff09"

    .line 6315
    :goto_d
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6317
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->preSign:Z

    if-eqz v1, :cond_e

    const-string v1, "\u2713 \u540e\u53f0\u9884\u7b7e\uff08\u542f\u52a8\u540e\u5148\u628a\u5e38\u7528\u53f0\u7b7e\u597d\uff0c\u6362\u53f0\u76f4\u63a5\u547d\u4e2d\uff09"

    goto :goto_e

    .line 6318
    :cond_e
    const-string v1, "\u2715 \u540e\u53f0\u9884\u7b7e\uff08\u6362\u53f0\u65f6\u518d\u73b0\u573a\u7b7e\uff09"

    .line 6317
    :goto_e
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6319
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    const-string v2, "\uff09"

    if-eqz v1, :cond_f

    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->favs:Ljava/util/LinkedHashSet;

    iget-object v1, v1, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 6320
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u2605 \u53d6\u6d88\u6536\u85cf\u5f53\u524d\u53f0\uff08"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v3, v3, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_10

    .line 6322
    :cond_f
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u2606 \u6536\u85cf\u5f53\u524d\u53f0"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6321
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-nez v3, :cond_10

    const-string v2, ""

    goto :goto_f

    :cond_10
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\uff08"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    iget-object v4, v4, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_f
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u00b7 \u9891\u9053\u5217\u8868\u91cc\u957f\u6309 OK \u4e5f\u53ef\u4ee5"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 6320
    :goto_10
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 6323
    sget-boolean v1, Lcom/iptv/tvplayer/BuiltinSource;->enabled:Z

    if-eqz v1, :cond_lb

    const-string v1, "✓ 内置央视频直连（43 路）：开（点一下关闭）"

    goto :goto_lb

    :cond_lb
    const-string v1, "✕ 内置央视频直连（43 路）：关（点一下开启）"

    :goto_lb
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "\u6e05\u9664\u6570\u636e\uff08\u6062\u590d\u9ed8\u8ba4\u8bbe\u7f6e\uff09"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public ratioIndex()I
    .locals 1

    .line 5530
    iget v0, p0, Lcom/iptv/tvplayer/MainActivity;->resizeMode:I

    return v0
.end method

.method public ratioLabels()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 5520
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 5521
    const-string v1, "\u5168\u5c4f\u663e\u793a"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5522
    const-string v1, "\u539f\u59cb\u6bd4\u4f8b"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5523
    const-string v1, "16:9"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 5524
    const-string v1, "4:3"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method refreshWebMap()V
    .locals 5

    const-string v0, ":"

    .line 1902
    const-string v1, "iptv"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 1903
    const-string v2, "webmapUrl"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    move-object v2, v3

    .line 1905
    :cond_0
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 1906
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1907
    const-string v2, "src"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1909
    :try_start_0
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1910
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "://"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/net/URL;->getPort()I

    move-result v4

    if-lez v4, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->getPort()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/webmap.txt"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    return-void

    :cond_2
    :goto_0
    const v0, 0xff5c

    const/16 v1, 0x7c

    .line 1917
    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\|"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1919
    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lcom/iptv/tvplayer/MainActivity$38;

    invoke-direct {v3, p0, v0, v2}, Lcom/iptv/tvplayer/MainActivity$38;-><init>(Lcom/iptv/tvplayer/MainActivity;[Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "webmap"

    invoke-direct {v1, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1988
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public reloadPlaylist()V
    .locals 3

    const/4 v0, 0x0

    .line 5435
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    const/4 v0, 0x0

    .line 5436
    iput-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->usingBackup:Z

    .line 5437
    iput v0, p0, Lcom/iptv/tvplayer/MainActivity;->retryCount:I

    .line 5438
    iget-object v1, p0, Lcom/iptv/tvplayer/MainActivity;->srcMain:Ljava/lang/String;

    iget-object v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcBak:Ljava/lang/String;

    invoke-direct {p0, v1, v2, v0}, Lcom/iptv/tvplayer/MainActivity;->loadPlaylist(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method reloadWebMapFromPref()V
    .locals 3

    .line 2061
    const-string v0, "iptv"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "webmap"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/iptv/tvplayer/WebSource;->loadMap(Ljava/lang/String;)V

    return-void
.end method

.method public timeoutIndex()I
    .locals 5

    const/4 v0, 0x0

    const v1, 0x7fffffff

    const/4 v1, 0x0

    const v2, 0x7fffffff

    .line 5682
    :goto_0
    sget-object v3, Lcom/iptv/tvplayer/MainActivity;->TIMEOUT_OPTS:[I

    array-length v4, v3

    if-ge v0, v4, :cond_1

    .line 5683
    aget v3, v3, v0

    iget v4, p0, Lcom/iptv/tvplayer/MainActivity;->timeoutSec:I

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-ge v3, v2, :cond_0

    move v1, v0

    move v2, v3

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public timeoutLabels()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 5670
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 5671
    sget-object v1, Lcom/iptv/tvplayer/MainActivity;->TIMEOUT_OPTS:[I

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget v4, v1, v3

    .line 5672
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u79d2"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 5674
    :cond_0
    iget-boolean v1, p0, Lcom/iptv/tvplayer/MainActivity;->autoBackup:Z

    if-eqz v1, :cond_1

    const-string v1, "\u2713 "

    goto :goto_1

    :cond_1
    const-string v1, "\u2715 "

    :goto_1
    const-string v2, "\u8d85\u65f6\u64ad\u4e0d\u4e86\u5c31\u6362\u5907\u7528\u6e90"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public toggleGroup(I)V
    .locals 1

    .line 5736
    invoke-direct {p0, p1}, Lcom/iptv/tvplayer/MainActivity;->groupAt(I)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 5740
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->hiddenGroups:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 5741
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->hiddenGroups:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5743
    :cond_1
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->saveSettings()V

    .line 5744
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->refreshList()V

    return-void
.end method

.method public toggleMergeAllLines()V
    .locals 4

    .line 5754
    iget-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->mergeAllLines:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/iptv/tvplayer/MainActivity;->mergeAllLines:Z

    .line 5755
    const-string v0, "iptv"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/iptv/tvplayer/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "mergeAllLines"

    iget-boolean v3, p0, Lcom/iptv/tvplayer/MainActivity;->mergeAllLines:Z

    .line 5756
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5758
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    if-eqz v0, :cond_2

    .line 5759
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->srcList:Ljava/util/List;

    iget v2, p0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    iget v1, p0, Lcom/iptv/tvplayer/MainActivity;->srcIndex:I

    :cond_1
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/iptv/tvplayer/Channel;

    .line 5760
    :goto_0
    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->collectSources(Lcom/iptv/tvplayer/Channel;)V

    .line 5761
    iput-object v0, p0, Lcom/iptv/tvplayer/MainActivity;->current:Lcom/iptv/tvplayer/Channel;

    .line 5762
    invoke-direct {p0, v0}, Lcom/iptv/tvplayer/MainActivity;->showOsd(Lcom/iptv/tvplayer/Channel;)V

    .line 5764
    :cond_2
    invoke-direct {p0}, Lcom/iptv/tvplayer/MainActivity;->refreshList()V

    return-void
.end method
