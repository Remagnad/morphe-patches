.class public final Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;
.implements Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field private static final CENTER_RUNNING_TASK:Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final Companion:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction$Companion;

.field private static final KEY_CENTER_RUNNING_TASK:Ljava/lang/String; = "key_center_running_task"

.field private static final KEY_TASK_CHANGER_TOGGLE:Ljava/lang/String; = "key_toggle_plugin"

.field private static final TASK_CHANGER_TOGGLE:Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final _homeFadeOutProgress:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private _isAnimatingToRecents:Z

.field private final _screenShotTask:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final _topPosition:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/sdk/source/entity/LeashTask;",
            ">;"
        }
    .end annotation
.end field

.field private cancelTimeoutRecentEnteringAnimCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final centerMostTaskAppearance:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final centerMostTaskId:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private downMotionEvent:Landroid/view/MotionEvent;

.field private final globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field private hideLeashOverlayTargetCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final homeFadeProgress:Lkotlinx/coroutines/flow/SharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/SharedFlow<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private homeStartCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final leashOverlayWindow:Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

.field private recentsAnimationFinishCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final screenShotTask:Lkotlinx/coroutines/flow/SharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/SharedFlow<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private sendRecentsPreloadThumbnailDataCallback:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private final tag:Ljava/lang/String;

.field private final topPosition:Lkotlinx/coroutines/flow/SharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/SharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/LeashTask;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->Companion:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction$Companion;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    sget-object v1, Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;->SECURE:Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;

    sget-object v2, Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;->INT:Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "key_toggle_plugin"

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/honeyspace/sdk/source/entity/SettingsKey;-><init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V

    sput-object v0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->TASK_CHANGER_TOGGLE:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    const-string v4, "key_center_running_task"

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/honeyspace/sdk/source/entity/SettingsKey;-><init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V

    sput-object v0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->CENTER_RUNNING_TASK:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V
    .locals 9
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dispatcher"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "leashOverlayWindow"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p4, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->leashOverlayWindow:Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    iput-object p5, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    const-string p1, "TaskViewInteraction"

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->tag:Ljava/lang/String;

    new-instance p1, Lcom/honeyspace/sdk/source/entity/LeashTask;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x20

    const/4 v8, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/sdk/source/entity/LeashTask;-><init>(Landroid/view/View;FLandroid/graphics/Rect;FFZILkotlin/jvm/internal/f;)V

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->_topPosition:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->asSharedFlow(Lkotlinx/coroutines/flow/MutableSharedFlow;)Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->topPosition:Lkotlinx/coroutines/flow/SharedFlow;

    const/4 p1, 0x0

    const/4 p2, 0x0

    const/4 p3, 0x7

    invoke-static {p1, p1, p2, p3, p2}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p4

    iput-object p4, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->_screenShotTask:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {p4}, Lkotlinx/coroutines/flow/FlowKt;->asSharedFlow(Lkotlinx/coroutines/flow/MutableSharedFlow;)Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object p4

    iput-object p4, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->screenShotTask:Lkotlinx/coroutines/flow/SharedFlow;

    invoke-static {p1, p1, p2, p3, p2}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->_homeFadeOutProgress:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {p2}, Lkotlinx/coroutines/flow/FlowKt;->asSharedFlow(Lkotlinx/coroutines/flow/MutableSharedFlow;)Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->homeFadeProgress:Lkotlinx/coroutines/flow/SharedFlow;

    const/4 p2, -0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->centerMostTaskId:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->centerMostTaskAppearance:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-void
.end method

.method public static final synthetic access$getHoneySpaceManager(Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;)Lcom/honeyspace/sdk/HoneySpaceManager;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->getHoneySpaceManager()Lcom/honeyspace/sdk/HoneySpaceManager;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getTASK_CHANGER_TOGGLE$cp()Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .locals 1

    sget-object v0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->TASK_CHANGER_TOGGLE:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    return-object v0
.end method

.method public static final synthetic access$get_homeFadeOutProgress$p(Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;)Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->_homeFadeOutProgress:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public static final synthetic access$get_screenShotTask$p(Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;)Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->_screenShotTask:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public static final synthetic access$get_topPosition$p(Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->_topPosition:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static synthetic bindGestureTaskListView$default(Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;Landroid/graphics/Point;Ljava/util/List;Landroid/graphics/RectF;Landroid/view/MotionEvent;IZZZLcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;ILjava/lang/Object;)Z
    .locals 12

    move/from16 v0, p10

    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    move-object v6, v1

    goto :goto_0

    :cond_0
    move-object/from16 v6, p4

    :goto_0
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_1

    const/4 v1, -0x1

    move v7, v1

    goto :goto_1

    :cond_1
    move/from16 v7, p5

    :goto_1
    and-int/lit8 v1, v0, 0x20

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    move v8, v2

    goto :goto_2

    :cond_2
    move/from16 v8, p6

    :goto_2
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_3

    move v9, v2

    goto :goto_3

    :cond_3
    move/from16 v9, p7

    :goto_3
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_4

    move v10, v2

    goto :goto_4

    :cond_4
    move/from16 v10, p8

    :goto_4
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object/from16 v11, p9

    invoke-virtual/range {v2 .. v11}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->bindGestureTaskListView(Landroid/graphics/Point;Ljava/util/List;Landroid/graphics/RectF;Landroid/view/MotionEvent;IZZZLcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;)Z

    move-result v0

    return v0
.end method

.method private final getHoneySpaceManager()Lcom/honeyspace/sdk/HoneySpaceManager;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->context:Landroid/content/Context;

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

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getHoneySpaceManager$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/sdk/HoneySpaceManager;

    move-result-object p0

    return-object p0
.end method

.method private final getPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->context:Landroid/content/Context;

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

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getPreferenceDataSource$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final addGestureTaskOverlay()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->leashOverlayWindow:Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->addGestureTaskOverlay()V

    return-void
.end method

.method public final appearTaskListWithoutAnimation()V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->leashOverlayWindow:Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->appearTaskList(Z)V

    return-void
.end method

.method public final bindGestureTaskListView(Landroid/graphics/Point;Ljava/util/List;Landroid/graphics/RectF;Landroid/view/MotionEvent;IZZZLcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;)Z
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Point;",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/util/GroupTask;",
            ">;",
            "Landroid/graphics/RectF;",
            "Landroid/view/MotionEvent;",
            "IZZZ",
            "Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;",
            ")Z"
        }
    .end annotation

    move-object/from16 v12, p0

    const-string v0, "displaySize"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskList"

    move-object/from16 v7, p2

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fromLeashRect"

    move-object/from16 v3, p3

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "leashSizeCalculator"

    move-object/from16 v11, p9

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->getPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getEnabled()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpFeature;->getEnabled()Z

    move-result v0

    const/4 v2, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_1

    iget-object v0, v12, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v5, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->TASK_CHANGER_TOGGLE:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-interface {v0, v5}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v4, :cond_1

    move v0, v4

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    :goto_1
    if-eqz v0, :cond_3

    iget-object v0, v12, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v5, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->CENTER_RUNNING_TASK:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-interface {v0, v5}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v4, :cond_3

    move v13, v4

    goto :goto_3

    :cond_3
    :goto_2
    move v13, v2

    :goto_3
    iget-object v0, v12, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->_topPosition:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v2, Lcom/honeyspace/sdk/source/entity/LeashTask;

    const/4 v15, 0x0

    const/16 v16, 0x0

    new-instance v17, Landroid/graphics/Rect;

    invoke-direct/range {v17 .. v17}, Landroid/graphics/Rect;-><init>()V

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x20

    const/16 v22, 0x0

    move-object v14, v2

    invoke-direct/range {v14 .. v22}, Lcom/honeyspace/sdk/source/entity/LeashTask;-><init>(Landroid/view/View;FLandroid/graphics/Rect;FFZILkotlin/jvm/internal/f;)V

    invoke-interface {v0, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object v0, v12, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->leashOverlayWindow:Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    move-object/from16 v1, p1

    move/from16 v2, p5

    move-object/from16 v3, p3

    move/from16 v4, p6

    move/from16 v5, p7

    move/from16 v6, p8

    move-object/from16 v7, p2

    move-object/from16 v8, p0

    move v9, v13

    move-object/from16 v10, p4

    move-object/from16 v11, p9

    invoke-virtual/range {v0 .. v11}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->createAndAddGestureView(Landroid/graphics/Point;ILandroid/graphics/RectF;ZZZLjava/util/List;Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;ZLandroid/view/MotionEvent;Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;)V

    iget-object v0, v12, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->downMotionEvent:Landroid/view/MotionEvent;

    if-eqz v0, :cond_4

    iget-object v1, v12, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->leashOverlayWindow:Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    invoke-virtual {v1, v0}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->sendActionDownTouchEvent(Landroid/view/MotionEvent;)V

    const/4 v0, 0x0

    iput-object v0, v12, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->downMotionEvent:Landroid/view/MotionEvent;

    :cond_4
    return v13
.end method

.method public final disappearTaskListWithAnimation()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->leashOverlayWindow:Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->disappearTaskListWithAnimation()V

    return-void
.end method

.method public final getCenterMostTaskAppearance()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->centerMostTaskAppearance:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final getCenterMostTaskId()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->centerMostTaskId:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public final getHomeFadeProgress()Lkotlinx/coroutines/flow/SharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/SharedFlow<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->homeFadeProgress:Lkotlinx/coroutines/flow/SharedFlow;

    return-object p0
.end method

.method public final getScreenShotTask()Lkotlinx/coroutines/flow/SharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/SharedFlow<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->screenShotTask:Lkotlinx/coroutines/flow/SharedFlow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTargetTaskRecyclerViewAdapterPosition()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->leashOverlayWindow:Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->getTargetTaskRecyclerViewPosition()I

    move-result p0

    return p0
.end method

.method public final getTopPosition()Lkotlinx/coroutines/flow/SharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/SharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/LeashTask;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->topPosition:Lkotlinx/coroutines/flow/SharedFlow;

    return-object p0
.end method

.method public gotoHome()V
    .locals 1

    const-string v0, "gotoHome"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->homeStartCallback:Lum/a;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public hideLeashOverlayTarget()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->hideLeashOverlayTargetCallback:Lum/a;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public homeFadeOutProgress(F)V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction$homeFadeOutProgress$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction$homeFadeOutProgress$1;-><init>(Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;FLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final isAnimatingToRecents()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->_isAnimatingToRecents:Z

    return p0
.end method

.method public final isBindOverlayWindow()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->leashOverlayWindow:Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->isCreatedGestureView()Z

    move-result p0

    return p0
.end method

.method public final isContentsAppeared()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->leashOverlayWindow:Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->isContentsAppeared()Z

    move-result p0

    return p0
.end method

.method public final isContentsAppearedFromHome()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->leashOverlayWindow:Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->isCreatedFromHome()Z

    move-result p0

    return p0
.end method

.method public onCenterMostTaskViewChanged(II)V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction$onCenterMostTaskViewChanged$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, p2, v4}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction$onCenterMostTaskViewChanged$1;-><init>(Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;IILkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public onFinishAnimatingToRecents()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->_isAnimatingToRecents:Z

    return-void
.end method

.method public onLeashTaskMove(Lcom/honeyspace/sdk/source/entity/LeashTask;)V
    .locals 7

    const-string v0, "leashTask"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction$onLeashTaskMove$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction$onLeashTaskMove$1;-><init>(Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;Lcom/honeyspace/sdk/source/entity/LeashTask;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onMove(Landroid/view/MotionEvent;Landroid/graphics/Rect;Z)V
    .locals 1

    const-string v0, "motionEvent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "topDrawnRect"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->leashOverlayWindow:Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->move(Landroid/view/MotionEvent;Landroid/graphics/Rect;Z)V

    return-void
.end method

.method public onStartAnimatingToRecents()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->cancelTimeoutRecentEnteringAnimCallback:Lum/a;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final removeDownMotionEvent()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->downMotionEvent:Landroid/view/MotionEvent;

    return-void
.end method

.method public removeOverlayWindow()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->centerMostTaskId:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->leashOverlayWindow:Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->removeOverlayWindow()V

    return-void
.end method

.method public requestFinishRecentsAnimation()V
    .locals 1

    const-string v0, "requestFinishRecentsAnimation. Shared runningTaskId will reset."

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->recentsAnimationFinishCallback:Lum/a;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public screenshotTaskToRecents(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/shared/recents/model/Task;",
            ">;)V"
        }
    .end annotation

    const-string v0, "tasks"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction$screenshotTaskToRecents$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction$screenshotTaskToRecents$1;-><init>(Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final sendActionDownTouchEvent(Landroid/view/MotionEvent;)V
    .locals 1

    const-string v0, "motionEvent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->downMotionEvent:Landroid/view/MotionEvent;

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->leashOverlayWindow:Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->sendActionDownTouchEvent(Landroid/view/MotionEvent;)V

    return-void
.end method

.method public sendPreloadThumbnailDataToRecent(Lcom/honeyspace/sdk/source/entity/ScreenshotTask;)V
    .locals 1

    const-string v0, "thumbnailData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->sendRecentsPreloadThumbnailDataCallback:Lum/c;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final setCancelTimeoutRecentEnteringAnimCallback(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->cancelTimeoutRecentEnteringAnimCallback:Lum/a;

    return-void
.end method

.method public setHideLeashOverlayTargetCallback(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->hideLeashOverlayTargetCallback:Lum/a;

    return-void
.end method

.method public final setHomeStartCallback(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->homeStartCallback:Lum/a;

    return-void
.end method

.method public final setRecentAnimFinishCallback(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->recentsAnimationFinishCallback:Lum/a;

    return-void
.end method

.method public final setRecentsPreloadThumbnailDataCallback(Lum/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    const-string v0, "recentPreloadThumbnailDataCallback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->sendRecentsPreloadThumbnailDataCallback:Lum/c;

    return-void
.end method

.method public final setRunningTaskInfo(I)V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction$setRunningTaskInfo$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction$setRunningTaskInfo$1;-><init>(Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;ILkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final startQuickSwitchLaunchTask(FLandroid/view/MotionEvent;)V
    .locals 1

    const-string v0, "motionEvent"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->leashOverlayWindow:Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->onStartQuickSwitchLaunchTask(FLandroid/view/MotionEvent;)V

    return-void
.end method

.method public final startQuickSwitchWithThreeFinger(Z)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->leashOverlayWindow:Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->onStartQuickSwitchWithThreeFinger(Z)V

    return-void
.end method

.method public final startRecentEnterAnimation(Lcom/honeyspace/sdk/source/entity/TaskViewInfo;)V
    .locals 2

    const-string v0, "taskViewInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "startRecentEnterAnimation "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->_isAnimatingToRecents:Z

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->leashOverlayWindow:Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;->animateToRecentViewPositions(Lcom/honeyspace/sdk/source/entity/TaskViewInfo;)V

    return-void
.end method
