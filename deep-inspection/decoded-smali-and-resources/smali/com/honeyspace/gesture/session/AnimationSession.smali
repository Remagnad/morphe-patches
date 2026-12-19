.class public final Lcom/honeyspace/gesture/session/AnimationSession;
.super Lcom/honeyspace/gesture/session/Session;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/session/AnimationSession$Companion;,
        Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;
    }
.end annotation


# static fields
.field static final synthetic $$delegatedProperties:[Lbn/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lbn/o;"
        }
    .end annotation
.end field

.field public static final Companion:Lcom/honeyspace/gesture/session/AnimationSession$Companion;

.field private static final FLAG_DARK_NAV:I = 0x2

.field private static final FLAG_DARK_STATUS:I = 0x8

.field private static final FLAG_LIGHT_NAV:I = 0x1

.field private static final FLAG_LIGHT_STATUS:I = 0x4

.field private static final HOME_QUICK_SWITCH_DISPLACEMENT_Y_FACTOR:F = 0.15f


# instance fields
.field private _recentsActivityStarted:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private animationStarted:Z

.field private final context:Landroid/content/Context;

.field private final controlByView$delegate:Lxm/d;

.field private final defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private dontFinishByCommand:Z

.field private final downPos:Landroid/graphics/PointF;

.field private extraTouchSlop:I

.field private hasPendingAnimation:Z

.field private homeIsOnTop:Z

.field private final homeQuickSwitchSession:Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;

.field private final immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

.field private final recentInteraction:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

.field private recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

.field private final regionManager:Lcom/honeyspace/gesture/region/RegionManager;

.field private runningTask:I

.field private final tag:Ljava/lang/String;

.field private taskList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/util/GroupTask;",
            ">;"
        }
    .end annotation
.end field

.field public taskListUseCase:Lcom/honeyspace/gesture/usecase/TaskListUseCase;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final taskListViewAppeared$delegate:Lxm/d;

.field private final taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

.field private timeoutRecentEnteringAnimHelper:Lcom/honeyspace/gesture/utils/TimeoutJobHelper;

.field private toggleRecentsCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final topPositionByGesture:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/sdk/source/entity/LeashTask;",
            ">;"
        }
    .end annotation
.end field

.field private final topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

.field private willGoToRecents:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x2

    new-array v0, v0, [Lbn/o;

    new-instance v1, Lkotlin/jvm/internal/m;

    const-class v2, Lcom/honeyspace/gesture/session/AnimationSession;

    const-string v3, "taskListViewAppeared"

    const-string v4, "getTaskListViewAppeared()Z"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/m;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    sget-object v3, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v1, v0, v3

    new-instance v1, Lkotlin/jvm/internal/m;

    const-string v3, "controlByView"

    const-string v4, "getControlByView()Z"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/m;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sput-object v0, Lcom/honeyspace/gesture/session/AnimationSession;->$$delegatedProperties:[Lbn/o;

    new-instance v0, Lcom/honeyspace/gesture/session/AnimationSession$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/session/AnimationSession$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/session/AnimationSession;->Companion:Lcom/honeyspace/gesture/session/AnimationSession$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;)V
    .locals 20
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    const-string v9, "context"

    invoke-static {v1, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "immediateDispatcher"

    invoke-static {v2, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "defaultDispatcher"

    invoke-static {v3, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "recentsAnimationAction"

    invoke-static {v4, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "recentInteraction"

    invoke-static {v5, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "taskViewInteraction"

    invoke-static {v6, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "topTaskUseCase"

    invoke-static {v7, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "regionManager"

    invoke-static {v8, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "navigationRepository"

    move-object/from16 v10, p9

    invoke-static {v10, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/session/Session;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->context:Landroid/content/Context;

    iput-object v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object v3, v0, Lcom/honeyspace/gesture/session/AnimationSession;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object v4, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    iput-object v5, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentInteraction:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    iput-object v6, v0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    iput-object v7, v0, Lcom/honeyspace/gesture/session/AnimationSession;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    iput-object v8, v0, Lcom/honeyspace/gesture/session/AnimationSession;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    const-string v2, "AnimationSession"

    iput-object v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->tag:Ljava/lang/String;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v3, Lcom/honeyspace/gesture/session/AnimationSession$special$$inlined$observable$1;

    invoke-direct {v3, v2, v0}, Lcom/honeyspace/gesture/session/AnimationSession$special$$inlined$observable$1;-><init>(Ljava/lang/Object;Lcom/honeyspace/gesture/session/AnimationSession;)V

    iput-object v3, v0, Lcom/honeyspace/gesture/session/AnimationSession;->taskListViewAppeared$delegate:Lxm/d;

    new-instance v3, Lcom/honeyspace/gesture/session/AnimationSession$special$$inlined$observable$2;

    invoke-direct {v3, v2, v0}, Lcom/honeyspace/gesture/session/AnimationSession$special$$inlined$observable$2;-><init>(Ljava/lang/Object;Lcom/honeyspace/gesture/session/AnimationSession;)V

    iput-object v3, v0, Lcom/honeyspace/gesture/session/AnimationSession;->controlByView$delegate:Lxm/d;

    new-instance v3, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/session/Session;->getSessionScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    invoke-direct {v3, v1, v4}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V

    iput-object v3, v0, Lcom/honeyspace/gesture/session/AnimationSession;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    new-instance v1, Lcom/honeyspace/sdk/source/entity/LeashTask;

    const/4 v12, 0x0

    const/4 v13, 0x0

    new-instance v14, Landroid/graphics/Rect;

    invoke-direct {v14}, Landroid/graphics/Rect;-><init>()V

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x20

    const/16 v19, 0x0

    move-object v11, v1

    invoke-direct/range {v11 .. v19}, Lcom/honeyspace/sdk/source/entity/LeashTask;-><init>(Landroid/view/View;FLandroid/graphics/Rect;FFZILkotlin/jvm/internal/f;)V

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->topPositionByGesture:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 v1, -0x1

    iput v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->runningTask:I

    sget-object v1, Lnm/o;->e:Lnm/o;

    iput-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->taskList:Ljava/util/List;

    sget-object v1, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsCallback$1;->INSTANCE:Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsCallback$1;

    iput-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->toggleRecentsCallback:Lum/a;

    new-instance v1, Lcom/honeyspace/gesture/session/AnimationSession$1;

    invoke-direct {v1, v0}, Lcom/honeyspace/gesture/session/AnimationSession$1;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v6, v1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->setRecentAnimFinishCallback(Lum/a;)V

    new-instance v1, Lcom/honeyspace/gesture/session/AnimationSession$2;

    invoke-direct {v1, v0}, Lcom/honeyspace/gesture/session/AnimationSession$2;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v6, v1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->setHomeStartCallback(Lum/a;)V

    new-instance v1, Lcom/honeyspace/gesture/session/AnimationSession$3;

    iget-object v3, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    invoke-direct {v1, v3}, Lcom/honeyspace/gesture/session/AnimationSession$3;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v6, v1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->setHideLeashOverlayTargetCallback(Lum/a;)V

    new-instance v1, Lcom/honeyspace/gesture/session/AnimationSession$4;

    invoke-direct {v1, v0}, Lcom/honeyspace/gesture/session/AnimationSession$4;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;)V

    invoke-virtual {v6, v1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->setRecentsPreloadThumbnailDataCallback(Lum/c;)V

    new-instance v1, Lcom/honeyspace/gesture/session/AnimationSession$5;

    invoke-direct {v1, v0}, Lcom/honeyspace/gesture/session/AnimationSession$5;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;)V

    invoke-virtual {v6, v1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->setCancelTimeoutRecentEnteringAnimCallback(Lum/a;)V

    new-instance v1, Lcom/honeyspace/gesture/session/AnimationSession$6;

    invoke-direct {v1, v0}, Lcom/honeyspace/gesture/session/AnimationSession$6;-><init>(Ljava/lang/Object;)V

    new-instance v3, Lcom/honeyspace/gesture/session/AnimationSession$7;

    invoke-direct {v3, v0}, Lcom/honeyspace/gesture/session/AnimationSession$7;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v5, v1, v3}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->setRecentAnimCallback(Lum/c;Lum/a;)V

    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    new-instance v3, Lcom/honeyspace/gesture/session/AnimationSession$8;

    invoke-direct {v3, v0}, Lcom/honeyspace/gesture/session/AnimationSession$8;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;)V

    invoke-interface {v1, v3}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->repeatOnTopDrawUpdate(Lum/c;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/session/Session;->getSessionScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lcom/honeyspace/gesture/session/AnimationSession$9;

    const/4 v6, 0x0

    invoke-direct {v5, v0, v6}, Lcom/honeyspace/gesture/session/AnimationSession$9;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    move-object/from16 p1, v1

    move-object/from16 p2, v3

    move-object/from16 p3, v4

    move-object/from16 p4, v5

    move/from16 p5, v8

    move-object/from16 p6, v9

    invoke-static/range {p1 .. p6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    new-instance v3, Lcom/honeyspace/gesture/session/AnimationSession$10;

    invoke-direct {v3, v0}, Lcom/honeyspace/gesture/session/AnimationSession$10;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;)V

    invoke-interface {v1, v3}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->launchOnStart(Lum/c;)V

    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    new-instance v3, Lcom/honeyspace/gesture/session/AnimationSession$11;

    invoke-direct {v3, v0}, Lcom/honeyspace/gesture/session/AnimationSession$11;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;)V

    invoke-interface {v1, v3}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->launchOnStarted(Lum/a;)V

    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    new-instance v3, Lcom/honeyspace/gesture/session/AnimationSession$12;

    invoke-direct {v3, v0}, Lcom/honeyspace/gesture/session/AnimationSession$12;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;)V

    invoke-interface {v1, v3}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->launchOnRecentStarted(Lum/a;)V

    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    new-instance v3, Lcom/honeyspace/gesture/session/AnimationSession$13;

    invoke-direct {v3, v0}, Lcom/honeyspace/gesture/session/AnimationSession$13;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;)V

    invoke-interface {v1, v3}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->repeatOnCancel(Lum/a;)V

    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    new-instance v3, Lcom/honeyspace/gesture/session/AnimationSession$14;

    invoke-direct {v3, v0}, Lcom/honeyspace/gesture/session/AnimationSession$14;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;)V

    invoke-interface {v1, v3}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->repeatOnFinish(Lum/a;)V

    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    new-instance v3, Lcom/honeyspace/gesture/session/AnimationSession$15;

    invoke-direct {v3, v0}, Lcom/honeyspace/gesture/session/AnimationSession$15;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;)V

    invoke-interface {v1, v3}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->runOnScreenshotTaskFinish(Lum/e;)V

    invoke-virtual/range {p9 .. p9}, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->getCurrentMode()Lcom/honeyspace/sdk/NaviMode;

    move-result-object v1

    sget-object v3, Lcom/honeyspace/sdk/NaviMode;->NO_BUTTON:Lcom/honeyspace/sdk/NaviMode;

    if-ne v1, v3, :cond_0

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/session/AnimationSession;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneySystemController;->isLauncherVisible()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/session/AnimationSession;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneySystemController;->isRecentsVisible()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual/range {p7 .. p7}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isRootChooseActivity()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/session/Session;->getSessionScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lcom/honeyspace/gesture/session/AnimationSession$16;

    invoke-direct {v5, v0, v6}, Lcom/honeyspace/gesture/session/AnimationSession$16;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    move-object/from16 p1, v1

    move-object/from16 p2, v3

    move-object/from16 p3, v4

    move-object/from16 p4, v5

    move/from16 p5, v7

    move-object/from16 p6, v8

    invoke-static/range {p1 .. p6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/session/Session;->getSessionScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lcom/honeyspace/gesture/session/AnimationSession$17;

    invoke-direct {v5, v0, v6}, Lcom/honeyspace/gesture/session/AnimationSession$17;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    move-object/from16 p1, v1

    move-object/from16 p2, v3

    move-object/from16 p3, v4

    move-object/from16 p4, v5

    move/from16 p5, v6

    move-object/from16 p6, v7

    invoke-static/range {p1 .. p6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1}, Landroid/graphics/PointF;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->downPos:Landroid/graphics/PointF;

    invoke-static {v2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->_recentsActivityStarted:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v1, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x7

    const/4 v6, 0x0

    move-object/from16 p1, v1

    move-object/from16 p2, p0

    move/from16 p3, v2

    move/from16 p4, v3

    move/from16 p5, v4

    move/from16 p6, v5

    move-object/from16 p7, v6

    invoke-direct/range {p1 .. p7}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;ZZZILkotlin/jvm/internal/f;)V

    iput-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->homeQuickSwitchSession:Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;

    return-void
.end method

.method public static final synthetic access$getControlByView(Lcom/honeyspace/gesture/session/AnimationSession;)Z
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/session/AnimationSession;->getControlByView()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$getHasPendingAnimation$p(Lcom/honeyspace/gesture/session/AnimationSession;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->hasPendingAnimation:Z

    return p0
.end method

.method public static final synthetic access$getHomeQuickSwitchSession$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->homeQuickSwitchSession:Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;

    return-object p0
.end method

.method public static final synthetic access$getLeashSizeCalculator$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    return-object p0
.end method

.method public static final synthetic access$getRecentInteraction$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->recentInteraction:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    return-object p0
.end method

.method public static final synthetic access$getRecentsAnimationAction$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    return-object p0
.end method

.method public static final synthetic access$getRunningTask$p(Lcom/honeyspace/gesture/session/AnimationSession;)I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->runningTask:I

    return p0
.end method

.method public static final synthetic access$getSysUiStatusNavFlags(Lcom/honeyspace/gesture/session/AnimationSession;I)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/session/AnimationSession;->getSysUiStatusNavFlags(I)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$getTaskListViewAppeared(Lcom/honeyspace/gesture/session/AnimationSession;)Z
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/session/AnimationSession;->getTaskListViewAppeared()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$getTaskViewInteraction$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    return-object p0
.end method

.method public static final synthetic access$getTimeoutRecentEnteringAnimHelper$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lcom/honeyspace/gesture/utils/TimeoutJobHelper;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->timeoutRecentEnteringAnimHelper:Lcom/honeyspace/gesture/utils/TimeoutJobHelper;

    return-object p0
.end method

.method public static final synthetic access$getToggleRecentsCallback$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lum/a;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->toggleRecentsCallback:Lum/a;

    return-object p0
.end method

.method public static final synthetic access$getTopPositionByGesture$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->topPositionByGesture:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$getTopTaskUseCase$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lcom/honeyspace/gesture/usecase/TopTaskUseCase;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    return-object p0
.end method

.method public static final synthetic access$get_recentsActivityStarted$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->_recentsActivityStarted:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$onBackToHomeAfterHomeQuickSwitch(Lcom/honeyspace/gesture/session/AnimationSession;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/session/AnimationSession;->onBackToHomeAfterHomeQuickSwitch()V

    return-void
.end method

.method public static final synthetic access$prepareQuickSwitch(Lcom/honeyspace/gesture/session/AnimationSession;Landroid/graphics/Point;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/gesture/session/AnimationSession;->prepareQuickSwitch(Landroid/graphics/Point;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$quickSwitchLaunchTask(Lcom/honeyspace/gesture/session/AnimationSession;ZLandroid/graphics/Point;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/gesture/session/AnimationSession;->quickSwitchLaunchTask(ZLandroid/graphics/Point;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$requestFinishRecentAnimation(Lcom/honeyspace/gesture/session/AnimationSession;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/session/AnimationSession;->requestFinishRecentAnimation()V

    return-void
.end method

.method public static final synthetic access$requestScreenshotRunningTask(Lcom/honeyspace/gesture/session/AnimationSession;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/session/AnimationSession;->requestScreenshotRunningTask()V

    return-void
.end method

.method public static final synthetic access$setAnimationStarted$p(Lcom/honeyspace/gesture/session/AnimationSession;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->animationStarted:Z

    return-void
.end method

.method public static final synthetic access$setHomeIsOnTop$p(Lcom/honeyspace/gesture/session/AnimationSession;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->homeIsOnTop:Z

    return-void
.end method

.method public static final synthetic access$setRunningTask$p(Lcom/honeyspace/gesture/session/AnimationSession;I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->runningTask:I

    return-void
.end method

.method public static final synthetic access$setTaskList$p(Lcom/honeyspace/gesture/session/AnimationSession;Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskList:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$setToggleRecentsCallback$p(Lcom/honeyspace/gesture/session/AnimationSession;Lum/a;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->toggleRecentsCallback:Lum/a;

    return-void
.end method

.method public static final synthetic access$startHomeBindGestureTaskListView(Lcom/honeyspace/gesture/session/AnimationSession;Landroid/view/MotionEvent;Landroid/graphics/Point;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/gesture/session/AnimationSession;->startHomeBindGestureTaskListView(Landroid/view/MotionEvent;Landroid/graphics/Point;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$startHomeQuickSwitchAnimation(Lcom/honeyspace/gesture/session/AnimationSession;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/session/AnimationSession;->startHomeQuickSwitchAnimation(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$startRecentEnterAnimation(Lcom/honeyspace/gesture/session/AnimationSession;Lcom/honeyspace/sdk/source/entity/TaskViewInfo;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/session/AnimationSession;->startRecentEnterAnimation(Lcom/honeyspace/sdk/source/entity/TaskViewInfo;)V

    return-void
.end method

.method public static final synthetic access$timeoutStartFinishRecentAnimation(Lcom/honeyspace/gesture/session/AnimationSession;Lum/a;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/session/AnimationSession;->timeoutStartFinishRecentAnimation(Lum/a;Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$toggleRecentsView(Lcom/honeyspace/gesture/session/AnimationSession;ILandroid/graphics/Point;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/gesture/session/AnimationSession;->toggleRecentsView(ILandroid/graphics/Point;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$updateTaskList(Lcom/honeyspace/gesture/session/AnimationSession;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/session/AnimationSession;->updateTaskList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final appearTaskListView(ZLandroid/view/MotionEvent;)V
    .locals 13

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->isBindOverlayWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "GestureOverlayWindow already attached."

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "GestureTaskListView not attached. RecentsAnimation will start"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getFullDisplaySize()Landroid/graphics/Point;

    move-result-object v2

    iget-object v3, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskList:Ljava/util/List;

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getFullDisplaySize()Landroid/graphics/Point;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/session/AnimationSession;->getCurrentTopDrawnRect(Landroid/graphics/Point;)Landroid/graphics/RectF;

    move-result-object v4

    iget v6, p0, Lcom/honeyspace/gesture/session/AnimationSession;->runningTask:I

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->homeQuickSwitchSession:Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->isRunning()Z

    move-result v7

    const/4 v8, 0x0

    iget-object v10, p0, Lcom/honeyspace/gesture/session/AnimationSession;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    const/16 v11, 0x40

    const/4 v12, 0x0

    move-object v5, p2

    move v9, p1

    invoke-static/range {v1 .. v12}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->bindGestureTaskListView$default(Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;Landroid/graphics/Point;Ljava/util/List;Landroid/graphics/RectF;Landroid/view/MotionEvent;IZZZLcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;ILjava/lang/Object;)Z

    iget-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    invoke-interface {p1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->appearTaskListView()V

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/session/AnimationSession;->setTaskListViewAppeared(Z)V

    return-void
.end method

.method public static synthetic appearTaskListView$default(Lcom/honeyspace/gesture/session/AnimationSession;ZLandroid/view/MotionEvent;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    const/4 p1, 0x0

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/session/AnimationSession;->appearTaskListView(ZLandroid/view/MotionEvent;)V

    return-void
.end method

.method private final getControlByView()Z
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->controlByView$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/gesture/session/AnimationSession;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Lxm/c;->getValue(Ljava/lang/Object;Lbn/o;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private final getCurrentTopDrawnRect(Landroid/graphics/Point;)Landroid/graphics/RectF;
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getTopDrawnRect()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance p0, Landroid/graphics/RectF;

    iget v0, p1, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    iget p1, p1, Landroid/graphics/Point;->y:I

    int-to-float p1, p1

    const/4 v1, 0x0

    invoke-direct {p0, v1, v1, v0, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getTopDrawnRect()Landroid/graphics/RectF;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private final getDisplacement(Landroid/view/MotionEvent;)Landroid/graphics/PointF;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->downPos:Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-interface {v1}, Lcom/honeyspace/gesture/region/RegionManager;->getRegionPosition()Lcom/honeyspace/gesture/region/RegionPosition;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/honeyspace/gesture/session/AnimationSessionKt;->access$displacement(Landroid/graphics/PointF;Landroid/view/MotionEvent;Lcom/honeyspace/gesture/region/RegionPosition;)Landroid/graphics/PointF;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->homeQuickSwitchSession:Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->getNeedApplyExtraDisplacement()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p1, Landroid/graphics/PointF;->x:F

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/session/AnimationSession;->getHomeQuickSwitchExtraScroll(F)F

    move-result v1

    add-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/PointF;->x:F

    iget v0, p1, Landroid/graphics/PointF;->y:F

    iget-object v1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getFullDisplaySize()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    const v2, 0x3e19999a    # 0.15f

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/PointF;->y:F

    :cond_0
    iget p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->extraTouchSlop:I

    if-lez p0, :cond_1

    iget v0, p1, Landroid/graphics/PointF;->y:F

    int-to-float p0, p0

    add-float/2addr v0, p0

    const/4 p0, 0x0

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    iput p0, p1, Landroid/graphics/PointF;->y:F

    :cond_1
    return-object p1
.end method

.method private final getHomeQuickSwitchExtraScroll(F)F
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getFullDisplaySize()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->x:I

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->downPos:Landroid/graphics/PointF;

    iget p0, p0, Landroid/graphics/PointF;->x:F

    add-float/2addr p0, p1

    int-to-float v0, v0

    cmpl-float p0, p0, v0

    if-lez p0, :cond_0

    neg-float p0, p1

    return p0

    :cond_0
    sub-float/2addr p1, v0

    return p1
.end method

.method private final getSysUiStatusNavFlags(I)I
    .locals 0

    and-int/lit8 p0, p1, 0x8

    if-eqz p0, :cond_0

    const/4 p0, 0x4

    goto :goto_0

    :cond_0
    const/16 p0, 0x8

    :goto_0
    or-int/lit8 p0, p0, 0x0

    and-int/lit8 p1, p1, 0x10

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x2

    :goto_1
    or-int/2addr p0, p1

    return p0
.end method

.method private final getSystemController()Lcom/honeyspace/sdk/HoneySystemController;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->context:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getHoneySystemController$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p0

    return-object p0
.end method

.method private final getTaskListViewAppeared()Z
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskListViewAppeared$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/gesture/session/AnimationSession;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Lxm/c;->getValue(Ljava/lang/Object;Lbn/o;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private final minimizeAllTasksForLauncher()V
    .locals 6

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->getSessionScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/session/AnimationSession$minimizeAllTasksForLauncher$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/session/AnimationSession$minimizeAllTasksForLauncher$1;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final onBackToHomeAfterHomeQuickSwitch()V
    .locals 1

    const-string v0, "onBackToHomeAfterHomeQuickSwitch"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    invoke-interface {p0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->backToHomeActivity()V

    return-void
.end method

.method private final prepareQuickSwitch(Landroid/graphics/Point;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Point;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lcom/honeyspace/gesture/session/AnimationSession$prepareQuickSwitch$1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/honeyspace/gesture/session/AnimationSession$prepareQuickSwitch$1;

    iget v1, v0, Lcom/honeyspace/gesture/session/AnimationSession$prepareQuickSwitch$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/honeyspace/gesture/session/AnimationSession$prepareQuickSwitch$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/gesture/session/AnimationSession$prepareQuickSwitch$1;

    invoke-direct {v0, p0, p3}, Lcom/honeyspace/gesture/session/AnimationSession$prepareQuickSwitch$1;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lcom/honeyspace/gesture/session/AnimationSession$prepareQuickSwitch$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lcom/honeyspace/gesture/session/AnimationSession$prepareQuickSwitch$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_5

    if-eq v2, v5, :cond_3

    if-ne v2, v4, :cond_2

    iget-object p0, v0, Lcom/honeyspace/gesture/session/AnimationSession$prepareQuickSwitch$1;->L$1:Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Landroid/graphics/Point;

    iget-object p0, v0, Lcom/honeyspace/gesture/session/AnimationSession$prepareQuickSwitch$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    :cond_1
    move-object v8, p1

    goto/16 :goto_3

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    iget-object p0, v0, Lcom/honeyspace/gesture/session/AnimationSession$prepareQuickSwitch$1;->L$1:Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Landroid/graphics/Point;

    iget-object p0, v0, Lcom/honeyspace/gesture/session/AnimationSession$prepareQuickSwitch$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    :cond_4
    move-object v8, p1

    goto :goto_2

    :cond_5
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p3, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    invoke-virtual {p3}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->removeDownMotionEvent()V

    iget-object p3, p0, Lcom/honeyspace/gesture/session/AnimationSession;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-virtual {p3}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getFullDisplaySize()Landroid/graphics/Point;

    move-result-object p3

    iget v2, p1, Landroid/graphics/Point;->x:I

    iget v6, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {p3, v2, v6}, Landroid/graphics/Point;->set(II)V

    invoke-direct {p0, v5}, Lcom/honeyspace/gesture/session/AnimationSession;->setControlByView(Z)V

    iget p3, p0, Lcom/honeyspace/gesture/session/AnimationSession;->runningTask:I

    const/4 v2, -0x1

    if-eq p3, v2, :cond_6

    if-ne p2, p3, :cond_6

    move p2, v5

    goto :goto_1

    :cond_6
    const/4 p2, 0x0

    :goto_1
    iget-object p3, p0, Lcom/honeyspace/gesture/session/AnimationSession;->homeQuickSwitchSession:Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;

    invoke-virtual {p3}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->isRunning()Z

    move-result p3

    if-eqz p3, :cond_7

    iput-object p0, v0, Lcom/honeyspace/gesture/session/AnimationSession$prepareQuickSwitch$1;->L$0:Ljava/lang/Object;

    iput-object p1, v0, Lcom/honeyspace/gesture/session/AnimationSession$prepareQuickSwitch$1;->L$1:Ljava/lang/Object;

    iput v5, v0, Lcom/honeyspace/gesture/session/AnimationSession$prepareQuickSwitch$1;->label:I

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/session/AnimationSession;->updateTaskList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_4

    return-object v1

    :goto_2
    invoke-direct {p0, v5, v3}, Lcom/honeyspace/gesture/session/AnimationSession;->appearTaskListView(ZLandroid/view/MotionEvent;)V

    iget-object v6, p0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->taskId()I

    move-result v7

    const/4 v9, 0x0

    const/4 v10, 0x4

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction$DefaultImpls;->start$default(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;ILandroid/graphics/Point;ZILjava/lang/Object;)V

    goto :goto_4

    :cond_7
    if-nez p2, :cond_8

    iput-object p0, v0, Lcom/honeyspace/gesture/session/AnimationSession$prepareQuickSwitch$1;->L$0:Ljava/lang/Object;

    iput-object p1, v0, Lcom/honeyspace/gesture/session/AnimationSession$prepareQuickSwitch$1;->L$1:Ljava/lang/Object;

    iput v4, v0, Lcom/honeyspace/gesture/session/AnimationSession$prepareQuickSwitch$1;->label:I

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/session/AnimationSession;->updateTaskList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_1

    return-object v1

    :goto_3
    iget-object v6, p0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    iget-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->taskId()I

    move-result v7

    const/4 v9, 0x0

    const/4 v10, 0x4

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction$DefaultImpls;->start$default(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;ILandroid/graphics/Point;ZILjava/lang/Object;)V

    :cond_8
    invoke-direct {p0, v5, v3}, Lcom/honeyspace/gesture/session/AnimationSession;->appearTaskListView(ZLandroid/view/MotionEvent;)V

    :goto_4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method private final quickSwitchLaunchTask(ZLandroid/graphics/Point;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Landroid/graphics/Point;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p4, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;

    iget v1, v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;

    invoke-direct {v0, p0, p4}, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;->label:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v2, :cond_5

    if-eq v2, v7, :cond_4

    if-eq v2, v6, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    iget-boolean p1, v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;->Z$0:Z

    iget-object p0, v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_3

    :cond_3
    iget-object p0, v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_4
    iget-object p0, v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_5
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p4, p0, Lcom/honeyspace/gesture/session/AnimationSession;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    invoke-virtual {p4}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isHomeTask()Z

    move-result p4

    if-eqz p4, :cond_9

    const/4 p4, -0x1

    if-ne p3, p4, :cond_9

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->homeQuickSwitchSession:Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;

    invoke-virtual {p1, v7}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->setRunning(Z)V

    invoke-virtual {p1, v7}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->setDoLaunchTask(Z)V

    iput-object p0, v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;->L$0:Ljava/lang/Object;

    iput v7, v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;->label:I

    invoke-direct {p0, p2, p3, v0}, Lcom/honeyspace/gesture/session/AnimationSession;->prepareQuickSwitch(Landroid/graphics/Point;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_6

    return-object v1

    :cond_6
    :goto_1
    iget-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->recentInteraction:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    iget-object p2, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskList:Ljava/util/List;

    iget-boolean p3, p0, Lcom/honeyspace/gesture/session/AnimationSession;->homeIsOnTop:Z

    iput-object p0, v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;->L$0:Ljava/lang/Object;

    iput v6, v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;->label:I

    invoke-virtual {p1, p2, p3, v7, v0}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->updateTaskList(Ljava/util/List;ZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_7

    return-object v1

    :cond_7
    :goto_2
    iput-object p0, v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;->L$0:Ljava/lang/Object;

    iput v5, v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;->label:I

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/session/AnimationSession;->startHomeQuickSwitchAnimation(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_8

    return-object v1

    :cond_8
    :goto_3
    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    invoke-virtual {p0, v7}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->startQuickSwitchWithThreeFinger(Z)V

    goto :goto_5

    :cond_9
    iget-object p4, p0, Lcom/honeyspace/gesture/session/AnimationSession;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    invoke-virtual {p4}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isRecentsTaks()Z

    move-result p4

    if-nez p4, :cond_b

    iput-object p0, v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;->L$0:Ljava/lang/Object;

    iput-boolean p1, v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;->Z$0:Z

    iput v4, v0, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$1;->label:I

    invoke-direct {p0, p2, p3, v0}, Lcom/honeyspace/gesture/session/AnimationSession;->prepareQuickSwitch(Landroid/graphics/Point;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_a

    return-object v1

    :cond_a
    :goto_4
    iget-object p2, p0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    new-instance p3, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$3;

    invoke-direct {p3, p0, p1}, Lcom/honeyspace/gesture/session/AnimationSession$quickSwitchLaunchTask$3;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;Z)V

    invoke-interface {p2, p3}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->launchOnStarted(Lum/a;)V

    :cond_b
    :goto_5
    return-object v3
.end method

.method private final requestFinishRecentAnimation()V
    .locals 3

    const-string v0, "requestFinishRecentAnimation()"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->timeoutRecentEnteringAnimHelper:Lcom/honeyspace/gesture/utils/TimeoutJobHelper;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/utils/TimeoutJobHelper;->cancelCurrentJob()V

    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/session/AnimationSession;->setTaskListViewAppeared(Z)V

    iget v1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->runningTask:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2

    iget-boolean v1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->willGoToRecents:Z

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->dontFinishByCommand:Z

    if-eqz v1, :cond_1

    const-string v1, "don\'t finish by command"

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    invoke-interface {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->finish()V

    :cond_2
    :goto_0
    iput-boolean v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->willGoToRecents:Z

    iget-object v1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->recentInteraction:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    invoke-virtual {v1, v0}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->sendRecentsAnimationEvent(Z)V

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->_recentsActivityStarted:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method private final requestScreenshotRunningTask()V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskList:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/ui/common/util/GroupTask;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/GroupTask;->getTasks()Ljava/util/List;

    move-result-object v2

    instance-of v3, v2, Ljava/util/Collection;

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v3, v3, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v3, v3, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    iget v5, p0, Lcom/honeyspace/gesture/session/AnimationSession;->runningTask:I

    const/4 v6, 0x1

    if-ne v3, v5, :cond_3

    move v3, v6

    goto :goto_0

    :cond_3
    move v3, v4

    :goto_0
    if-eqz v3, :cond_2

    move v4, v6

    :cond_4
    :goto_1
    if-eqz v4, :cond_0

    goto :goto_2

    :cond_5
    const/4 v1, 0x0

    :goto_2
    check-cast v1, Lcom/honeyspace/ui/common/util/GroupTask;

    if-eqz v1, :cond_6

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/util/GroupTask;->getTasks()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->screenshotTaskToRecents(Ljava/util/List;)V

    return-void

    :cond_6
    invoke-direct {p0}, Lcom/honeyspace/gesture/session/AnimationSession;->requestFinishRecentAnimation()V

    return-void
.end method

.method private final sendMoveEventToGestureTaskListView(Landroid/view/MotionEvent;)V
    .locals 8

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/session/AnimationSession;->getDisplacement(Landroid/view/MotionEvent;)Landroid/graphics/PointF;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-virtual {v1, v0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->calculateTopRect(Landroid/graphics/PointF;)Lmm/f;

    move-result-object v0

    iget-object v1, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/Rect;

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/honeyspace/gesture/session/AnimationSession;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getFullDisplaySize()Landroid/graphics/Point;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Point;->y:I

    if-nez v2, :cond_0

    const-string p1, "display size isn\'t set"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v2, p0, Lcom/honeyspace/gesture/session/AnimationSession;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-interface {v2}, Lcom/honeyspace/gesture/region/RegionManager;->getRegionPosition()Lcom/honeyspace/gesture/region/RegionPosition;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/honeyspace/gesture/session/AnimationSessionKt;->access$obtain(Landroid/view/MotionEvent;Lcom/honeyspace/gesture/region/RegionPosition;)Landroid/view/MotionEvent;

    move-result-object p1

    iget-object v2, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    invoke-direct {p0}, Lcom/honeyspace/gesture/session/AnimationSession;->getControlByView()Z

    move-result v3

    invoke-virtual {v2, p1, v1, v3}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->onMove(Landroid/view/MotionEvent;Landroid/graphics/Rect;Z)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    invoke-direct {p0}, Lcom/honeyspace/gesture/session/AnimationSession;->getControlByView()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->getSessionScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    iget-object v3, p0, Lcom/honeyspace/gesture/session/AnimationSession;->immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v4, 0x0

    new-instance v5, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;

    const/4 p1, 0x0

    invoke-direct {v5, p0, v1, v0, p1}, Lcom/honeyspace/gesture/session/AnimationSession$sendMoveEventToGestureTaskListView$1;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;Landroid/graphics/Rect;Landroid/graphics/Rect;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    return-void
.end method

.method private final sendRequestTaskViewPosition(ZI)V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, p2, v0}, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;ZILkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final setControlByView(Z)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->controlByView$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/gesture/session/AnimationSession;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p0, v1, p1}, Lxm/d;->setValue(Ljava/lang/Object;Lbn/o;Ljava/lang/Object;)V

    return-void
.end method

.method private final setTaskListViewAppeared(Z)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskListViewAppeared$delegate:Lxm/d;

    sget-object v1, Lcom/honeyspace/gesture/session/AnimationSession;->$$delegatedProperties:[Lbn/o;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p0, v1, p1}, Lxm/d;->setValue(Ljava/lang/Object;Lbn/o;Ljava/lang/Object;)V

    return-void
.end method

.method private final startHomeBindGestureTaskListView(Landroid/view/MotionEvent;Landroid/graphics/Point;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/MotionEvent;",
            "Landroid/graphics/Point;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lcom/honeyspace/gesture/session/AnimationSession$startHomeBindGestureTaskListView$1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/honeyspace/gesture/session/AnimationSession$startHomeBindGestureTaskListView$1;

    iget v1, v0, Lcom/honeyspace/gesture/session/AnimationSession$startHomeBindGestureTaskListView$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/honeyspace/gesture/session/AnimationSession$startHomeBindGestureTaskListView$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/gesture/session/AnimationSession$startHomeBindGestureTaskListView$1;

    invoke-direct {v0, p0, p3}, Lcom/honeyspace/gesture/session/AnimationSession$startHomeBindGestureTaskListView$1;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lcom/honeyspace/gesture/session/AnimationSession$startHomeBindGestureTaskListView$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lcom/honeyspace/gesture/session/AnimationSession$startHomeBindGestureTaskListView$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lcom/honeyspace/gesture/session/AnimationSession$startHomeBindGestureTaskListView$1;->L$2:Ljava/lang/Object;

    move-object p2, p0

    check-cast p2, Landroid/graphics/Point;

    iget-object p0, v0, Lcom/honeyspace/gesture/session/AnimationSession$startHomeBindGestureTaskListView$1;->L$1:Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Landroid/view/MotionEvent;

    iget-object p0, v0, Lcom/honeyspace/gesture/session/AnimationSession$startHomeBindGestureTaskListView$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v2, "startHomeBindGestureTaskListView() called with: downEvent = "

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ",  displaySize = "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p3, p0, Lcom/honeyspace/gesture/session/AnimationSession;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-virtual {p3}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getFullDisplaySize()Landroid/graphics/Point;

    move-result-object p3

    iget v2, p2, Landroid/graphics/Point;->x:I

    iget v4, p2, Landroid/graphics/Point;->y:I

    invoke-virtual {p3, v2, v4}, Landroid/graphics/Point;->set(II)V

    iput-object p0, v0, Lcom/honeyspace/gesture/session/AnimationSession$startHomeBindGestureTaskListView$1;->L$0:Ljava/lang/Object;

    iput-object p1, v0, Lcom/honeyspace/gesture/session/AnimationSession$startHomeBindGestureTaskListView$1;->L$1:Ljava/lang/Object;

    iput-object p2, v0, Lcom/honeyspace/gesture/session/AnimationSession$startHomeBindGestureTaskListView$1;->L$2:Ljava/lang/Object;

    iput v3, v0, Lcom/honeyspace/gesture/session/AnimationSession$startHomeBindGestureTaskListView$1;->label:I

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/session/AnimationSession;->updateTaskList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    move-object v4, p1

    move-object v1, p2

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    iget-object v2, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskList:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/honeyspace/gesture/session/AnimationSession;->getCurrentTopDrawnRect(Landroid/graphics/Point;)Landroid/graphics/RectF;

    move-result-object v3

    const/4 v5, 0x0

    iget-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->homeQuickSwitchSession:Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->isRunning()Z

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    iget-object v9, p0, Lcom/honeyspace/gesture/session/AnimationSession;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    const/16 v10, 0xd0

    const/4 v11, 0x0

    invoke-static/range {v0 .. v11}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->bindGestureTaskListView$default(Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;Landroid/graphics/Point;Ljava/util/List;Landroid/graphics/RectF;Landroid/view/MotionEvent;IZZZLcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;ILjava/lang/Object;)Z

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method private final startHomeQuickSwitchAnimation(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    iget-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->context:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isDefaultHomeTask(Landroid/content/Context;)Z

    move-result p1

    sget-object v0, Lmm/n;->a:Lmm/n;

    if-nez p1, :cond_0

    const-string p1, "HomeQuickSwitch animation blocked. It\'s not a default Launcher."

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v0

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->homeQuickSwitchSession:Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->getHomeQuickSwitchAnimationJob()Lkotlinx/coroutines/Job;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    const/4 v2, 0x1

    invoke-static {p1, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_1
    iget-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->homeQuickSwitchSession:Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;

    iget-object v2, p0, Lcom/honeyspace/gesture/session/AnimationSession;->immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v2}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lcom/honeyspace/gesture/session/AnimationSession$startHomeQuickSwitchAnimation$2;

    invoke-direct {v6, p0, v1}, Lcom/honeyspace/gesture/session/AnimationSession$startHomeQuickSwitchAnimation$2;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->setHomeQuickSwitchAnimationJob(Lkotlinx/coroutines/Job;)V

    return-object v0
.end method

.method private final startRecentEnterAnimation(Lcom/honeyspace/sdk/source/entity/TaskViewInfo;)V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/session/AnimationSession$startRecentEnterAnimation$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/session/AnimationSession$startRecentEnterAnimation$1;-><init>(Ljava/lang/Object;)V

    const-string v1, "Start Recent enter anim."

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/gesture/session/AnimationSession;->timeoutStartFinishRecentAnimation(Lum/a;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->startRecentEnterAnimation(Lcom/honeyspace/sdk/source/entity/TaskViewInfo;)V

    return-void
.end method

.method private final timeoutStartFinishRecentAnimation(Lum/a;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->timeoutRecentEnteringAnimHelper:Lcom/honeyspace/gesture/utils/TimeoutJobHelper;

    if-nez v0, :cond_0

    new-instance v0, Lcom/honeyspace/gesture/utils/TimeoutJobHelper;

    iget-object v1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->context:Landroid/content/Context;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->getSessionScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/utils/TimeoutJobHelper;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V

    iput-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->timeoutRecentEnteringAnimHelper:Lcom/honeyspace/gesture/utils/TimeoutJobHelper;

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->timeoutRecentEnteringAnimHelper:Lcom/honeyspace/gesture/utils/TimeoutJobHelper;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/utils/TimeoutJobHelper;->runAfterTimeoutDuration(Lum/a;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private final toggleRecentsView(ILandroid/graphics/Point;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/graphics/Point;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    instance-of v4, v3, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$1;

    if-eqz v4, :cond_0

    move-object v4, v3

    check-cast v4, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$1;

    iget v5, v4, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$1;->label:I

    const/high16 v6, -0x80000000

    and-int v7, v5, v6

    if-eqz v7, :cond_0

    sub-int/2addr v5, v6

    iput v5, v4, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v4, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$1;

    invoke-direct {v4, v0, v3}, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$1;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v3, v4, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    iget v6, v4, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$1;->label:I

    const/4 v7, 0x1

    if-eqz v6, :cond_2

    if-ne v6, v7, :cond_1

    iget v0, v4, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$1;->I$0:I

    iget-object v1, v4, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$1;->L$1:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/Point;

    iget-object v2, v4, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {v3}, Luh/a;->l0(Ljava/lang/Object;)V

    move v13, v0

    move-object v9, v1

    move-object v0, v2

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v3}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "toggleRecentView() called with: displaySize = "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ", taskId = "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {v0, v7}, Lcom/honeyspace/gesture/session/AnimationSession;->setTaskListViewAppeared(Z)V

    invoke-direct {v0, v7}, Lcom/honeyspace/gesture/session/AnimationSession;->setControlByView(Z)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/session/AnimationSession;->getTaskListUseCase()Lcom/honeyspace/gesture/usecase/TaskListUseCase;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/gesture/usecase/TaskListUseCase;->getTaskListFlow()Lkotlinx/coroutines/flow/Flow;

    move-result-object v3

    new-instance v6, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$2;

    invoke-direct {v6, v0}, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$2;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;)V

    iput-object v0, v4, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$1;->L$0:Ljava/lang/Object;

    iput-object v2, v4, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$1;->L$1:Ljava/lang/Object;

    iput v1, v4, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$1;->I$0:I

    iput v7, v4, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$1;->label:I

    invoke-interface {v3, v6, v4}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v5, :cond_3

    return-object v5

    :cond_3
    move v13, v1

    move-object v9, v2

    :goto_1
    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    invoke-interface {v1, v13, v9, v7}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->start(ILandroid/graphics/Point;Z)V

    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getFullDisplaySize()Landroid/graphics/Point;

    move-result-object v1

    iget v2, v9, Landroid/graphics/Point;->x:I

    iget v3, v9, Landroid/graphics/Point;->y:I

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Point;->set(II)V

    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    invoke-interface {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->startRecentsScreen()V

    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentInteraction:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    invoke-virtual {v1, v7}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->sendRecentsAnimationEvent(Z)V

    iget-boolean v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->homeIsOnTop:Z

    sget-object v2, Lmm/n;->a:Lmm/n;

    if-eqz v1, :cond_4

    const-string v1, "toggleRecents homeIsOnTop return"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v1, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$3;

    invoke-direct {v1, v0}, Lcom/honeyspace/gesture/session/AnimationSession$toggleRecentsView$3;-><init>(Ljava/lang/Object;)V

    const-string v3, "Toggle"

    invoke-direct {v0, v1, v3}, Lcom/honeyspace/gesture/session/AnimationSession;->timeoutStartFinishRecentAnimation(Lum/a;Ljava/lang/String;)V

    return-object v2

    :cond_4
    iget-object v8, v0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    iget-object v10, v0, Lcom/honeyspace/gesture/session/AnimationSession;->taskList:Ljava/util/List;

    invoke-direct {v0, v9}, Lcom/honeyspace/gesture/session/AnimationSession;->getCurrentTopDrawnRect(Landroid/graphics/Point;)Landroid/graphics/RectF;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/16 v16, 0x0

    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    const/16 v18, 0xa8

    const/16 v19, 0x0

    move-object/from16 v17, v1

    invoke-static/range {v8 .. v19}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->bindGestureTaskListView$default(Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;Landroid/graphics/Point;Ljava/util/List;Landroid/graphics/RectF;Landroid/view/MotionEvent;IZZZLcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;ILjava/lang/Object;)Z

    move-result v1

    iget-object v3, v0, Lcom/honeyspace/gesture/session/AnimationSession;->taskList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-le v3, v7, :cond_5

    if-nez v1, :cond_5

    move v1, v7

    goto :goto_2

    :cond_5
    const/4 v1, 0x0

    :goto_2
    invoke-direct {v0, v7, v1}, Lcom/honeyspace/gesture/session/AnimationSession;->sendRequestTaskViewPosition(ZI)V

    iget-object v0, v0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->appearTaskListWithoutAnimation()V

    return-object v2
.end method

.method private final updateTaskList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/AnimationSession;->getTaskListUseCase()Lcom/honeyspace/gesture/usecase/TaskListUseCase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/TaskListUseCase;->getTaskListFlow()Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/gesture/session/AnimationSession$updateTaskList$2;

    invoke-direct {v1, p0}, Lcom/honeyspace/gesture/session/AnimationSession$updateTaskList$2;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;)V

    invoke-interface {v0, v1, p1}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method


# virtual methods
.method public final doAction(Lcom/honeyspace/gesture/entity/ActionEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/entity/ActionEvent;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;

    iget v4, v3, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->label:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v3, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;

    invoke-direct {v3, v0, v2}, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v8, v3

    iget-object v2, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->label:I

    const/4 v5, -0x1

    sget-object v11, Lmm/n;->a:Lmm/n;

    const/4 v6, 0x0

    const/4 v7, 0x1

    packed-switch v4, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_a

    :pswitch_1
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_9

    :pswitch_2
    iget-object v0, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_7

    :pswitch_3
    iget-object v0, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/gesture/entity/ActionEvent;

    iget-object v1, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_6

    :pswitch_4
    iget-object v0, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/gesture/entity/ActionEvent;

    iget-object v1, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :pswitch_5
    iget-object v0, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/gesture/entity/ActionEvent;

    iget-object v1, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v18, v1

    move-object v1, v0

    move-object/from16 v0, v18

    goto/16 :goto_4

    :pswitch_6
    iget-object v0, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/gesture/entity/ActionEvent;

    iget-object v1, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :pswitch_7
    iget-object v0, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/gesture/entity/ActionEvent;

    iget-object v1, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v18, v1

    move-object v1, v0

    move-object/from16 v0, v18

    goto :goto_1

    :pswitch_8
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v9, "doAction("

    invoke-direct {v4, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") called with: event = "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;

    if-eqz v2, :cond_5

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->getExtraTouchSlop()I

    move-result v2

    iput v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->extraTouchSlop:I

    iget-object v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentInteraction:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    iput-object v0, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$0:Ljava/lang/Object;

    iput-object v1, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$1:Ljava/lang/Object;

    iput v7, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->label:I

    invoke-virtual {v2, v8}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->sendEnterWithGestureToRecents(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v3, :cond_1

    return-object v3

    :cond_1
    :goto_1
    iget-object v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->downPos:Landroid/graphics/PointF;

    move-object v4, v1

    check-cast v4, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;

    invoke-virtual {v4}, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->getDownPos()Landroid/graphics/PointF;

    move-result-object v9

    iget v9, v9, Landroid/graphics/PointF;->x:F

    invoke-virtual {v4}, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->getDownPos()Landroid/graphics/PointF;

    move-result-object v10

    iget v10, v10, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v9, v10}, Landroid/graphics/PointF;->set(FF)V

    iput-boolean v6, v0, Lcom/honeyspace/gesture/session/AnimationSession;->hasPendingAnimation:Z

    iget-object v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->leashSizeCalculator:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getFullDisplaySize()Landroid/graphics/Point;

    move-result-object v2

    invoke-virtual {v4}, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v9

    iget v9, v9, Landroid/graphics/Point;->x:I

    invoke-virtual {v4}, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v10

    iget v10, v10, Landroid/graphics/Point;->y:I

    invoke-virtual {v2, v9, v10}, Landroid/graphics/Point;->set(II)V

    iget v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->runningTask:I

    if-eq v2, v5, :cond_2

    invoke-virtual {v4}, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->getActionDownRunningTaskId()I

    move-result v2

    iget v4, v0, Lcom/honeyspace/gesture/session/AnimationSession;->runningTask:I

    if-ne v2, v4, :cond_2

    goto :goto_2

    :cond_2
    move v7, v6

    :goto_2
    if-nez v7, :cond_4

    iput-object v0, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$0:Ljava/lang/Object;

    iput-object v1, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$1:Ljava/lang/Object;

    const/4 v2, 0x2

    iput v2, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->label:I

    invoke-direct {v0, v8}, Lcom/honeyspace/gesture/session/AnimationSession;->updateTaskList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v3, :cond_3

    return-object v3

    :cond_3
    move-object/from16 v18, v1

    move-object v1, v0

    move-object/from16 v0, v18

    :goto_3
    iget-object v12, v1, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    move-object v2, v0

    check-cast v2, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->getTaskId()I

    move-result v13

    invoke-virtual {v2}, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v14

    const/4 v15, 0x0

    const/16 v16, 0x4

    const/16 v17, 0x0

    invoke-static/range {v12 .. v17}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction$DefaultImpls;->start$default(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;ILandroid/graphics/Point;ZILjava/lang/Object;)V

    invoke-direct {v1, v6}, Lcom/honeyspace/gesture/session/AnimationSession;->setControlByView(Z)V

    iput-boolean v6, v1, Lcom/honeyspace/gesture/session/AnimationSession;->hasPendingAnimation:Z

    move-object/from16 v18, v1

    move-object v1, v0

    move-object/from16 v0, v18

    :cond_4
    iget-object v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    check-cast v1, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->getMotionEvent()Landroid/view/MotionEvent;

    move-result-object v1

    iget-object v0, v0, Lcom/honeyspace/gesture/session/AnimationSession;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-interface {v0}, Lcom/honeyspace/gesture/region/RegionManager;->getRegionPosition()Lcom/honeyspace/gesture/region/RegionPosition;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/gesture/session/AnimationSessionKt;->access$obtain(Landroid/view/MotionEvent;Lcom/honeyspace/gesture/region/RegionPosition;)Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->sendActionDownTouchEvent(Landroid/view/MotionEvent;)V

    return-object v11

    :cond_5
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;

    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->downPos:Landroid/graphics/PointF;

    move-object v4, v1

    check-cast v4, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;

    invoke-virtual {v4}, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->getDownPos()Landroid/graphics/PointF;

    move-result-object v5

    iget v5, v5, Landroid/graphics/PointF;->x:F

    invoke-virtual {v4}, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->getDownPos()Landroid/graphics/PointF;

    move-result-object v9

    iget v9, v9, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v5, v9}, Landroid/graphics/PointF;->set(FF)V

    iget-object v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->homeQuickSwitchSession:Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v1, "HomeQuickSwitch, Already bound GestureTaskListView."

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v11

    :cond_6
    iget-object v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->homeQuickSwitchSession:Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;

    invoke-virtual {v2, v7}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->setRunning(Z)V

    invoke-virtual {v2, v6}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->setDoLaunchTask(Z)V

    invoke-virtual {v2, v6}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->setFollowingInputRunning(Z)V

    invoke-virtual {v4}, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->getMotionEvent()Landroid/view/MotionEvent;

    move-result-object v2

    invoke-virtual {v4}, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v4

    iput-object v0, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$0:Ljava/lang/Object;

    iput-object v1, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$1:Ljava/lang/Object;

    const/4 v5, 0x3

    iput v5, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->label:I

    invoke-direct {v0, v2, v4, v8}, Lcom/honeyspace/gesture/session/AnimationSession;->startHomeBindGestureTaskListView(Landroid/view/MotionEvent;Landroid/graphics/Point;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v3, :cond_7

    return-object v3

    :cond_7
    :goto_4
    iget-object v12, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    iget-object v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->taskId()I

    move-result v13

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v14

    const/4 v15, 0x0

    const/16 v16, 0x4

    const/16 v17, 0x0

    invoke-static/range {v12 .. v17}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction$DefaultImpls;->start$default(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;ILandroid/graphics/Point;ZILjava/lang/Object;)V

    iget-object v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentInteraction:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    iget-object v4, v0, Lcom/honeyspace/gesture/session/AnimationSession;->taskList:Ljava/util/List;

    iget-boolean v5, v0, Lcom/honeyspace/gesture/session/AnimationSession;->homeIsOnTop:Z

    iput-object v0, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$0:Ljava/lang/Object;

    iput-object v1, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$1:Ljava/lang/Object;

    const/4 v9, 0x4

    iput v9, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->label:I

    invoke-virtual {v2, v4, v5, v7, v8}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->updateTaskList(Ljava/util/List;ZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v3, :cond_8

    return-object v3

    :cond_8
    move-object/from16 v18, v1

    move-object v1, v0

    move-object/from16 v0, v18

    :goto_5
    invoke-direct {v1, v7}, Lcom/honeyspace/gesture/session/AnimationSession;->setControlByView(Z)V

    invoke-direct {v1, v7}, Lcom/honeyspace/gesture/session/AnimationSession;->setTaskListViewAppeared(Z)V

    iput-boolean v6, v1, Lcom/honeyspace/gesture/session/AnimationSession;->hasPendingAnimation:Z

    iput-object v1, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$0:Ljava/lang/Object;

    iput-object v0, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$1:Ljava/lang/Object;

    const/4 v2, 0x5

    iput v2, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->label:I

    invoke-direct {v1, v8}, Lcom/honeyspace/gesture/session/AnimationSession;->startHomeQuickSwitchAnimation(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v3, :cond_9

    return-object v3

    :cond_9
    :goto_6
    iget-object v1, v1, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    check-cast v0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->getMotionEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->sendActionDownTouchEvent(Landroid/view/MotionEvent;)V

    goto/16 :goto_b

    :cond_a
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;

    if-eqz v2, :cond_b

    iget-object v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->downPos:Landroid/graphics/PointF;

    check-cast v1, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->getDownPos()Landroid/graphics/PointF;

    move-result-object v3

    iget v3, v3, Landroid/graphics/PointF;->x:F

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->getDownPos()Landroid/graphics/PointF;

    move-result-object v4

    iget v4, v4, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v3, v4}, Landroid/graphics/PointF;->set(FF)V

    iget-object v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->homeQuickSwitchSession:Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;

    invoke-virtual {v2, v6}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->setDoLaunchTask(Z)V

    invoke-virtual {v2, v7}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->setFollowingInputRunning(Z)V

    invoke-virtual {v2, v7}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->setRunning(Z)V

    iget-object v0, v0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->getMotionEvent()Landroid/view/MotionEvent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->sendActionDownTouchEvent(Landroid/view/MotionEvent;)V

    goto/16 :goto_b

    :cond_b
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;

    if-eqz v2, :cond_c

    iput-boolean v7, v0, Lcom/honeyspace/gesture/session/AnimationSession;->hasPendingAnimation:Z

    iget-object v0, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    invoke-interface {v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->startRecentsScreen()V

    goto/16 :goto_b

    :cond_c
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;

    if-eqz v2, :cond_e

    iget-object v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->homeQuickSwitchSession:Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->getGoingToDestination()Z

    move-result v2

    if-eqz v2, :cond_d

    return-object v11

    :cond_d
    check-cast v1, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;->getMotionEvent()Landroid/view/MotionEvent;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/session/AnimationSession;->sendMoveEventToGestureTaskListView(Landroid/view/MotionEvent;)V

    goto/16 :goto_b

    :cond_e
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeScreenAnimation;

    if-eqz v2, :cond_f

    invoke-direct {v0, v6}, Lcom/honeyspace/gesture/session/AnimationSession;->setTaskListViewAppeared(Z)V

    iput-boolean v7, v0, Lcom/honeyspace/gesture/session/AnimationSession;->hasPendingAnimation:Z

    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    invoke-interface {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->startHomeScreen()V

    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->disappearTaskListWithAnimation()V

    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    invoke-virtual {v1, v5}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->setRunningTaskInfo(I)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/session/AnimationSession;->minimizeAllTasksForLauncher()V

    goto/16 :goto_b

    :cond_f
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$StartRecentsActivity;

    if-eqz v2, :cond_11

    const-string v1, "GoToRecents"

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {v1, v2}, Landroid/os/Trace;->beginAsyncSection(Ljava/lang/String;I)V

    iget-object v4, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentInteraction:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    iget-object v5, v0, Lcom/honeyspace/gesture/session/AnimationSession;->taskList:Ljava/util/List;

    iget-boolean v6, v0, Lcom/honeyspace/gesture/session/AnimationSession;->homeIsOnTop:Z

    const/4 v7, 0x0

    const/4 v9, 0x4

    const/4 v10, 0x0

    iput-object v0, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->L$0:Ljava/lang/Object;

    const/4 v1, 0x6

    iput v1, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->label:I

    invoke-static/range {v4 .. v10}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->updateTaskList$default(Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;Ljava/util/List;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_10

    return-object v3

    :cond_10
    :goto_7
    iget-object v0, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    invoke-interface {v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->startRecentsActivity()V

    goto/16 :goto_b

    :cond_11
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$StartRecentsScreenAnimation;

    if-eqz v2, :cond_12

    invoke-direct {v0, v7}, Lcom/honeyspace/gesture/session/AnimationSession;->setControlByView(Z)V

    iput-boolean v7, v0, Lcom/honeyspace/gesture/session/AnimationSession;->hasPendingAnimation:Z

    iput-boolean v7, v0, Lcom/honeyspace/gesture/session/AnimationSession;->willGoToRecents:Z

    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    invoke-interface {v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->startRecentsScreen()V

    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    new-instance v2, Lcom/honeyspace/gesture/session/AnimationSession$doAction$4;

    invoke-direct {v2, v0}, Lcom/honeyspace/gesture/session/AnimationSession$doAction$4;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;)V

    invoke-interface {v1, v2}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->repeatOnFinish(Lum/a;)V

    goto/16 :goto_b

    :cond_12
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$RequestTaskViewPosition;

    if-eqz v2, :cond_14

    check-cast v1, Lcom/honeyspace/gesture/entity/ActionEvent$RequestTaskViewPosition;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/ActionEvent$RequestTaskViewPosition;->isHomeQuickSwitch()Z

    move-result v1

    if-eqz v1, :cond_13

    move v1, v6

    goto :goto_8

    :cond_13
    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->getTargetTaskRecyclerViewAdapterPosition()I

    move-result v1

    :goto_8
    invoke-direct {v0, v6, v1}, Lcom/honeyspace/gesture/session/AnimationSession;->sendRequestTaskViewPosition(ZI)V

    goto/16 :goto_b

    :cond_14
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$FinishTaskMoveAnimation;

    if-eqz v2, :cond_15

    iget-boolean v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->hasPendingAnimation:Z

    if-nez v1, :cond_25

    iget-object v0, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    invoke-interface {v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->finish()V

    goto/16 :goto_b

    :cond_15
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;

    if-eqz v2, :cond_19

    iget-object v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->homeQuickSwitchSession:Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->getGoingToDestination()Z

    move-result v2

    if-eqz v2, :cond_16

    return-object v11

    :cond_16
    invoke-direct {v0, v7}, Lcom/honeyspace/gesture/session/AnimationSession;->setControlByView(Z)V

    iget-object v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->homeQuickSwitchSession:Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;

    invoke-virtual {v2, v7}, Lcom/honeyspace/gesture/session/AnimationSession$HomeQuickSwitchSession;->setDoLaunchTask(Z)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/session/AnimationSession;->getTaskListViewAppeared()Z

    move-result v2

    if-nez v2, :cond_17

    const-string v2, "taskListView is not visible. Should appear listView."

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->getMotionEvent()Landroid/view/MotionEvent;

    move-result-object v2

    invoke-direct {v0, v7, v2}, Lcom/honeyspace/gesture/session/AnimationSession;->appearTaskListView(ZLandroid/view/MotionEvent;)V

    :cond_17
    move-object v2, v1

    check-cast v2, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->getMotionEvent()Landroid/view/MotionEvent;

    move-result-object v3

    iget-object v4, v0, Lcom/honeyspace/gesture/session/AnimationSession;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-interface {v4}, Lcom/honeyspace/gesture/region/RegionManager;->getRegionPosition()Lcom/honeyspace/gesture/region/RegionPosition;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/honeyspace/gesture/session/AnimationSessionKt;->access$obtain(Landroid/view/MotionEvent;Lcom/honeyspace/gesture/region/RegionPosition;)Landroid/view/MotionEvent;

    move-result-object v3

    invoke-virtual {v2}, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->getMoveLeash()Z

    move-result v4

    if-eqz v4, :cond_18

    iget-object v2, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    new-instance v4, Lcom/honeyspace/gesture/session/AnimationSession$doAction$5;

    invoke-direct {v4, v0, v1, v3}, Lcom/honeyspace/gesture/session/AnimationSession$doAction$5;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;Lcom/honeyspace/gesture/entity/ActionEvent;Landroid/view/MotionEvent;)V

    invoke-interface {v2, v4}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->launchOnStarted(Lum/a;)V

    goto/16 :goto_b

    :cond_18
    iget-object v0, v0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->getVelocity()F

    move-result v1

    invoke-virtual {v0, v1, v3}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->startQuickSwitchLaunchTask(FLandroid/view/MotionEvent;)V

    goto/16 :goto_b

    :cond_19
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$StartRecentsToggle;

    if-eqz v2, :cond_1b

    check-cast v1, Lcom/honeyspace/gesture/entity/ActionEvent$StartRecentsToggle;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/ActionEvent$StartRecentsToggle;->getTaskId()I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/ActionEvent$StartRecentsToggle;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v1

    const/4 v4, 0x7

    iput v4, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->label:I

    invoke-direct {v0, v2, v1, v8}, Lcom/honeyspace/gesture/session/AnimationSession;->toggleRecentsView(ILandroid/graphics/Point;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_1a

    return-object v3

    :cond_1a
    :goto_9
    return-object v11

    :cond_1b
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$StartOnLockScreen;

    if-eqz v2, :cond_1c

    iget-object v0, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    check-cast v1, Lcom/honeyspace/gesture/entity/ActionEvent$StartOnLockScreen;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/ActionEvent$StartOnLockScreen;->getTaskId()I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/ActionEvent$StartOnLockScreen;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v1

    invoke-interface {v0, v2, v1, v6}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->start(ILandroid/graphics/Point;Z)V

    goto/16 :goto_b

    :cond_1c
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$MoveOnLockScreen;

    if-eqz v2, :cond_1d

    iget-object v0, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    check-cast v1, Lcom/honeyspace/gesture/entity/ActionEvent$MoveOnLockScreen;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/ActionEvent$MoveOnLockScreen;->getLeashTask()Lcom/honeyspace/sdk/source/entity/LeashTask;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->move(Lcom/honeyspace/sdk/source/entity/LeashTask;)V

    goto/16 :goto_b

    :cond_1d
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$FinishOnLockScreen;

    if-eqz v2, :cond_1e

    iget-object v0, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    check-cast v1, Lcom/honeyspace/gesture/entity/ActionEvent$FinishOnLockScreen;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/ActionEvent$FinishOnLockScreen;->isFling()Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->finishOnLockScreen(Z)V

    goto :goto_b

    :cond_1e
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$CancelRecentsAnimation;

    if-eqz v2, :cond_1f

    iget-object v0, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    invoke-interface {v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->cancel()V

    goto :goto_b

    :cond_1f
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;

    if-eqz v2, :cond_20

    check-cast v1, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->isAnimate()Z

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->getMotionEvent()Landroid/view/MotionEvent;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Lcom/honeyspace/gesture/session/AnimationSession;->appearTaskListView(ZLandroid/view/MotionEvent;)V

    goto :goto_b

    :cond_20
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$DisappearHomeQuickSwitch;

    if-eqz v2, :cond_21

    iput-boolean v7, v0, Lcom/honeyspace/gesture/session/AnimationSession;->hasPendingAnimation:Z

    iget-object v1, v0, Lcom/honeyspace/gesture/session/AnimationSession;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->disappearTaskListWithAnimation()V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/session/AnimationSession;->onBackToHomeAfterHomeQuickSwitch()V

    goto :goto_b

    :cond_21
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;

    if-eqz v2, :cond_23

    check-cast v1, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->getDirection()Z

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v4

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->getRunningTaskId()I

    move-result v1

    const/16 v5, 0x8

    iput v5, v8, Lcom/honeyspace/gesture/session/AnimationSession$doAction$1;->label:I

    invoke-direct {v0, v2, v4, v1, v8}, Lcom/honeyspace/gesture/session/AnimationSession;->quickSwitchLaunchTask(ZLandroid/graphics/Point;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_22

    return-object v3

    :cond_22
    :goto_a
    return-object v11

    :cond_23
    instance-of v2, v1, Lcom/honeyspace/gesture/entity/ActionEvent$ForceRecentsAnimationFinish;

    if-eqz v2, :cond_24

    const-string v1, "ForceRecentsAnimationFinish."

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    invoke-interface {v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->finish()V

    goto :goto_b

    :cond_24
    instance-of v1, v1, Lcom/honeyspace/gesture/entity/ActionEvent$WallPaperAnimationStart;

    if-eqz v1, :cond_25

    iget-object v0, v0, Lcom/honeyspace/gesture/session/AnimationSession;->recentsAnimationAction:Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;

    invoke-interface {v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;->wallpaperAnimatorStart()V

    :cond_25
    :goto_b
    return-object v11

    :pswitch_data_0
    .packed-switch 0x0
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

.method public dump(Ljava/io/PrintWriter;)V
    .locals 4

    const-string v0, "pw"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->getId()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AnimationSession["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "]:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->getOpenedTime()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/gesture/session/Session;->asDateString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/session/Session;->getClosedTime()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Lcom/honeyspace/gesture/session/Session;->asDateString(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "  time: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ~ "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/session/AnimationSession;->getTaskListViewAppeared()Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  taskListViewAppeared="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->downPos:Landroid/graphics/PointF;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  downPos="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->hasPendingAnimation:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  hasPendingAnimation="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-boolean p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->willGoToRecents:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  willGoToRecents="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getDefaultDispatcher()Lkotlinx/coroutines/CoroutineDispatcher;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    return-object p0
.end method

.method public final getDontFinishByCommand()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->dontFinishByCommand:Z

    return p0
.end method

.method public final getImmediateDispatcher()Lkotlinx/coroutines/CoroutineDispatcher;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTaskListUseCase()Lcom/honeyspace/gesture/usecase/TaskListUseCase;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskListUseCase:Lcom/honeyspace/gesture/usecase/TaskListUseCase;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "taskListUseCase"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public onClose()V
    .locals 1

    invoke-super {p0}, Lcom/honeyspace/gesture/session/Session;->onClose()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/session/Session;->setAlreadyClosed(Z)V

    return-void
.end method

.method public final runToggleRecents(Lum/a;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "toggleRecentCallback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lcom/honeyspace/gesture/session/AnimationSession;->runningTask:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iput-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->toggleRecentsCallback:Lum/a;

    invoke-direct {p0}, Lcom/honeyspace/gesture/session/AnimationSession;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->APP_CLOSE_BY_GESTURE:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/HoneySystemController;->finishRunningTransition(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public final setDontFinishByCommand(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->dontFinishByCommand:Z

    return-void
.end method

.method public final setTaskListUseCase(Lcom/honeyspace/gesture/usecase/TaskListUseCase;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession;->taskListUseCase:Lcom/honeyspace/gesture/usecase/TaskListUseCase;

    return-void
.end method
