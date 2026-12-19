.class public final Lcom/honeyspace/recents/OverviewEventHandler$screenOffReceiver$1;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/recents/OverviewEventHandler;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/OverviewEventSource;Lh8/n1;Lh8/g0;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/recents/data/DisplayInfo;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/recents/OverviewEventHandler;


# direct methods
.method public constructor <init>(Lcom/honeyspace/recents/OverviewEventHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/recents/OverviewEventHandler$screenOffReceiver$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    iget-object p1, p0, Lcom/honeyspace/recents/OverviewEventHandler$screenOffReceiver$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Receive broadcast intent: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/recents/OverviewEventHandler$screenOffReceiver$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p1}, Lcom/honeyspace/recents/OverviewEventHandler;->access$isOverviewResumeBeforeTurnedOff$p(Lcom/honeyspace/recents/OverviewEventHandler;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/honeyspace/recents/OverviewEventHandler$screenOffReceiver$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p1}, Lcom/honeyspace/recents/OverviewEventHandler;->access$startScreenTurningOff(Lcom/honeyspace/recents/OverviewEventHandler;)V

    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler$screenOffReceiver$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/honeyspace/recents/OverviewEventHandler;->access$setOverviewResumeBeforeTurnedOff$p(Lcom/honeyspace/recents/OverviewEventHandler;Z)V

    :cond_0
    return-void
.end method
