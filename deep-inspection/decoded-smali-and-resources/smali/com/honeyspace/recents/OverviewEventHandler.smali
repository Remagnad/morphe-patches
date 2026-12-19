.class public final Lcom/honeyspace/recents/OverviewEventHandler;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/recents/OverviewEventHandler$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final CLOSE_SYSTEM_WINDOWS_REASON_RECENTS:Ljava/lang/String; = "recentapps"

.field public static final Companion:Lcom/honeyspace/recents/OverviewEventHandler$Companion;

.field public static final PIP_INTENT_TO_RECENT:Ljava/lang/String; = "INTENT_EXTRA_PIP_TO_RECENT"


# instance fields
.field private final activityManager$delegate:Lmm/d;

.field private final appOps:Landroid/app/AppOpsManager;

.field private final context:Landroid/content/Context;

.field private currentActivity:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private final defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private displayDeviceType:I

.field private final displayInfo:Lcom/honeyspace/recents/data/DisplayInfo;

.field private final fgsNumber:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private fullscreenProgress:Lsf/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lsf/c;"
        }
    .end annotation
.end field

.field private final gestureEvent:Lh8/g0;

.field private final globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field private isOverviewResumeBeforeTurnedOff:Z

.field private isRecentsAnimationRunning:Z

.field private onRecentAnimationFinishCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final overviewCommand:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/OverviewEvent;",
            ">;"
        }
    .end annotation
.end field

.field private final overviewEventSource:Lcom/honeyspace/sdk/source/OverviewEventSource;

.field private requestFocus:Z

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final screenOffReceiver:Lcom/honeyspace/recents/OverviewEventHandler$screenOffReceiver$1;

.field private systemUiFlags:J

.field private final tag:Ljava/lang/String;

.field private final taskPosition:Lh8/n1;

.field private final topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/recents/OverviewEventHandler$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/recents/OverviewEventHandler$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/recents/OverviewEventHandler;->Companion:Lcom/honeyspace/recents/OverviewEventHandler$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/OverviewEventSource;Lh8/n1;Lh8/g0;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/recents/data/DisplayInfo;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;)V
    .locals 11
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    const-string v10, "context"

    invoke-static {p1, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "scope"

    invoke-static {p2, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "overviewEventSource"

    invoke-static {p3, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "taskPosition"

    invoke-static {p4, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "gestureEvent"

    invoke-static {v5, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "globalSettingsDataSource"

    invoke-static {v6, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "defaultDispatcher"

    invoke-static {v7, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "displayInfo"

    invoke-static {v8, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "topTaskUseCase"

    invoke-static {v9, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/recents/OverviewEventHandler;->context:Landroid/content/Context;

    iput-object v2, v0, Lcom/honeyspace/recents/OverviewEventHandler;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object v3, v0, Lcom/honeyspace/recents/OverviewEventHandler;->overviewEventSource:Lcom/honeyspace/sdk/source/OverviewEventSource;

    iput-object v4, v0, Lcom/honeyspace/recents/OverviewEventHandler;->taskPosition:Lh8/n1;

    iput-object v5, v0, Lcom/honeyspace/recents/OverviewEventHandler;->gestureEvent:Lh8/g0;

    iput-object v6, v0, Lcom/honeyspace/recents/OverviewEventHandler;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v7, v0, Lcom/honeyspace/recents/OverviewEventHandler;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object v8, v0, Lcom/honeyspace/recents/OverviewEventHandler;->displayInfo:Lcom/honeyspace/recents/data/DisplayInfo;

    iput-object v9, v0, Lcom/honeyspace/recents/OverviewEventHandler;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    const-string v3, "OverviewEventHandler"

    iput-object v3, v0, Lcom/honeyspace/recents/OverviewEventHandler;->tag:Ljava/lang/String;

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x6

    invoke-static {v3, v4, v5, v6, v5}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/recents/OverviewEventHandler;->fgsNumber:Lkotlinx/coroutines/flow/MutableSharedFlow;

    const/4 v3, 0x7

    invoke-static {v4, v4, v5, v3, v5}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v3

    iput-object v3, v0, Lcom/honeyspace/recents/OverviewEventHandler;->overviewCommand:Lkotlinx/coroutines/flow/MutableSharedFlow;

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v5}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v3, v0, Lcom/honeyspace/recents/OverviewEventHandler;->currentActivity:Ljava/lang/ref/WeakReference;

    const-string v3, "appops"

    invoke-virtual {p1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type android.app.AppOpsManager"

    invoke-static {v3, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/app/AppOpsManager;

    iput-object v3, v0, Lcom/honeyspace/recents/OverviewEventHandler;->appOps:Landroid/app/AppOpsManager;

    new-instance v3, Lcom/honeyspace/recents/OverviewEventHandler$screenOffReceiver$1;

    invoke-direct {v3, p0}, Lcom/honeyspace/recents/OverviewEventHandler$screenOffReceiver$1;-><init>(Lcom/honeyspace/recents/OverviewEventHandler;)V

    iput-object v3, v0, Lcom/honeyspace/recents/OverviewEventHandler;->screenOffReceiver:Lcom/honeyspace/recents/OverviewEventHandler$screenOffReceiver$1;

    new-instance v4, Lcom/honeyspace/recents/OverviewEventHandler$activityManager$2;

    invoke-direct {v4, p0}, Lcom/honeyspace/recents/OverviewEventHandler$activityManager$2;-><init>(Lcom/honeyspace/recents/OverviewEventHandler;)V

    invoke-static {v4}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v4

    iput-object v4, v0, Lcom/honeyspace/recents/OverviewEventHandler;->activityManager$delegate:Lmm/d;

    new-instance v4, Landroid/content/IntentFilter;

    const-string v6, "android.intent.action.DREAMING_STARTED"

    invoke-direct {v4, v6}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    sget-object v3, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->initDisplayInfoCollect()V

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    iput v1, v0, Lcom/honeyspace/recents/OverviewEventHandler;->displayDeviceType:I

    const/4 v1, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/recents/OverviewEventHandler$1;

    invoke-direct {v4, p0, v5}, Lcom/honeyspace/recents/OverviewEventHandler$1;-><init>(Lcom/honeyspace/recents/OverviewEventHandler;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    move-object p3, p2

    move-object p4, v1

    move-object/from16 p5, v3

    move-object/from16 p6, v4

    move/from16 p7, v6

    move-object/from16 p8, v7

    invoke-static/range {p3 .. p8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance v4, Lcom/honeyspace/recents/OverviewEventHandler$2;

    invoke-direct {v4, p0, v5}, Lcom/honeyspace/recents/OverviewEventHandler$2;-><init>(Lcom/honeyspace/recents/OverviewEventHandler;Lkotlin/coroutines/Continuation;)V

    const/4 v0, 0x3

    const/4 v5, 0x0

    move-object p0, p2

    move-object p1, v1

    move-object p2, v3

    move-object p3, v4

    move p4, v0

    move-object/from16 p5, v5

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$closeSystemWindow(Lcom/honeyspace/recents/OverviewEventHandler;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->closeSystemWindow()V

    return-void
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/recents/OverviewEventHandler;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getDisplayDeviceType$p(Lcom/honeyspace/recents/OverviewEventHandler;)I
    .locals 0

    iget p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->displayDeviceType:I

    return p0
.end method

.method public static final synthetic access$getDisplayInfo$p(Lcom/honeyspace/recents/OverviewEventHandler;)Lcom/honeyspace/recents/data/DisplayInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->displayInfo:Lcom/honeyspace/recents/data/DisplayInfo;

    return-object p0
.end method

.method public static final synthetic access$getGestureEvent$p(Lcom/honeyspace/recents/OverviewEventHandler;)Lh8/g0;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->gestureEvent:Lh8/g0;

    return-object p0
.end method

.method public static final synthetic access$getNewDexEnabled(Lcom/honeyspace/recents/OverviewEventHandler;)Z
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->getNewDexEnabled()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$getOnRecentAnimationFinishCallback$p(Lcom/honeyspace/recents/OverviewEventHandler;)Lum/a;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->onRecentAnimationFinishCallback:Lum/a;

    return-object p0
.end method

.method public static final synthetic access$getOverviewEventSource$p(Lcom/honeyspace/recents/OverviewEventHandler;)Lcom/honeyspace/sdk/source/OverviewEventSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->overviewEventSource:Lcom/honeyspace/sdk/source/OverviewEventSource;

    return-object p0
.end method

.method public static final synthetic access$getTopTaskUseCase$p(Lcom/honeyspace/recents/OverviewEventHandler;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    return-object p0
.end method

.method public static final synthetic access$hasNavigationBar(Lcom/honeyspace/recents/OverviewEventHandler;)Z
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->hasNavigationBar()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$isInPinnedMode(Lcom/honeyspace/recents/OverviewEventHandler;)Z
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->isInPinnedMode()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$isOverviewResumeBeforeTurnedOff$p(Lcom/honeyspace/recents/OverviewEventHandler;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->isOverviewResumeBeforeTurnedOff:Z

    return p0
.end method

.method public static final synthetic access$isOverviewResumed(Lcom/honeyspace/recents/OverviewEventHandler;)Z
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->isOverviewResumed()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$isRecentsAnimationRunning$p(Lcom/honeyspace/recents/OverviewEventHandler;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->isRecentsAnimationRunning:Z

    return p0
.end method

.method public static final synthetic access$isRunningTaskPip(Lcom/honeyspace/recents/OverviewEventHandler;Landroid/app/ActivityManager$RunningTaskInfo;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/recents/OverviewEventHandler;->isRunningTaskPip(Landroid/app/ActivityManager$RunningTaskInfo;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$isScreenPinningActive(Lcom/honeyspace/recents/OverviewEventHandler;)Z
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->isScreenPinningActive()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$sendRecentsToggleEvent(Lcom/honeyspace/recents/OverviewEventHandler;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/recents/OverviewEventHandler;->sendRecentsToggleEvent(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$setDisplayDeviceType$p(Lcom/honeyspace/recents/OverviewEventHandler;I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/recents/OverviewEventHandler;->displayDeviceType:I

    return-void
.end method

.method public static final synthetic access$setOnRecentAnimationFinishCallback$p(Lcom/honeyspace/recents/OverviewEventHandler;Lum/a;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/recents/OverviewEventHandler;->onRecentAnimationFinishCallback:Lum/a;

    return-void
.end method

.method public static final synthetic access$setOverviewResumeBeforeTurnedOff$p(Lcom/honeyspace/recents/OverviewEventHandler;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/recents/OverviewEventHandler;->isOverviewResumeBeforeTurnedOff:Z

    return-void
.end method

.method public static final synthetic access$setRecentsAnimationRunning$p(Lcom/honeyspace/recents/OverviewEventHandler;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/recents/OverviewEventHandler;->isRecentsAnimationRunning:Z

    return-void
.end method

.method public static final synthetic access$setSystemUiFlags$p(Lcom/honeyspace/recents/OverviewEventHandler;J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/recents/OverviewEventHandler;->systemUiFlags:J

    return-void
.end method

.method public static final synthetic access$startOverviewToggleEvent(Lcom/honeyspace/recents/OverviewEventHandler;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->startOverviewToggleEvent()V

    return-void
.end method

.method public static final synthetic access$startPip(Lcom/honeyspace/recents/OverviewEventHandler;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->startPip()V

    return-void
.end method

.method public static final synthetic access$startScreenTurningOff(Lcom/honeyspace/recents/OverviewEventHandler;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->startScreenTurningOff()V

    return-void
.end method

.method private final closeSystemWindow()V
    .locals 7

    const-string v0, "closeSystemWindow"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/recents/OverviewEventHandler;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/recents/OverviewEventHandler;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/recents/OverviewEventHandler$closeSystemWindow$1;

    const/4 p0, 0x0

    invoke-direct {v4, p0}, Lcom/honeyspace/recents/OverviewEventHandler$closeSystemWindow$1;-><init>(Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final createRecentIntent(Landroid/content/Context;)Landroid/content/Intent;
    .locals 2

    new-instance p0, Landroid/content/Intent;

    const-string v0, "android.intent.action.MAIN"

    invoke-direct {p0, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "android.intent.category.DEFAULT"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "com.android.quickstep.RecentsActivity"

    invoke-direct {v0, p1, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p0

    const/high16 p1, 0x10000000

    invoke-virtual {p0, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object p0

    const-string p1, "Intent(Intent.ACTION_MAI\u2026t.FLAG_ACTIVITY_NEW_TASK)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final getActivityManager()Landroid/app/ActivityManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->activityManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    return-object p0
.end method

.method private final getNewDexEnabled()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getSYSTEM_SETTINGS_NEW_DEX()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method private final hasNavigationBar()Z
    .locals 3

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object p0

    const-string v0, "bool"

    const-string v1, "android"

    const-string v2, "config_showNavigationBar"

    invoke-virtual {p0, v2, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final hideFreeForm()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/recents/OverviewEventHandler$hideFreeForm$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/recents/OverviewEventHandler$hideFreeForm$1;-><init>(Lcom/honeyspace/recents/OverviewEventHandler;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final initDisplayInfoCollect()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/recents/OverviewEventHandler$initDisplayInfoCollect$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/recents/OverviewEventHandler$initDisplayInfoCollect$1;-><init>(Lcom/honeyspace/recents/OverviewEventHandler;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final isEnabledPipAppOps(Landroid/app/ActivityManager$RunningTaskInfo;)Z
    .locals 3

    iget-object v0, p1, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    new-instance v0, Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-direct {v0, p1}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;-><init>(Landroid/app/TaskInfo;)V

    invoke-static {v0, p1, v1}, Lcom/android/systemui/shared/recents/model/Task;->from(Lcom/android/systemui/shared/recents/model/Task$TaskKey;Landroid/app/TaskInfo;Z)Lcom/android/systemui/shared/recents/model/Task;

    move-result-object p1

    invoke-static {}, Lcom/android/systemui/shared/system/PackageManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/PackageManagerWrapper;

    move-result-object v0

    iget-object v2, p1, Lcom/android/systemui/shared/recents/model/Task;->topActivity:Landroid/content/ComponentName;

    iget-object p1, p1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget p1, p1, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-virtual {v0, v2, p1}, Lcom/android/systemui/shared/system/PackageManagerWrapper;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object p1

    iget-object v0, p1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-nez v0, :cond_1

    return v1

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->appOps:Landroid/app/AppOpsManager;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-object p1, p1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const-string v2, "android:picture_in_picture"

    invoke-virtual {p0, v2, v0, p1}, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result p0

    if-nez p0, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method private final isInPinnedMode()Z
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->getActivityManager()Landroid/app/ActivityManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/ActivityManager;->getLockTaskModeState()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isOverviewResumed()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->semIsResumed()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private final isRunningTaskPip(Landroid/app/ActivityManager$RunningTaskInfo;)Z
    .locals 1

    invoke-static {p1}, Lcom/android/systemui/shared/launcher/TaskInfoCompat;->getPipParams(Landroid/app/TaskInfo;)Landroid/app/PictureInPictureParams;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/android/systemui/shared/launcher/TaskInfoCompat;->isAutoEnterPipEnabled(Landroid/app/TaskInfo;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/honeyspace/recents/OverviewEventHandler;->isEnabledPipAppOps(Landroid/app/ActivityManager$RunningTaskInfo;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->pipIsActive()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isScreenPinningActive()Z
    .locals 4

    iget-wide v0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->systemUiFlags:J

    const-wide/16 v2, 0x1

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final sendRecentsToggleEvent(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/honeyspace/recents/OverviewEventHandler$sendRecentsToggleEvent$1;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/recents/OverviewEventHandler$sendRecentsToggleEvent$1;

    iget v3, v2, Lcom/honeyspace/recents/OverviewEventHandler$sendRecentsToggleEvent$1;->label:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/honeyspace/recents/OverviewEventHandler$sendRecentsToggleEvent$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/honeyspace/recents/OverviewEventHandler$sendRecentsToggleEvent$1;

    invoke-direct {v2, v0, v1}, Lcom/honeyspace/recents/OverviewEventHandler$sendRecentsToggleEvent$1;-><init>(Lcom/honeyspace/recents/OverviewEventHandler;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Lcom/honeyspace/recents/OverviewEventHandler$sendRecentsToggleEvent$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v2, Lcom/honeyspace/recents/OverviewEventHandler$sendRecentsToggleEvent$1;->label:I

    sget-object v5, Lmm/n;->a:Lmm/n;

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v4, :cond_3

    if-eq v4, v7, :cond_2

    if-ne v4, v6, :cond_1

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v2, Lcom/honeyspace/recents/OverviewEventHandler$sendRecentsToggleEvent$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/recents/OverviewEventHandler;->canOpenRecents()Z

    move-result v1

    iget-object v4, v0, Lcom/honeyspace/recents/OverviewEventHandler;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    invoke-virtual {v4}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isHomeTask()Z

    move-result v4

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "send RecentsToggleEvent : "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move/from16 v1, p1

    iput-boolean v1, v0, Lcom/honeyspace/recents/OverviewEventHandler;->requestFocus:Z

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/recents/OverviewEventHandler;->canOpenRecents()Z

    move-result v4

    if-eqz v4, :cond_5

    iget-object v4, v0, Lcom/honeyspace/recents/OverviewEventHandler;->gestureEvent:Lh8/g0;

    new-instance v15, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;

    const/4 v10, 0x0

    iget-object v8, v0, Lcom/honeyspace/recents/OverviewEventHandler;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    invoke-virtual {v8}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isHomeTask()Z

    move-result v11

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x0

    const/16 v16, 0x2a

    const/16 v17, 0x0

    move-object v8, v15

    move/from16 v9, p1

    move-object v1, v15

    move/from16 v15, v16

    move-object/from16 v16, v17

    invoke-direct/range {v8 .. v16}, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;-><init>(ZLjava/util/List;ZZZZILkotlin/jvm/internal/f;)V

    iput-object v0, v2, Lcom/honeyspace/recents/OverviewEventHandler$sendRecentsToggleEvent$1;->L$0:Ljava/lang/Object;

    iput v7, v2, Lcom/honeyspace/recents/OverviewEventHandler$sendRecentsToggleEvent$1;->label:I

    invoke-virtual {v4, v1, v2}, Lh8/y1;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_4

    return-object v3

    :cond_4
    :goto_1
    iget-object v0, v0, Lcom/honeyspace/recents/OverviewEventHandler;->taskPosition:Lh8/n1;

    sget-object v1, Lcom/honeyspace/sdk/source/entity/RecentsToggleEvent;->INSTANCE:Lcom/honeyspace/sdk/source/entity/RecentsToggleEvent;

    const/4 v4, 0x0

    iput-object v4, v2, Lcom/honeyspace/recents/OverviewEventHandler$sendRecentsToggleEvent$1;->L$0:Ljava/lang/Object;

    iput v6, v2, Lcom/honeyspace/recents/OverviewEventHandler$sendRecentsToggleEvent$1;->label:I

    invoke-virtual {v0, v1, v2}, Lh8/y1;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_5

    return-object v3

    :cond_5
    :goto_2
    return-object v5
.end method

.method private final startOverviewToggleEvent()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/recents/OverviewEventHandler$startOverviewToggleEvent$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/recents/OverviewEventHandler$startOverviewToggleEvent$1;-><init>(Lcom/honeyspace/recents/OverviewEventHandler;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final startPip()V
    .locals 3

    invoke-direct {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->hideFreeForm()V

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/honeyspace/recents/OverviewEventHandler;->context:Landroid/content/Context;

    invoke-direct {p0, v1}, Lcom/honeyspace/recents/OverviewEventHandler;->createRecentIntent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    const-string v1, "INTENT_EXTRA_PIP_TO_RECENT"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->context:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    return-void
.end method

.method private final startScreenTurningOff()V
    .locals 7

    const-string v0, "startScreenTurningOff"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/recents/OverviewEventHandler;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/recents/OverviewEventHandler$startScreenTurningOff$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/honeyspace/recents/OverviewEventHandler$startScreenTurningOff$1;-><init>(Lcom/honeyspace/recents/OverviewEventHandler;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method


# virtual methods
.method public final canOpenRecents()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->fullscreenProgress:Lsf/c;

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final getCurrentActivity()Ljava/lang/ref/WeakReference;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->currentActivity:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method public final getFgsNumber()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->fgsNumber:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final getOverviewCommand()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/OverviewEvent;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->overviewCommand:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final getRequestFocus()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->requestFocus:Z

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final sendInitBeforeEvent(Z)V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/recents/OverviewEventHandler;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/recents/OverviewEventHandler$sendInitBeforeEvent$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Lcom/honeyspace/recents/OverviewEventHandler$sendInitBeforeEvent$1;-><init>(Lcom/honeyspace/recents/OverviewEventHandler;ZLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final setCurrentActivity(Ljava/lang/ref/WeakReference;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/recents/OverviewEventHandler;->currentActivity:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public final setRequestFocus(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/recents/OverviewEventHandler;->requestFocus:Z

    return-void
.end method

.method public final updateFullscreenProgress(Lsf/c;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lsf/c;",
            ")V"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateFullscreenProgress: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/recents/OverviewEventHandler;->fullscreenProgress:Lsf/c;

    return-void
.end method
