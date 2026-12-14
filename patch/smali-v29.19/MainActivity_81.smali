.class Lcom/iptv/tvplayer/MainActivity$81;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/iptv/tvplayer/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/iptv/tvplayer/MainActivity;


# direct methods
.method constructor <init>(Lcom/iptv/tvplayer/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 6786
    iput-object p1, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 6789
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetcurrent(Lcom/iptv/tvplayer/MainActivity;)Lcom/iptv/tvplayer/Channel;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 6793
    :cond_0
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetfirstFrameShown(Lcom/iptv/tvplayer/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_watch
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-direct {v0}, Lcom/iptv/tvplayer/MainActivity;->stallNow()Z

    move-result v0

    if-eqz v0, :resched

    goto :cond_1

    .line 6798
    :cond_1
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetmanualPick(Lcom/iptv/tvplayer/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_auto

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgettimeoutTries(Lcom/iptv/tvplayer/MainActivity;)I

    move-result v3

    const/4 v4, 0x2

    if-lt v3, v4, :manual_stop

    add-int/lit8 v3, v3, 0x1

    invoke-static {v0, v3}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fputtimeoutTries(Lcom/iptv/tvplayer/MainActivity;I)V

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetsrcIndex(Lcom/iptv/tvplayer/MainActivity;)I

    move-result v3

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetsrcList(Lcom/iptv/tvplayer/MainActivity;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :manual_stop

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/iptv/tvplayer/Channel;

    const/4 v4, 0x1

    invoke-static {v0, v3, v4}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$mplay(Lcom/iptv/tvplayer/MainActivity;Lcom/iptv/tvplayer/Channel;Z)V

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    const/4 v3, 0x1

    invoke-static {v0, v3}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fputmanualPick(Lcom/iptv/tvplayer/MainActivity;Z)V

    return-void

    :manual_stop
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    const-string v3, "\u5f53\u524d\u7ebf\u8def\u64ad\u4e0d\u4e86\uff0c\u8bf7\u5728\u83dc\u5355\u91cc\u624b\u52a8\u6362\u7ebf\u8def"

    invoke-static {v0, v3}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$mshowHint(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V

    return-void

    :cond_auto
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetuseOfficial(Lcom/iptv/tvplayer/MainActivity;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    .line 6799
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    const-string v3, "\u8d85\u65f6\u6ca1\u753b\u9762"

    invoke-static {v0, v3}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$mtryAltOfficialPage(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 6802
    :cond_2
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0, v1}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fputuseOfficial(Lcom/iptv/tvplayer/MainActivity;Z)V

    .line 6803
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0, v2}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$mmarkWebFail(Lcom/iptv/tvplayer/MainActivity;Z)V

    .line 6804
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    const-string v1, "\u5b98\u7f51\u76f4\u64ad\u9875\u6ca1\u51fa\u753b\u9762\uff0c\u6362\u5230\u7ebf\u8def 1"

    invoke-static {v0, v1}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$mshowHint(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V

    .line 6805
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetcurrent(Lcom/iptv/tvplayer/MainActivity;)Lcom/iptv/tvplayer/Channel;

    move-result-object v1

    invoke-static {v0, v1, v2}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$mplay(Lcom/iptv/tvplayer/MainActivity;Lcom/iptv/tvplayer/Channel;Z)V

    return-void

    .line 6809
    :cond_3
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$mnextBestSource(Lcom/iptv/tvplayer/MainActivity;)I

    move-result v0

    if-gez v0, :cond_4

    .line 6810
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v3}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$maddProbeLines(Lcom/iptv/tvplayer/MainActivity;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 6811
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$mnextBestSource(Lcom/iptv/tvplayer/MainActivity;)I

    move-result v0

    :cond_4
    if-ltz v0, :cond_5

    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v3}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetsrcList(Lcom/iptv/tvplayer/MainActivity;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-le v3, v2, :single_line

    .line 6814
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v3}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgettimeoutTries(Lcom/iptv/tvplayer/MainActivity;)I

    move-result v4

    add-int/2addr v4, v2

    invoke-static {v3, v4}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fputtimeoutTries(Lcom/iptv/tvplayer/MainActivity;I)V

    .line 6815
    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v3}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetsrcList(Lcom/iptv/tvplayer/MainActivity;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/iptv/tvplayer/Channel;

    .line 6816
    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v4, v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fputsrcIndex(Lcom/iptv/tvplayer/MainActivity;I)V

    .line 6817
    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v4}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgettriedIdx(Lcom/iptv/tvplayer/MainActivity;)Ljava/util/Set;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 6819
    iget-object v4, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u8d85\u65f6\u6ca1\u51fa\u753b\u9762\uff0c\u6362\u4e0b\u4e00\u6761\u7ebf\u8def "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/2addr v0, v2

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetsrcList(Lcom/iptv/tvplayer/MainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$mshowHint(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V

    .line 6820
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0, v1}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fputretryCount(Lcom/iptv/tvplayer/MainActivity;I)V

    .line 6821
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0, v3, v2}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$mplay(Lcom/iptv/tvplayer/MainActivity;Lcom/iptv/tvplayer/Channel;Z)V

    return-void

    .line 6825
    :cond_5
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0, v1}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fputtimeoutTries(Lcom/iptv/tvplayer/MainActivity;I)V

    .line 6826
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetautoBackup(Lcom/iptv/tvplayer/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetusingBackup(Lcom/iptv/tvplayer/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetsrcBak(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetsrcBak(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    .line 6827
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    const-string v3, "\u8fd9\u4e2a\u53f0\u64ad\u4e0d\u4e86\uff0c\u81ea\u52a8\u6362\u5907\u7528\u6e90\u2026"

    invoke-static {v0, v3}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$mshowHint(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V

    .line 6828
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetcurrent(Lcom/iptv/tvplayer/MainActivity;)Lcom/iptv/tvplayer/Channel;

    move-result-object v3

    iget-object v3, v3, Lcom/iptv/tvplayer/Channel;->name:Ljava/lang/String;

    invoke-static {v0, v3}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fputpendingName(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V

    .line 6829
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0, v2}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fputusingBackup(Lcom/iptv/tvplayer/MainActivity;Z)V

    .line 6830
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0, v1}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fputretryCount(Lcom/iptv/tvplayer/MainActivity;I)V

    .line 6831
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetsrcMain(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v3}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetsrcBak(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v1, v3, v2}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$mloadPlaylist(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    .line 6833
    :cond_6
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetsrcList(Lcom/iptv/tvplayer/MainActivity;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-le v3, v2, :single_line

    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    const-string v1, "\u8d85\u65f6\u6ca1\u51fa\u753b\u9762\uff0c\u91cd\u8bd5\u5f53\u524d\u9891\u9053\u2026"

    invoke-static {v0, v1}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$mshowHint(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V

    .line 6834
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetcurrent(Lcom/iptv/tvplayer/MainActivity;)Lcom/iptv/tvplayer/Channel;

    move-result-object v1

    invoke-static {v0, v1, v2}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$mplay(Lcom/iptv/tvplayer/MainActivity;Lcom/iptv/tvplayer/Channel;Z)V

    :goto_0
    return-void

    :single_line
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    const-string v1, "\u8fd9\u4e2a\u53f0\u53ea\u6709\u4e00\u6761\u7ebf\u8def\uff0c\u6682\u65f6\u64ad\u4e0d\u4e86\uff0c\u5207\u53f0\u518d\u8bd5"

    invoke-static {v0, v1}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$mshowHint(Lcom/iptv/tvplayer/MainActivity;Ljava/lang/String;)V

    return-void

    :resched
    iget-object v0, p0, Lcom/iptv/tvplayer/MainActivity$81;->this$0:Lcom/iptv/tvplayer/MainActivity;

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgettimeoutSec(Lcom/iptv/tvplayer/MainActivity;)I

    move-result v3

    if-lez v3, :goto_0

    int-to-long v4, v3

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetui(Lcom/iptv/tvplayer/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    invoke-static {v0}, Lcom/iptv/tvplayer/MainActivity;->-$$Nest$fgetsrcTimeoutTask(Lcom/iptv/tvplayer/MainActivity;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v1, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
