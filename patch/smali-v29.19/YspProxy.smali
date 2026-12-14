.class public final Lcom/iptv/tvplayer/YspProxy;
.super Ljava/lang/Object;
.source "YspProxy.java"


# static fields
.field private static final REFRESH_LOCK:Ljava/lang/Object;

.field private static final SEG:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "[B>;"
        }
    .end annotation
.end field

.field private static final SIGN_MIN_GAP:J = 0x2710L

.field private static volatile blockUntil:J = 0x0L

.field private static boundSpec:Ljava/lang/String; = null

.field private static cachedM3u8:Ljava/lang/String; = null

.field private static cachedTs:J = 0x0L

.field private static curUrl:Ljava/lang/String; = null

.field private static curUrlAt:J = 0x0L

.field private static currentUrlUsable:Z = false

.field private static defn:Ljava/lang/String; = "fhd"

.field private static failStreak:I = 0x0

.field private static lastAdvanceAt:J = 0x0L

.field private static lastGood:Ljava/lang/String; = null

.field private static lastSeq:I = -0x1

.field private static lastSignAt:J = 0x0L

.field private static pid:Ljava/lang/String; = ""

.field private static port:I = 0x0

.field private static proxySeq:I = 0x0

.field private static server:Ljava/net/ServerSocket; = null

.field private static sid:Ljava/lang/String; = ""


# direct methods
.method static bridge synthetic -$$Nest$smacceptLoop()V
    .locals 0

    invoke-static {}, Lcom/iptv/tvplayer/YspProxy;->acceptLoop()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smhandle(Ljava/net/Socket;)V
    .locals 0

    invoke-static {p0}, Lcom/iptv/tvplayer/YspProxy;->handle(Ljava/net/Socket;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 49
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/iptv/tvplayer/YspProxy;->REFRESH_LOCK:Ljava/lang/Object;

    .line 65
    new-instance v0, Lcom/iptv/tvplayer/YspProxy$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x10

    invoke-direct {v0, v3, v1, v2}, Lcom/iptv/tvplayer/YspProxy$1;-><init>(IFZ)V

    sput-object v0, Lcom/iptv/tvplayer/YspProxy;->SEG:Ljava/util/LinkedHashMap;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static acceptLoop()V
    .locals 3

    .line 224
    :goto_0
    :try_start_0
    sget-object v0, Lcom/iptv/tvplayer/YspProxy;->server:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 229
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/iptv/tvplayer/YspProxy$3;

    invoke-direct {v2, v0}, Lcom/iptv/tvplayer/YspProxy$3;-><init>(Ljava/net/Socket;)V

    const-string v0, "ysp-proxy-conn"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 235
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 236
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_0

    :catchall_0
    return-void
.end method

.method private static buildPlaylist()Ljava/lang/String;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 328
    const-string v0, "\u6e05\u5355 \u7f13\u5b58\u547d\u4e2d "

    const-string v1, "\u6e05\u5355 \u7f13\u5b58\u672a\u547d\u4e2d cached="

    sget-object v2, Lcom/iptv/tvplayer/YspProxy;->REFRESH_LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 329
    :try_start_0
    const-class v3, Lcom/iptv/tvplayer/YspProxy;

    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 330
    :try_start_1
    sget-object v4, Lcom/iptv/tvplayer/YspProxy;->cachedM3u8:Ljava/lang/String;

    if-eqz v4, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lcom/iptv/tvplayer/YspProxy;->cachedTs:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x1388

    cmp-long v8, v4, v6

    if-gez v8, :cond_0

    .line 331
    const-string v1, "PLAY"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lcom/iptv/tvplayer/YspProxy;->cachedTs:J

    sub-long/2addr v5, v7

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "ms"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    sget-object v0, Lcom/iptv/tvplayer/YspProxy;->cachedM3u8:Ljava/lang/String;

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object v0

    .line 334
    :cond_0
    :try_start_3
    const-string v0, "PLAY"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/iptv/tvplayer/YspProxy;->cachedM3u8:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " age="

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 335
    sget-object v1, Lcom/iptv/tvplayer/YspProxy;->cachedM3u8:Ljava/lang/String;

    if-nez v1, :cond_2

    const-wide/16 v7, -0x1

    goto :goto_1

    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lcom/iptv/tvplayer/YspProxy;->cachedTs:J

    sub-long/2addr v7, v9

    :goto_1
    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 334
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 337
    :try_start_4
    sget-object v0, Lcom/iptv/tvplayer/YspProxy;->lastGood:Ljava/lang/String;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    const/4 v6, 0x2

    :goto_2
    const/4 v0, 0x0

    :goto_3
    if-ge v5, v6, :cond_6

    .line 341
    :try_start_5
    invoke-static {}, Lcom/iptv/tvplayer/YspProxy;->buildPlaylistOnce()Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    monitor-exit v2

    return-object v0

    :catch_0
    move-exception v0

    .line 344
    const-string v1, "PLAY"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u6e05\u5355\u7b2c "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u6b21\u5931\u8d25\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_4

    const-string v1, ""

    goto :goto_4

    :cond_4
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 346
    :goto_4
    const-string v3, "\u7b7e\u540d\u8282\u6d41"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 349
    invoke-static {}, Lcom/iptv/tvplayer/YspProxy;->noteFailure()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :cond_5
    const-wide/16 v3, 0x258

    .line 352
    :try_start_7
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_3

    :catch_1
    nop

    goto :goto_3

    :cond_6
    if-eqz v0, :cond_7

    goto :goto_5

    .line 357
    :cond_7
    :try_start_8
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u6e05\u5355\u53d6\u4e0d\u5230"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_5
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :catchall_0
    move-exception v0

    .line 336
    :try_start_9
    monitor-exit v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    :try_start_a
    throw v0

    :catchall_1
    move-exception v0

    .line 358
    monitor-exit v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    throw v0
.end method

.method private static buildPlaylistForce()Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 647
    sget-object v0, Lcom/iptv/tvplayer/YspProxy;->REFRESH_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 648
    :try_start_0
    const-class v1, Lcom/iptv/tvplayer/YspProxy;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v2, 0x0

    .line 649
    :try_start_1
    sput-boolean v2, Lcom/iptv/tvplayer/YspProxy;->currentUrlUsable:Z

    const/4 v2, 0x0

    .line 650
    sput-object v2, Lcom/iptv/tvplayer/YspProxy;->cachedM3u8:Ljava/lang/String;

    const-wide/16 v2, 0x0

    .line 651
    sput-wide v2, Lcom/iptv/tvplayer/YspProxy;->cachedTs:J

    .line 652
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 653
    :try_start_2
    sget-object v1, Lcom/iptv/tvplayer/YspProxy;->sid:Ljava/lang/String;

    sget-object v2, Lcom/iptv/tvplayer/YspProxy;->pid:Ljava/lang/String;

    sget-object v3, Lcom/iptv/tvplayer/YspProxy;->defn:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lcom/iptv/tvplayer/YspSource;->freshUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 654
    invoke-static {v1}, Lcom/iptv/tvplayer/YspSource;->fetchText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 655
    const-string v3, "#EXTM3U"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 658
    const-class v3, Lcom/iptv/tvplayer/YspProxy;

    monitor-enter v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 659
    :try_start_3
    sput-object v1, Lcom/iptv/tvplayer/YspProxy;->curUrl:Ljava/lang/String;

    .line 660
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sput-wide v4, Lcom/iptv/tvplayer/YspProxy;->curUrlAt:J

    const/4 v4, 0x1

    .line 661
    sput-boolean v4, Lcom/iptv/tvplayer/YspProxy;->currentUrlUsable:Z

    .line 662
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 663
    :try_start_4
    invoke-static {v2, v1}, Lcom/iptv/tvplayer/YspProxy;->rewrite(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    return-object v1

    :catchall_0
    move-exception v1

    .line 662
    :try_start_5
    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v1

    .line 656
    :cond_0
    new-instance v1, Ljava/io/IOException;

    const-string v2, "\u91cd\u7b7e\u540e\u4e0a\u6e38\u8fd4\u56de\u7684\u4e0d\u662f m3u8"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_1
    move-exception v2

    .line 652
    :try_start_7
    monitor-exit v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :try_start_8
    throw v2

    :catchall_2
    move-exception v1

    .line 664
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    throw v1
.end method

.method private static buildPlaylistOnce()Ljava/lang/String;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 362
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 364
    const-class v2, Lcom/iptv/tvplayer/YspProxy;

    monitor-enter v2

    .line 365
    :try_start_0
    sget-object v3, Lcom/iptv/tvplayer/YspProxy;->curUrl:Ljava/lang/String;

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    sget-wide v5, Lcom/iptv/tvplayer/YspProxy;->curUrlAt:J

    sub-long v5, v0, v5

    const-wide/32 v7, 0x1b7740

    cmp-long v9, v5, v7

    if-gez v9, :cond_0

    sget-boolean v5, Lcom/iptv/tvplayer/YspProxy;->currentUrlUsable:Z

    if-eqz v5, :cond_0

    goto :goto_0

    :cond_0
    move-object v3, v4

    .line 370
    :goto_0
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    const/4 v2, 0x0

    if-eqz v3, :cond_2

    .line 374
    :try_start_1
    invoke-static {v3}, Lcom/iptv/tvplayer/YspSource;->fetchText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 375
    const-string v6, "#EXTM3U"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    if-nez v6, :cond_1

    goto :goto_1

    :cond_1
    move-object v4, v5

    goto :goto_1

    :catch_0
    move-exception v5

    .line 379
    const-string v6, "PLAY"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u76f4\u8fde\u8f6c\u53d1 \u590d\u7528\u5730\u5740\u5931\u6548\uff0c\u91cd\u65b0\u7b7e\u540d\uff1a"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    sput-boolean v2, Lcom/iptv/tvplayer/YspProxy;->currentUrlUsable:Z

    :cond_2
    :goto_1
    const/4 v5, 0x1

    const-wide/16 v6, 0x0

    if-nez v4, :cond_8

    .line 389
    const-class v8, Lcom/iptv/tvplayer/YspProxy;

    monitor-enter v8

    .line 390
    :try_start_2
    sget-wide v3, Lcom/iptv/tvplayer/YspProxy;->lastSignAt:J

    cmp-long v9, v3, v6

    if-eqz v9, :cond_3

    sub-long v9, v0, v3

    const-wide/32 v11, 0x2710

    cmp-long v13, v9, v11

    if-gez v13, :cond_3

    sub-long v3, v0, v3

    sub-long/2addr v11, v3

    goto :goto_2

    .line 393
    :cond_3
    sput-wide v0, Lcom/iptv/tvplayer/YspProxy;->lastSignAt:J

    move-wide v11, v6

    .line 395
    :goto_2
    monitor-exit v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    cmp-long v3, v11, v6

    if-lez v3, :cond_6

    .line 399
    const-class v3, Lcom/iptv/tvplayer/YspProxy;

    monitor-enter v3

    .line 400
    :try_start_3
    sget-object v0, Lcom/iptv/tvplayer/YspProxy;->cachedM3u8:Ljava/lang/String;

    .line 401
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v0, :cond_4

    .line 403
    const-string v1, "PLAY"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u7b7e\u540d\u8282\u6d41\u4e2d\uff0c\u5148\u8fd4\u56de\u65e7\u6e05\u5355\uff08\u8fd8\u9700 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "ms \u624d\u80fd\u91cd\u7b7e\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 407
    :cond_4
    const-string v0, "PLAY"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u7b7e\u540d\u8282\u6d41\uff0c\u7b49 "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "ms \u518d\u7b7e"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, 0xbb8

    cmp-long v3, v11, v0

    if-gtz v3, :cond_5

    .line 415
    :try_start_4
    invoke-static {v11, v12}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_1

    .line 418
    :catch_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 419
    const-class v3, Lcom/iptv/tvplayer/YspProxy;

    monitor-enter v3

    .line 420
    :try_start_5
    sput-wide v0, Lcom/iptv/tvplayer/YspProxy;->lastSignAt:J

    .line 421
    monitor-exit v3

    goto :goto_3

    :catchall_0
    move-exception v0

    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw v0

    .line 412
    :cond_5
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u7b7e\u540d\u8282\u6d41 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-wide/16 v2, 0x3e8

    div-long/2addr v11, v2

    invoke-virtual {v1, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " \u79d2"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_1
    move-exception v0

    .line 401
    :try_start_6
    monitor-exit v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw v0

    .line 423
    :cond_6
    :goto_3
    sget-object v3, Lcom/iptv/tvplayer/YspProxy;->sid:Ljava/lang/String;

    sget-object v4, Lcom/iptv/tvplayer/YspProxy;->pid:Ljava/lang/String;

    sget-object v8, Lcom/iptv/tvplayer/YspProxy;->defn:Ljava/lang/String;

    invoke-static {v3, v4, v8}, Lcom/iptv/tvplayer/YspSource;->freshUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 424
    invoke-static {v3}, Lcom/iptv/tvplayer/YspSource;->fetchText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_7

    .line 425
    const-string v8, "#EXTM3U"

    invoke-virtual {v4, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 428
    const-class v8, Lcom/iptv/tvplayer/YspProxy;

    monitor-enter v8

    .line 429
    :try_start_7
    sput-object v3, Lcom/iptv/tvplayer/YspProxy;->curUrl:Ljava/lang/String;

    .line 430
    sput-wide v0, Lcom/iptv/tvplayer/YspProxy;->curUrlAt:J

    .line 431
    sput-boolean v5, Lcom/iptv/tvplayer/YspProxy;->currentUrlUsable:Z

    .line 432
    monitor-exit v8

    goto :goto_4

    :catchall_2
    move-exception v0

    monitor-exit v8
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    throw v0

    .line 426
    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u4e0a\u6e38\u8fd4\u56de\u7684\u4e0d\u662f m3u8"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_3
    move-exception v0

    .line 395
    :try_start_8
    monitor-exit v8
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    throw v0

    .line 435
    :cond_8
    :goto_4
    invoke-static {v4, v3}, Lcom/iptv/tvplayer/YspProxy;->rewrite(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 436
    invoke-static {v4}, Lcom/iptv/tvplayer/YspProxy;->parseSeq(Ljava/lang/String;)I

    move-result v4

    .line 437
    const-class v8, Lcom/iptv/tvplayer/YspProxy;

    monitor-enter v8

    .line 438
    :try_start_9
    sput-object v3, Lcom/iptv/tvplayer/YspProxy;->cachedM3u8:Ljava/lang/String;

    .line 439
    sput-wide v0, Lcom/iptv/tvplayer/YspProxy;->cachedTs:J

    .line 440
    sget-object v9, Lcom/iptv/tvplayer/YspProxy;->lastGood:Ljava/lang/String;

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_9

    .line 441
    sput-object v3, Lcom/iptv/tvplayer/YspProxy;->lastGood:Ljava/lang/String;

    .line 442
    sput-wide v0, Lcom/iptv/tvplayer/YspProxy;->lastAdvanceAt:J

    :cond_9
    if-ltz v4, :cond_a

    .line 444
    sget v9, Lcom/iptv/tvplayer/YspProxy;->lastSeq:I

    if-eq v4, v9, :cond_a

    .line 445
    sput v4, Lcom/iptv/tvplayer/YspProxy;->lastSeq:I

    .line 446
    sput-wide v0, Lcom/iptv/tvplayer/YspProxy;->lastAdvanceAt:J

    .line 448
    :cond_a
    sput v2, Lcom/iptv/tvplayer/YspProxy;->failStreak:I

    .line 449
    sput-wide v6, Lcom/iptv/tvplayer/YspProxy;->blockUntil:J

    .line 450
    monitor-exit v8
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 451
    sget v0, Lcom/iptv/tvplayer/YspProxy;->proxySeq:I

    add-int/2addr v0, v5

    sput v0, Lcom/iptv/tvplayer/YspProxy;->proxySeq:I

    .line 452
    const-string v0, "PLAY"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u76f4\u8fde\u8f6c\u53d1 \u6e05\u5355 #"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Lcom/iptv/tvplayer/YspProxy;->proxySeq:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u5b57\u8282  seq="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    :catchall_4
    move-exception v0

    .line 450
    :try_start_a
    monitor-exit v8
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    throw v0

    :catchall_5
    move-exception v0

    .line 370
    :try_start_b
    monitor-exit v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    throw v0
.end method

.method private static handle(Ljava/net/Socket;)V
    .locals 5

    .line 242
    const-string v0, "PLAY"

    const/16 v1, 0x3a98

    :try_start_0
    invoke-virtual {p0, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 243
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 244
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    .line 246
    invoke-virtual {p0}, Ljava/net/Socket;->close()V

    return-void

    .line 251
    :cond_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 252
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 256
    :cond_1
    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 257
    array-length v2, v1

    const/4 v3, 0x1

    if-le v2, v3, :cond_2

    aget-object v1, v1, v3

    goto :goto_0

    :cond_2
    const-string v1, "/"

    .line 258
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8f6c\u53d1\u8bf7\u6c42 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x5a

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    const-string v2, "/live.m3u8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 260
    invoke-static {p0}, Lcom/iptv/tvplayer/YspProxy;->servePlaylist(Ljava/net/Socket;)V

    goto :goto_1

    .line 261
    :cond_3
    const-string v2, "/seg"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 262
    invoke-static {p0, v1}, Lcom/iptv/tvplayer/YspProxy;->serveSegment(Ljava/net/Socket;Ljava/lang/String;)V

    goto :goto_1

    .line 264
    :cond_4
    const-string v1, "not found"

    const-string v2, "text/plain"

    const/16 v3, 0x194

    invoke-static {p0, v3, v1, v2}, Lcom/iptv/tvplayer/YspProxy;->writeText(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 267
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u8f6c\u53d1\u5904\u7406\u5f02\u5e38\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    :try_start_1
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :goto_1
    return-void
.end method

.method private static hexLen(I)[B
    .locals 1

    .line 668
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\r\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0
.end method

.method private static matchByFileName(Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 612
    invoke-static {p0}, Lcom/iptv/tvplayer/YspProxy;->tail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x3f

    .line 613
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    if-ltz v1, :cond_0

    .line 615
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    const/4 v1, 0x0

    .line 619
    :try_start_0
    invoke-static {}, Lcom/iptv/tvplayer/YspProxy;->buildPlaylistForce()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 624
    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_4

    aget-object v6, v3, v5

    .line 625
    const-string v7, "/seg?u="

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    if-gez v7, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v7, v7, 0x7

    .line 630
    :try_start_1
    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    const-string v7, "UTF-8"

    invoke-static {v6, v7}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 631
    invoke-static {v6}, Lcom/iptv/tvplayer/YspProxy;->tail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 632
    invoke-virtual {v7, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-ltz v8, :cond_2

    .line 634
    invoke-virtual {v7, v2, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 636
    :cond_2
    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v7, :cond_3

    return-object v6

    :catchall_0
    :cond_3
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    return-object v1

    :catch_0
    move-exception p0

    .line 621
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u91cd\u7b7e\u6e05\u5355\u5931\u8d25\uff1a"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "PLAY"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method private static noteFailure()V
    .locals 5

    .line 317
    sget v0, Lcom/iptv/tvplayer/YspProxy;->failStreak:I

    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x4

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    sput v0, Lcom/iptv/tvplayer/YspProxy;->failStreak:I

    const-wide/16 v1, 0x1

    add-int/lit8 v0, v0, -0x1

    shl-long v0, v1, v0

    const-wide/32 v2, 0x2710

    mul-long v0, v0, v2

    const-wide/32 v2, 0x493e0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    move-wide v0, v2

    .line 322
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    add-long/2addr v2, v0

    sput-wide v2, Lcom/iptv/tvplayer/YspProxy;->blockUntil:J

    .line 323
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u76f4\u8fde\u8f6c\u53d1 \u5931\u8d25 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v3, Lcom/iptv/tvplayer/YspProxy;->failStreak:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u6b21\uff0c\u9000\u907f "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v3, 0x3e8

    div-long/2addr v0, v3

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " \u79d2"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PLAY"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static openBoth(Ljava/lang/String;Z)Lokhttp3/Response;
    .locals 9

    const/4 v0, 0x2

    .line 584
    new-array v1, v0, [Z

    fill-array-data v1, :array_0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v4, v2

    :goto_0
    const-string v5, "PLAY"

    if-ge v3, v0, :cond_2

    aget-boolean v4, v1, v3

    .line 586
    :try_start_0
    invoke-static {p0, v4}, Lcom/iptv/tvplayer/YspSource;->openStream(Ljava/lang/String;Z)Lokhttp3/Response;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v6

    if-eqz p1, :cond_1

    .line 590
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u5206\u7247 "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v4, :cond_0

    const-string v4, "IPv6"

    goto :goto_1

    :cond_0
    const-string v4, "IPv4"

    :goto_1
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u5931\u8d25\uff1a"

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    add-int/lit8 v3, v3, 0x1

    move-object v4, v6

    goto :goto_0

    :cond_2
    if-eqz v4, :cond_3

    .line 595
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u5206\u7247\u4e24\u65cf\u90fd\u5931\u8d25\uff1a"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " u="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 596
    invoke-static {p0}, Lcom/iptv/tvplayer/YspProxy;->tail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 595
    invoke-static {v5, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-object v2

    nop

    :array_0
    .array-data 1
        0x0t
        0x1t
    .end array-data
.end method

.method private static parseSeq(Ljava/lang/String;)I
    .locals 3

    .line 488
    const-string v0, "#EXT-X-MEDIA-SEQUENCE:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-gez v0, :cond_0

    return v1

    :cond_0
    add-int/lit8 v0, v0, 0x16

    const/16 v2, 0xa

    .line 494
    :try_start_0
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    if-le v2, v0, :cond_1

    .line 495
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 496
    const-string v0, "\r"

    const-string v2, ""

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v1
.end method

.method static pin(Ljava/lang/String;)V
    .locals 3

    .line 124
    const-class v0, Lcom/iptv/tvplayer/YspProxy;

    monitor-enter v0

    .line 125
    :try_start_0
    sput-object p0, Lcom/iptv/tvplayer/YspProxy;->curUrl:Ljava/lang/String;

    .line 126
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sput-wide v1, Lcom/iptv/tvplayer/YspProxy;->curUrlAt:J

    const/4 p0, 0x1

    .line 127
    sput-boolean p0, Lcom/iptv/tvplayer/YspProxy;->currentUrlUsable:Z

    .line 128
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method static precheck()Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    const-class v0, Lcom/iptv/tvplayer/YspProxy;

    monitor-enter v0

    .line 157
    :try_start_0
    sget-object v1, Lcom/iptv/tvplayer/YspProxy;->server:Ljava/net/ServerSocket;

    const/4 v2, 0x0

    if-eqz v1, :cond_b

    sget v1, Lcom/iptv/tvplayer/YspProxy;->port:I

    if-gtz v1, :cond_0

    goto/16 :goto_4

    .line 161
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 162
    invoke-static {}, Lcom/iptv/tvplayer/YspProxy;->buildPlaylist()Ljava/lang/String;

    move-result-object v0

    .line 164
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x0

    if-ge v3, v1, :cond_2

    aget-object v5, v0, v3

    .line 165
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 166
    const-string v6, "http://127.0.0.1:"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    move-object v5, v4

    :goto_1
    if-nez v5, :cond_3

    return v2

    .line 176
    :cond_3
    :try_start_1
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v1, 0x1770

    .line 177
    :try_start_2
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x2ee0

    .line 178
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 179
    const-string v1, "User-Agent"

    const-string v3, "qqlive"

    invoke-virtual {v0, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    const-string v1, "Range"

    const-string v3, "bytes=0-131071"

    invoke-virtual {v0, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v3, 0xc8

    if-eq v1, v3, :cond_5

    const/16 v3, 0xce

    if-eq v1, v3, :cond_5

    .line 183
    const-string v3, "PLAY"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u81ea\u6709\u6e90\u81ea\u68c0\uff1a\u9996\u7247 HTTP "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_4

    .line 201
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_4
    return v2

    .line 186
    :cond_5
    :try_start_3
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    const/16 v3, 0x1000

    .line 187
    new-array v3, v3, [B

    .line 188
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v3

    .line 189
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    if-gtz v3, :cond_7

    .line 191
    const-string v1, "PLAY"

    const-string v3, "\u81ea\u6709\u6e90\u81ea\u68c0\uff1a\u9996\u7247\u6ca1\u6570\u636e"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v0, :cond_6

    .line 201
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_6
    return v2

    .line 194
    :cond_7
    :try_start_4
    const-string v1, "PLAY"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u81ea\u6709\u6e90\u81ea\u68c0\u901a\u8fc7\uff1a\u9996\u7247\u8bfb\u5230 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u5b57\u8282"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v0, :cond_8

    .line 201
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_8
    const/4 v0, 0x1

    return v0

    :catchall_0
    move-exception v1

    move-object v4, v0

    goto :goto_3

    :catch_0
    move-exception v1

    move-object v4, v0

    goto :goto_2

    :catchall_1
    move-exception v1

    goto :goto_3

    :catch_1
    move-exception v1

    .line 197
    :goto_2
    :try_start_5
    const-string v0, "PLAY"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u81ea\u6709\u6e90\u81ea\u68c0\u5931\u8d25\uff1a"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz v4, :cond_9

    .line 201
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_9
    return v2

    :goto_3
    if-eqz v4, :cond_a

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 203
    :cond_a
    throw v1

    .line 158
    :cond_b
    :goto_4
    :try_start_6
    monitor-exit v0

    return v2

    :catchall_2
    move-exception v1

    .line 161
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw v1
.end method

.method static reuse(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const-string v0, "http://127.0.0.1:"

    .line 211
    const-class v1, Lcom/iptv/tvplayer/YspProxy;

    monitor-enter v1

    .line 212
    :try_start_0
    sget-object v2, Lcom/iptv/tvplayer/YspProxy;->server:Ljava/net/ServerSocket;

    if-eqz v2, :cond_0

    sget-object v2, Lcom/iptv/tvplayer/YspProxy;->boundSpec:Ljava/lang/String;

    if-eqz v2, :cond_0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/iptv/tvplayer/YspProxy;->lastGood:Ljava/lang/String;

    if-eqz p0, :cond_0

    .line 213
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lcom/iptv/tvplayer/YspProxy;->lastAdvanceAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x7530

    cmp-long p0, v2, v4

    if-gez p0, :cond_0

    .line 214
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v0, Lcom/iptv/tvplayer/YspProxy;->port:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/live.m3u8"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    monitor-exit v1

    return-object p0

    .line 216
    :cond_0
    monitor-exit v1

    const/4 p0, 0x0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static rewrite(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 458
    invoke-static {p1}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p1

    .line 459
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit16 v1, v1, 0x100

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 460
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 461
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 462
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    .line 465
    :cond_0
    const-string v4, "#"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const/16 v5, 0xa

    if-eqz v4, :cond_1

    .line 466
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 471
    :cond_1
    :try_start_0
    invoke-virtual {p1, v3}, Ljava/net/URI;->resolve(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v4

    invoke-virtual {v4}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 477
    :catchall_0
    :try_start_1
    const-string v4, "UTF-8"

    invoke-static {v3, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_0

    .line 481
    :catch_0
    const-string v4, "http://127.0.0.1:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Lcom/iptv/tvplayer/YspProxy;->port:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "/seg?u="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 482
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 484
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static servePlaylist(Ljava/net/Socket;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 278
    const-class v0, Lcom/iptv/tvplayer/YspProxy;

    monitor-enter v0

    .line 279
    :try_start_0
    sget-object v1, Lcom/iptv/tvplayer/YspProxy;->lastGood:Ljava/lang/String;

    .line 280
    sget-wide v2, Lcom/iptv/tvplayer/YspProxy;->lastAdvanceAt:J

    .line 281
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v0, 0xc8

    if-eqz v1, :cond_1

    .line 282
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lcom/iptv/tvplayer/YspProxy;->blockUntil:J

    cmp-long v8, v4, v6

    if-gez v8, :cond_1

    .line 284
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    const-wide/32 v2, 0x2710

    cmp-long v6, v4, v2

    if-lez v6, :cond_0

    .line 286
    const-string v0, "PLAY"

    const-string v1, "\u76f4\u8fde\u8f6c\u53d1 \u6e05\u5355 30 \u79d2\u6ca1\u63a8\u8fdb\uff0c\u4ea4\u8fd8\u7ed9\u4e0a\u5c42\u56de\u843d"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    const-string v0, "stalled"

    const-string v1, "text/plain"

    const/16 v2, 0x1f7

    invoke-static {p0, v2, v0, v1}, Lcom/iptv/tvplayer/YspProxy;->writeText(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 290
    :cond_0
    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    const-string v2, "application/vnd.apple.mpegurl"

    invoke-static {p0, v0, v1, v2}, Lcom/iptv/tvplayer/YspProxy;->writeData(Ljava/net/Socket;I[BLjava/lang/String;)V

    return-void

    .line 294
    :cond_1
    :try_start_1
    invoke-static {}, Lcom/iptv/tvplayer/YspProxy;->buildPlaylist()Ljava/lang/String;

    move-result-object v1

    .line 295
    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    const-string v2, "application/vnd.apple.mpegurl"

    invoke-static {p0, v0, v1, v2}, Lcom/iptv/tvplayer/YspProxy;->writeData(Ljava/net/Socket;I[BLjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 297
    const-string v2, "PLAY"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u76f4\u8fde\u8f6c\u53d1\u53d6\u6e05\u5355\u5931\u8d25\uff1a"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    invoke-static {}, Lcom/iptv/tvplayer/YspProxy;->noteFailure()V

    .line 300
    const-class v1, Lcom/iptv/tvplayer/YspProxy;

    monitor-enter v1

    .line 301
    :try_start_2
    sget-object v2, Lcom/iptv/tvplayer/YspProxy;->lastGood:Ljava/lang/String;

    .line 302
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v2, :cond_2

    .line 304
    const-string v1, "UTF-8"

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    const-string v2, "application/vnd.apple.mpegurl"

    invoke-static {p0, v0, v1, v2}, Lcom/iptv/tvplayer/YspProxy;->writeData(Ljava/net/Socket;I[BLjava/lang/String;)V

    return-void

    .line 307
    :cond_2
    const-string v0, "upstream fail"

    const-string v1, "text/plain"

    const/16 v2, 0x1f6

    invoke-static {p0, v2, v0, v1}, Lcom/iptv/tvplayer/YspProxy;->writeText(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void

    :catchall_1
    move-exception p0

    .line 302
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0

    :catchall_2
    move-exception p0

    .line 281
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw p0
.end method

.method private static serveSegment(Ljava/net/Socket;Ljava/lang/String;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "\u5206\u7247\u5f00\u6d41 "

    .line 507
    const-string v1, "?u="

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_0

    .line 509
    const-string p1, "no url"

    const-string v0, "text/plain"

    const/16 v1, 0x190

    invoke-static {p0, v1, p1, v0}, Lcom/iptv/tvplayer/YspProxy;->writeText(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x3

    .line 512
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "UTF-8"

    invoke-static {p1, v1}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 514
    sget-object v1, Lcom/iptv/tvplayer/YspProxy;->SEG:Ljava/util/LinkedHashMap;

    monitor-enter v1

    .line 515
    :try_start_0
    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 516
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-eqz v2, :cond_1

    const/16 p1, 0xc8

    .line 518
    const-string v0, "video/mp2t"

    invoke-static {p0, p1, v2, v0}, Lcom/iptv/tvplayer/YspProxy;->writeData(Ljava/net/Socket;I[BLjava/lang/String;)V

    return-void

    :cond_1
    const/4 v1, 0x0

    .line 521
    invoke-static {p1, v1}, Lcom/iptv/tvplayer/YspProxy;->openBoth(Ljava/lang/String;Z)Lokhttp3/Response;

    move-result-object v2

    if-nez v2, :cond_2

    .line 526
    const-string v3, "PLAY"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u5206\u7247 403/\u5931\u8d25\uff0c\u91cd\u7b7e\u540e\u6362\u65b0\u5730\u5740\u53d6\uff1a"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/iptv/tvplayer/YspProxy;->tail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 527
    invoke-static {p1}, Lcom/iptv/tvplayer/YspProxy;->matchByFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 528
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 529
    invoke-static {v3, v1}, Lcom/iptv/tvplayer/YspProxy;->openBoth(Ljava/lang/String;Z)Lokhttp3/Response;

    move-result-object v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    move-object v3, p1

    :goto_0
    if-eqz v2, :cond_7

    .line 542
    :try_start_1
    const-string v4, "PLAY"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lokhttp3/Response;->code()I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u957f\u5ea6="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->contentLength()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 543
    invoke-virtual {p0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 544
    const-string v4, "HTTP/1.1 200 OK\r\nContent-Type: video/mp2t\r\nTransfer-Encoding: chunked\r\nAccess-Control-Allow-Origin: *\r\nConnection: close\r\n\r\n"

    const-string v5, "UTF-8"

    .line 546
    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    .line 544
    invoke-virtual {v0, v4}, Ljava/io/OutputStream;->write([B)V

    .line 547
    invoke-virtual {v2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v4

    invoke-virtual {v4}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v4

    const/16 v5, 0x4000

    .line 548
    new-array v5, v5, [B

    .line 549
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 551
    :cond_3
    :goto_1
    invoke-virtual {v4, v5}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-lez v7, :cond_4

    .line 552
    invoke-static {v7}, Lcom/iptv/tvplayer/YspProxy;->hexLen(I)[B

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/io/OutputStream;->write([B)V

    .line 553
    invoke-virtual {v0, v5, v1, v7}, Ljava/io/OutputStream;->write([BII)V

    .line 554
    const-string v8, "\r\n"

    const-string v9, "UTF-8"

    invoke-virtual {v8, v9}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/io/OutputStream;->write([B)V

    .line 555
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 556
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v8

    const/high16 v9, 0x600000

    if-ge v8, v9, :cond_3

    .line 557
    invoke-virtual {v6, v5, v1, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 560
    :cond_4
    const-string v1, "0\r\n\r\n"

    const-string v4, "UTF-8"

    invoke-virtual {v1, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 561
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 562
    invoke-virtual {p0}, Ljava/net/Socket;->close()V

    .line 563
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    if-lez v0, :cond_6

    .line 564
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 565
    sget-object v1, Lcom/iptv/tvplayer/YspProxy;->SEG:Ljava/util/LinkedHashMap;

    monitor-enter v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 566
    :try_start_2
    invoke-virtual {v1, p1, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 567
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 568
    invoke-virtual {v1, v3, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 570
    :cond_5
    monitor-exit v1

    goto :goto_2

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 573
    :cond_6
    :goto_2
    invoke-virtual {v2}, Lokhttp3/Response;->close()V

    .line 575
    :try_start_4
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    return-void

    :catchall_2
    move-exception p1

    .line 573
    invoke-virtual {v2}, Lokhttp3/Response;->close()V

    .line 575
    :try_start_5
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 578
    :catchall_3
    throw p1

    .line 536
    :cond_7
    const-string p0, "PLAY"

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5206\u7247\u91cd\u7b7e\u540e\u4ecd\u53d6\u4e0d\u5230\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/iptv/tvplayer/YspProxy;->tail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 537
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u5206\u7247\u6253\u4e0d\u5f00\uff08\u91cd\u7b7e\u540e\u4ecd\u662f 403\uff09"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_4
    move-exception p0

    .line 516
    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    throw p0
.end method

.method static setChannel(Ljava/lang/String;)V
    .locals 6

    .line 92
    const-string v0, "//"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x2

    if-ltz v0, :cond_0

    add-int/2addr v0, v1

    .line 93
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p0

    :goto_0
    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 94
    array-length v2, v0

    const/4 v3, 0x0

    if-lez v2, :cond_1

    aget-object v2, v0, v3

    goto :goto_1

    :cond_1
    const-string v2, ""

    :goto_1
    sput-object v2, Lcom/iptv/tvplayer/YspProxy;->sid:Ljava/lang/String;

    .line 95
    array-length v2, v0

    const/4 v4, 0x1

    if-le v2, v4, :cond_2

    aget-object v2, v0, v4

    goto :goto_2

    :cond_2
    const-string v2, ""

    :goto_2
    sput-object v2, Lcom/iptv/tvplayer/YspProxy;->pid:Ljava/lang/String;

    .line 96
    array-length v2, v0

    if-le v2, v1, :cond_3

    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    aget-object v0, v0, v1

    goto :goto_3

    :cond_3
    const-string v0, "fhd"

    :goto_3
    sput-object v0, Lcom/iptv/tvplayer/YspProxy;->defn:Ljava/lang/String;

    .line 97
    sput-object p0, Lcom/iptv/tvplayer/YspProxy;->boundSpec:Ljava/lang/String;

    .line 98
    const-string v0, "PLAY"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u8f6c\u53d1\u5c42\u6362\u53f0 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    const-class p0, Lcom/iptv/tvplayer/YspProxy;

    monitor-enter p0

    const/4 v0, 0x0

    .line 100
    :try_start_0
    sput-object v0, Lcom/iptv/tvplayer/YspProxy;->cachedM3u8:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 101
    sput-wide v1, Lcom/iptv/tvplayer/YspProxy;->cachedTs:J

    .line 102
    sput-object v0, Lcom/iptv/tvplayer/YspProxy;->lastGood:Ljava/lang/String;

    const/4 v4, -0x1

    .line 105
    sput v4, Lcom/iptv/tvplayer/YspProxy;->lastSeq:I

    .line 106
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sput-wide v4, Lcom/iptv/tvplayer/YspProxy;->lastAdvanceAt:J

    .line 107
    sput-object v0, Lcom/iptv/tvplayer/YspProxy;->curUrl:Ljava/lang/String;

    .line 108
    sput-wide v1, Lcom/iptv/tvplayer/YspProxy;->curUrlAt:J

    .line 109
    sput-boolean v3, Lcom/iptv/tvplayer/YspProxy;->currentUrlUsable:Z

    .line 110
    sget-object v0, Lcom/iptv/tvplayer/YspProxy;->SEG:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 111
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method static declared-synchronized start()Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "http://127.0.0.1:"

    const-class v1, Lcom/iptv/tvplayer/YspProxy;

    monitor-enter v1

    .line 75
    :try_start_0
    sget-object v2, Lcom/iptv/tvplayer/YspProxy;->server:Ljava/net/ServerSocket;

    if-nez v2, :cond_0

    .line 76
    new-instance v2, Ljava/net/ServerSocket;

    const-string v3, "127.0.0.1"

    invoke-static {v3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    invoke-direct {v2, v4, v5, v3}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V

    sput-object v2, Lcom/iptv/tvplayer/YspProxy;->server:Ljava/net/ServerSocket;

    .line 77
    invoke-virtual {v2}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v2

    sput v2, Lcom/iptv/tvplayer/YspProxy;->port:I

    .line 78
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/iptv/tvplayer/YspProxy$2;

    invoke-direct {v3}, Lcom/iptv/tvplayer/YspProxy$2;-><init>()V

    const-string v4, "ysp-proxy"

    invoke-direct {v2, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v3, 0x1

    .line 84
    invoke-virtual {v2, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 85
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 87
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v0, Lcom/iptv/tvplayer/YspProxy;->port:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/live.m3u8"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private static tail(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2f

    .line 602
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 603
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 604
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x6e

    if-le v0, v1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method static waitNeeded()J
    .locals 9

    .line 133
    const-class v0, Lcom/iptv/tvplayer/YspProxy;

    monitor-enter v0

    .line 135
    :try_start_0
    sget-wide v1, Lcom/iptv/tvplayer/YspProxy;->lastSignAt:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    .line 136
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v5, Lcom/iptv/tvplayer/YspProxy;->lastSignAt:J

    sub-long/2addr v1, v5

    const-wide/32 v5, 0x2710

    sub-long/2addr v5, v1

    cmp-long v1, v5, v3

    if-lez v1, :cond_0

    goto :goto_0

    :cond_0
    move-wide v5, v3

    .line 141
    :goto_0
    sget-wide v1, Lcom/iptv/tvplayer/YspProxy;->blockUntil:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v1, v7

    cmp-long v7, v1, v5

    if-lez v7, :cond_1

    move-wide v5, v1

    :cond_1
    cmp-long v1, v5, v3

    if-lez v1, :cond_2

    move-wide v3, v5

    .line 145
    :cond_2
    monitor-exit v0

    return-wide v3

    :catchall_0
    move-exception v1

    .line 146
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method static warmup()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    invoke-static {}, Lcom/iptv/tvplayer/YspProxy;->buildPlaylist()Ljava/lang/String;

    return-void
.end method

.method private static writeData(Ljava/net/Socket;I[BLjava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 676
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HTTP/1.1 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 677
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " OK\r\nContent-Type: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 678
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\r\nContent-Length: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 679
    array-length p1, p2

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\r\nAccess-Control-Allow-Origin: *\r\nConnection: close\r\n\r\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 682
    invoke-virtual {p0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    .line 683
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "UTF-8"

    invoke-virtual {p3, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/io/OutputStream;->write([B)V

    .line 684
    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    .line 685
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 686
    invoke-virtual {p0}, Ljava/net/Socket;->close()V

    return-void
.end method

.method private static writeText(Ljava/net/Socket;ILjava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 672
    const-string v0, "UTF-8"

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p0, p1, p2, p3}, Lcom/iptv/tvplayer/YspProxy;->writeData(Ljava/net/Socket;I[BLjava/lang/String;)V

    return-void
.end method
