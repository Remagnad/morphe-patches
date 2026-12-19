.class public final Lcom/honeyspace/gesture/GestureInputHandler;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/gesture/session/ActionListener;
.implements Lcom/honeyspace/gesture/session/SettledListener;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private animationSession:Lcom/honeyspace/gesture/session/AnimationSession;

.field public animationSessionProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/session/AnimationSession;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final applicationScope:Lkotlinx/coroutines/CoroutineScope;

.field private final context:Landroid/content/Context;

.field private deviceStateUseCase:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

.field private dontFinishByCommand:Z

.field private extraDisplayInputHandler:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

.field public extraInputMonitor:Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public gestureHintHelper:Lcom/honeyspace/gesture/hint/GestureHintHelper;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field private hintId:I

.field public inputConsumerFactory:Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public inputMonitor:Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public inputSession:Lcom/honeyspace/gesture/session/InputSession;

.field public keyInjector:Lcom/honeyspace/gesture/keyinject/KeyInjector;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final mainImmediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field public minusOnePageSource:Lcom/honeyspace/gesture/datasource/MinusOnePageSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final overviewEventSource:Lcom/honeyspace/sdk/source/OverviewEventSource;

.field private final recentInteraction$delegate:Lmm/d;

.field public recentInteractionProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public recentTasks:Lg5/d;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public refreshRateSource:Lcom/honeyspace/transition/datasource/RefreshRateSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final regionManager:Lcom/honeyspace/gesture/region/RegionManager;

.field private final roleComponentObserver:Lcom/honeyspace/gesture/utils/RoleComponentObserver;

.field public scope:Lkotlinx/coroutines/CoroutineScope;

.field public settledListener:Lcom/honeyspace/gesture/session/SettledListener;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public spaceUtilityProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/HoneySpaceUtility;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

.field public systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public systemUiRepository:Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final tag:Ljava/lang/String;

.field private taskBarGestureActive:Z

.field public taskBooster:Lcom/honeyspace/common/boost/TaskBooster;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final taskChangerUseCase:Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

.field public taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

.field private final userUnlockRepository:Lcom/honeyspace/gesture/repository/UserUnlockRepository;

.field private final userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

.field public vibrator:Lcom/honeyspace/gesture/utils/Vibrator;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;Lcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/repository/UserUnlockRepository;Lcom/honeyspace/common/utils/UserUnlockSource;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;Lcom/honeyspace/gesture/utils/RoleComponentObserver;Lcom/honeyspace/sdk/source/OverviewEventSource;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "applicationScope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainImmediateDispatcher"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainDispatcher"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStateUseCase"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "regionManager"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemGestureUseCase"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "topTaskUseCase"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "userUnlockRepository"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "userUnlockSource"

    invoke-static {p10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {p11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskChangerUseCase"

    invoke-static {p12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "roleComponentObserver"

    invoke-static {p13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "overviewEventSource"

    invoke-static {p14, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/gesture/GestureInputHandler;->applicationScope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/honeyspace/gesture/GestureInputHandler;->mainImmediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p4, p0, Lcom/honeyspace/gesture/GestureInputHandler;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p5, p0, Lcom/honeyspace/gesture/GestureInputHandler;->deviceStateUseCase:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    iput-object p6, p0, Lcom/honeyspace/gesture/GestureInputHandler;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    iput-object p7, p0, Lcom/honeyspace/gesture/GestureInputHandler;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    iput-object p8, p0, Lcom/honeyspace/gesture/GestureInputHandler;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    iput-object p9, p0, Lcom/honeyspace/gesture/GestureInputHandler;->userUnlockRepository:Lcom/honeyspace/gesture/repository/UserUnlockRepository;

    iput-object p10, p0, Lcom/honeyspace/gesture/GestureInputHandler;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    iput-object p11, p0, Lcom/honeyspace/gesture/GestureInputHandler;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p12, p0, Lcom/honeyspace/gesture/GestureInputHandler;->taskChangerUseCase:Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    iput-object p13, p0, Lcom/honeyspace/gesture/GestureInputHandler;->roleComponentObserver:Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    iput-object p14, p0, Lcom/honeyspace/gesture/GestureInputHandler;->overviewEventSource:Lcom/honeyspace/sdk/source/OverviewEventSource;

    const-string p1, "GestureInputHandler"

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->tag:Ljava/lang/String;

    new-instance p1, Lcom/honeyspace/gesture/GestureInputHandler$recentInteraction$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/gesture/GestureInputHandler$recentInteraction$2;-><init>(Lcom/honeyspace/gesture/GestureInputHandler;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->recentInteraction$delegate:Lmm/d;

    const/4 p1, 0x1

    iput p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->hintId:I

    return-void
.end method

.method public static synthetic a(Ljava/lang/Object;Lum/c;)Z
    .locals 0

    invoke-static {p1, p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getHintId$lambda$2$lambda$1(Lum/c;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$getAnimationSession$p(Lcom/honeyspace/gesture/GestureInputHandler;)Lcom/honeyspace/gesture/session/AnimationSession;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->animationSession:Lcom/honeyspace/gesture/session/AnimationSession;

    return-object p0
.end method

.method public static final synthetic access$getGlobalSettingsDataSource$p(Lcom/honeyspace/gesture/GestureInputHandler;)Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    return-object p0
.end method

.method public static final synthetic access$getMainImmediateDispatcher$p(Lcom/honeyspace/gesture/GestureInputHandler;)Lkotlinx/coroutines/CoroutineDispatcher;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->mainImmediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    return-object p0
.end method

.method public static final synthetic access$getOverviewEventSource$p(Lcom/honeyspace/gesture/GestureInputHandler;)Lcom/honeyspace/sdk/source/OverviewEventSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->overviewEventSource:Lcom/honeyspace/sdk/source/OverviewEventSource;

    return-object p0
.end method

.method public static final synthetic access$getRegionManager$p(Lcom/honeyspace/gesture/GestureInputHandler;)Lcom/honeyspace/gesture/region/RegionManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    return-object p0
.end method

.method public static final synthetic access$getTaskPositionEvent(Lcom/honeyspace/gesture/GestureInputHandler;)Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getTaskPositionEvent()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getUserUnlockSource$p(Lcom/honeyspace/gesture/GestureInputHandler;)Lcom/honeyspace/common/utils/UserUnlockSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    return-object p0
.end method

.method public static final synthetic access$onTouchpadEventWithThreeFinger(Lcom/honeyspace/gesture/GestureInputHandler;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/GestureInputHandler;->onTouchpadEventWithThreeFinger(Z)V

    return-void
.end method

.method public static final synthetic access$setTaskBarGestureActive$p(Lcom/honeyspace/gesture/GestureInputHandler;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->taskBarGestureActive:Z

    return-void
.end method

.method public static final synthetic access$toggleRecents(Lcom/honeyspace/gesture/GestureInputHandler;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->toggleRecents()V

    return-void
.end method

.method private final createCurrentBreadCrumbs(ILandroid/view/MotionEvent;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/view/MotionEvent;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const/16 v0, 0x12

    new-array v0, v0, [Lmm/f;

    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->deviceStateUseCase:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->getDeviceState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    new-instance v2, Lmm/f;

    const-string v3, "deviceState"

    invoke-direct {v2, v3, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x0

    aput-object v2, v0, v1

    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-interface {v1}, Lcom/honeyspace/gesture/region/RegionManager;->getRegion()Landroid/graphics/RectF;

    move-result-object v1

    new-instance v2, Lmm/f;

    const-string v3, "region"

    invoke-direct {v2, v3, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x1

    aput-object v2, v0, v1

    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-interface {v1}, Lcom/honeyspace/gesture/region/RegionManager;->getRegionPosition()Lcom/honeyspace/gesture/region/RegionPosition;

    move-result-object v1

    new-instance v2, Lmm/f;

    const-string v3, "regionPosition"

    invoke-direct {v2, v3, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x2

    aput-object v2, v0, v1

    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-interface {v1}, Lcom/honeyspace/gesture/region/RegionManager;->getInsensitiveRegion()Landroid/graphics/RectF;

    move-result-object v1

    new-instance v2, Lmm/f;

    const-string v3, "insensitiveRegion"

    invoke-direct {v2, v3, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x3

    aput-object v2, v0, v1

    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-interface {v1}, Lcom/honeyspace/gesture/region/RegionManager;->getDisableQuickSwitchRegion()Landroid/graphics/RectF;

    move-result-object v1

    new-instance v2, Lmm/f;

    const-string v3, "disableQuickSwitchRegion"

    invoke-direct {v2, v3, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x4

    aput-object v2, v0, v1

    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    new-instance v2, Lmm/f;

    const-string v3, "topTask"

    invoke-direct {v2, v3, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x5

    aput-object v2, v0, v1

    new-instance v1, Lmm/f;

    const-string v2, "event"

    invoke-direct {v1, v2, p2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p2, 0x6

    aput-object v1, v0, p2

    iget-object p2, p0, Lcom/honeyspace/gesture/GestureInputHandler;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    new-instance v1, Lmm/f;

    const-string v2, "systemGestureUseCase"

    invoke-direct {v1, v2, p2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p2, 0x7

    aput-object v1, v0, p2

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getSystemUiRepository()Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->getSystemUiFlags()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    new-instance v1, Lmm/f;

    const-string v2, "systemUiFlags"

    invoke-direct {v1, v2, p2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p2, 0x8

    aput-object v1, v0, p2

    iget-object p2, p0, Lcom/honeyspace/gesture/GestureInputHandler;->userUnlockRepository:Lcom/honeyspace/gesture/repository/UserUnlockRepository;

    new-instance v1, Lmm/f;

    const-string v2, "userUnlockRepository"

    invoke-direct {v1, v2, p2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p2, 0x9

    aput-object v1, v0, p2

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getSystemUiRepository()Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->getAssistantAvailable()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    new-instance v1, Lmm/f;

    const-string v2, "assistantAvailable"

    invoke-direct {v1, v2, p2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p2, 0xa

    aput-object v1, v0, p2

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getSystemUiRepository()Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->getSpayWidth()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v1, Lmm/f;

    const-string v2, "spayWidth"

    invoke-direct {v1, v2, p2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p2, 0xb

    aput-object v1, v0, p2

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/GestureInputHandler;->getInputMonitor(I)Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    move-result-object p1

    new-instance p2, Lmm/f;

    const-string v1, "inputMonitor"

    invoke-direct {p2, v1, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p1, 0xc

    aput-object p2, v0, p1

    invoke-direct {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getCurrentRunningTaskId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance p2, Lmm/f;

    const-string v1, "runningTaskId"

    invoke-direct {p2, v1, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p1, 0xd

    aput-object p2, v0, p1

    invoke-direct {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getPossibleHomeQuickSwitch()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    new-instance p2, Lmm/f;

    const-string v1, "possibleHomeQuickSwitch"

    invoke-direct {p2, v1, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p1, 0xe

    aput-object p2, v0, p1

    iget-boolean p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->taskBarGestureActive:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    new-instance p2, Lmm/f;

    const-string v1, "taskBarGestureActive"

    invoke-direct {p2, v1, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p1, 0xf

    aput-object p2, v0, p1

    iget-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->taskChangerUseCase:Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    new-instance p2, Lmm/f;

    const-string v1, "taskChangerUseCase"

    invoke-direct {p2, v1, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p1, 0x10

    aput-object p2, v0, p1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getTaskViewInteraction()Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    move-result-object p0

    new-instance p1, Lmm/f;

    const-string p2, "taskViewInteraction"

    invoke-direct {p1, p2, p0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p0, 0x11

    aput-object p1, v0, p0

    invoke-static {v0}, Lnm/u;->u0([Lmm/f;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private final getCurrentRunningTaskId()I
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/UserUnlockSource;->getUserUnlocked()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getTaskViewInteraction()Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->isAnimatingToRecents()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getHoneySpaceManager()Lcom/honeyspace/sdk/HoneySpaceManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySpaceManager;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object p0

    const-string v0, "RunningTaskId"

    invoke-static {p0, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result v1

    :cond_1
    :goto_0
    return v1
.end method

.method private final getExtraDisplayHintId(Landroid/view/MotionEvent;)I
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->deviceStateUseCase:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->getDeviceState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/entity/DeviceState;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/DeviceState;->getNaviMode()Lcom/honeyspace/sdk/NaviMode;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/NaviMode;->THREE_BUTTON:Lcom/honeyspace/sdk/NaviMode;

    if-ne v0, v1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isNavbarGone()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->deviceStateUseCase:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->getDeviceState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/entity/DeviceState;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/DeviceState;->getNaviMode()Lcom/honeyspace/sdk/NaviMode;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/sdk/NaviMode;->S_GESTURE:Lcom/honeyspace/sdk/NaviMode;

    if-ne v0, v2, :cond_6

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_LARGE_EXTRA_DISPLAY()Z

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-interface {v0, v4, p1}, Lcom/honeyspace/gesture/region/RegionManager;->getRegionType(FF)Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->BACK:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    if-ne p1, v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isDefaultKeyOrder()Z

    move-result p0

    if-eqz p0, :cond_3

    move v1, v2

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isDefaultKeyOrder()Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    move v1, v3

    :cond_3
    :goto_0
    return v1

    :cond_4
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-interface {v0, v4, p1}, Lcom/honeyspace/gesture/region/RegionManager;->getRegionType(FF)Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->BACK:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    if-ne p1, v0, :cond_6

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isDefaultKeyOrder()Z

    move-result p0

    if-eqz p0, :cond_5

    move v1, v2

    goto :goto_1

    :cond_5
    move v1, v3

    :cond_6
    :goto_1
    return v1
.end method

.method private final getHintId(Ljava/util/List;)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumer;",
            ">;)I"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    const-string v3, "Home"

    const-string v4, "Back"

    const-string v5, "Recent"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/honeyspace/gesture/GestureInputHandler$getHintId$1$1;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getTag()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2}, Lcom/honeyspace/gesture/GestureInputHandler$getHintId$1$1;-><init>(Ljava/lang/Object;)V

    new-instance v2, Lu4/o0;

    const/16 v5, 0x10

    invoke-direct {v2, v5, v4}, Lu4/o0;-><init>(ILum/c;)V

    invoke-interface {v3, v2}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getTag()Ljava/lang/String;

    move-result-object v0

    const-string v2, "RecentInputConsumer"

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v0, :cond_4

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isDefaultKeyOrder()Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    move v1, v2

    goto :goto_2

    :cond_3
    :goto_1
    move v1, v3

    goto :goto_2

    :cond_4
    invoke-virtual {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getTag()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BackInputConsumer"

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isDefaultKeyOrder()Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_5
    :goto_2
    return v1
.end method

.method private static final getHintId$lambda$2$lambda$1(Lum/c;Ljava/lang/Object;)Z
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private final getHoneySpaceManager()Lcom/honeyspace/sdk/HoneySpaceManager;
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getSpaceUtilityProvider()Ljavax/inject/Provider;

    move-result-object p0

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "spaceUtilityProvider.get()"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/common/utils/HoneySpaceUtility;

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getHoneySpaceManager$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/sdk/HoneySpaceManager;

    move-result-object p0

    return-object p0
.end method

.method private final getInputMonitor(I)Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;
    .locals 0

    if-nez p1, :cond_0

    .line 2
    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getInputMonitor()Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    move-result-object p0

    goto :goto_0

    .line 3
    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getExtraInputMonitor()Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private final getPossibleHomeQuickSwitch()Z
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/UserUnlockSource;->getUserUnlocked()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->roleComponentObserver:Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->isDefaultHome()Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    :goto_0
    move v1, v2

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getSpaceUtilityProvider()Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    const-string v3, "spaceUtilityProvider.get()"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/common/utils/HoneySpaceUtility;

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getHoneySystemController$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemController;->possibleHomeQuickSwitch()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getMinusOnePageSource()Lcom/honeyspace/gesture/datasource/MinusOnePageSource;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/datasource/MinusOnePageSource;->isMinusOnePage()Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    :goto_1
    return v1
.end method

.method private final getRecentInteraction()Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->recentInteraction$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-recentInteraction>(...)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    return-object p0
.end method

.method private final getTaskPositionEvent()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/TaskViewEvent;",
            ">;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getHoneySpaceManager()Lcom/honeyspace/sdk/HoneySpaceManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySpaceManager;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object p0

    const-string v0, "TaskPositionEvent"

    invoke-static {p0, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p0

    return-object p0
.end method

.method private final isClassicDex(Landroid/content/res/Configuration;)Z
    .locals 0

    iget p0, p1, Landroid/content/res/Configuration;->dexMode:I

    const/4 p1, 0x1

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private final isSpayRegion(Landroid/view/MotionEvent;)Z
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-interface {v0}, Lcom/honeyspace/gesture/region/RegionManager;->getRegion()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getSystemUiRepository()Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->getSpayWidth()I

    move-result p0

    invoke-interface {v0, v1, p1, p0}, Lcom/honeyspace/gesture/region/RegionManager;->getRegionType(FFI)Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->SPAY:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final onExtraDisplayInputEvent(Landroid/view/MotionEvent;)V
    .locals 12

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_LARGE_EXTRA_DISPLAY()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isShowNavigationForSubscreen()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-interface {v0, v1, v2}, Lcom/honeyspace/gesture/region/RegionManager;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->canStartSystemGestureOnExtraDisplay()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/GestureInputHandler;->getExtraDisplayHintId(Landroid/view/MotionEvent;)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->hintId:I

    new-instance v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    iget-object v3, p0, Lcom/honeyspace/gesture/GestureInputHandler;->context:Landroid/content/Context;

    iget-object v4, p0, Lcom/honeyspace/gesture/GestureInputHandler;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    iget-object v5, p0, Lcom/honeyspace/gesture/GestureInputHandler;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    iget-object v6, p0, Lcom/honeyspace/gesture/GestureInputHandler;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->deviceStateUseCase:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->getDeviceState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lcom/honeyspace/gesture/entity/DeviceState;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getInputMonitor()Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    move-result-object v8

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getKeyInjector()Lcom/honeyspace/gesture/keyinject/KeyInjector;

    move-result-object v9

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object v10

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getRecentTasks()Lg5/d;

    move-result-object v11

    move-object v1, v0

    invoke-direct/range {v1 .. v11}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/gesture/entity/DeviceState;Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;Lcom/honeyspace/gesture/keyinject/KeyInjector;Lcom/honeyspace/gesture/utils/Vibrator;Lg5/d;)V

    iput-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->extraDisplayInputHandler:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->extraDisplayInputHandler:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getGestureHintHelper()Lcom/honeyspace/gesture/hint/GestureHintHelper;

    move-result-object v1

    iget v2, p0, Lcom/honeyspace/gesture/GestureInputHandler;->hintId:I

    invoke-virtual {v1, v2, p1}, Lcom/honeyspace/gesture/hint/GestureHintHelper;->onMotionEvent(ILandroid/view/MotionEvent;)V

    invoke-virtual {v0, p1}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->onMotionEvent(Landroid/view/MotionEvent;)V

    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->extraDisplayInputHandler:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;

    :goto_0
    return-void
.end method

.method private final onTouchpadEventWithThreeFinger(Z)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->animationSession:Lcom/honeyspace/gesture/session/AnimationSession;

    if-eqz v0, :cond_1

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/session/Session;->setAlreadyClosed(Z)V

    goto :goto_0

    :cond_0
    const-string p0, "animationSession"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    new-instance v0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;

    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->deviceStateUseCase:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->getDeviceState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/gesture/entity/DeviceState;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/DeviceState;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v1

    invoke-direct {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getCurrentRunningTaskId()I

    move-result v2

    invoke-direct {v0, p1, v1, v2}, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;-><init>(ZLandroid/graphics/Point;I)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/GestureInputHandler;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    return-void
.end method

.method private final toggleRecents()V
    .locals 3

    const-string v0, "toggleRecents() called"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isRecentsTaks()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "already toptask is recents"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->animationSession:Lcom/honeyspace/gesture/session/AnimationSession;

    if-eqz v0, :cond_2

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/session/Session;->setAlreadyClosed(Z)V

    goto :goto_0

    :cond_1
    const-string p0, "animationSession"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getTaskBooster()Lcom/honeyspace/common/boost/TaskBooster;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/boost/TaskBooster;->boost()V

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->taskId()I

    move-result v0

    new-instance v1, Lcom/honeyspace/gesture/entity/ActionEvent$StartRecentsToggle;

    iget-object v2, p0, Lcom/honeyspace/gesture/GestureInputHandler;->deviceStateUseCase:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->getDeviceState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/gesture/entity/DeviceState;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/entity/DeviceState;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/honeyspace/gesture/entity/ActionEvent$StartRecentsToggle;-><init>(ILandroid/graphics/Point;)V

    invoke-virtual {p0, v1}, Lcom/honeyspace/gesture/GestureInputHandler;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isHomeTask()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getRecentInteraction()Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->prepareToggleHomeToRecents()V

    :cond_3
    return-void
.end method


# virtual methods
.method public final dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 5

    const-string v0, "pw"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "args"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "GestureInputHandler:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getRecentInteraction()Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  recentInteraction="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-interface {v0}, Lcom/honeyspace/gesture/region/RegionManager;->getRegion()Landroid/graphics/RectF;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-interface {v1}, Lcom/honeyspace/gesture/region/RegionManager;->getInsensitiveRegion()Landroid/graphics/RectF;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "  regionManager="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->deviceStateUseCase:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->getDeviceState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  deviceState="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    array-length v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    aget-object v3, p2, v2

    const-string v4, "--liveTileOn"

    invoke-static {v3, v4, v1}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "set live tile On"

    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/honeyspace/gesture/GestureInputHandler;->dontFinishByCommand:Z

    :cond_0
    const-string v4, "--liveTileOff"

    invoke-static {v3, v4, v1}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "set live tile Off"

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iput-boolean v1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->dontFinishByCommand:Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    iget-object p2, p0, Lcom/honeyspace/gesture/GestureInputHandler;->inputSession:Lcom/honeyspace/gesture/session/InputSession;

    if-eqz p2, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getInputSession()Lcom/honeyspace/gesture/session/InputSession;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/honeyspace/gesture/session/InputSession;->dump(Ljava/io/PrintWriter;)V

    :cond_3
    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->animationSession:Lcom/honeyspace/gesture/session/AnimationSession;

    if-eqz p0, :cond_4

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/session/AnimationSession;->dump(Ljava/io/PrintWriter;)V

    :cond_4
    return-void
.end method

.method public final getAnimationSessionProvider()Ljavax/inject/Provider;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/session/AnimationSession;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->animationSessionProvider:Ljavax/inject/Provider;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "animationSessionProvider"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getApplicationScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->applicationScope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getExtraInputMonitor()Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->extraInputMonitor:Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "extraInputMonitor"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getGestureHintHelper()Lcom/honeyspace/gesture/hint/GestureHintHelper;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->gestureHintHelper:Lcom/honeyspace/gesture/hint/GestureHintHelper;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "gestureHintHelper"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getInputConsumerFactory()Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->inputConsumerFactory:Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "inputConsumerFactory"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getInputMonitor()Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->inputMonitor:Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "inputMonitor"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getInputSession()Lcom/honeyspace/gesture/session/InputSession;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->inputSession:Lcom/honeyspace/gesture/session/InputSession;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "inputSession"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getKeyInjector()Lcom/honeyspace/gesture/keyinject/KeyInjector;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->keyInjector:Lcom/honeyspace/gesture/keyinject/KeyInjector;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "keyInjector"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getMinusOnePageSource()Lcom/honeyspace/gesture/datasource/MinusOnePageSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->minusOnePageSource:Lcom/honeyspace/gesture/datasource/MinusOnePageSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "minusOnePageSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getRecentInteractionProvider()Ljavax/inject/Provider;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->recentInteractionProvider:Ljavax/inject/Provider;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "recentInteractionProvider"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getRecentTasks()Lg5/d;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->recentTasks:Lg5/d;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "recentTasks"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getRefreshRateSource()Lcom/honeyspace/transition/datasource/RefreshRateSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->refreshRateSource:Lcom/honeyspace/transition/datasource/RefreshRateSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "refreshRateSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->scope:Lkotlinx/coroutines/CoroutineScope;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "scope"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getSettledListener()Lcom/honeyspace/gesture/session/SettledListener;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->settledListener:Lcom/honeyspace/gesture/session/SettledListener;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "settledListener"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getSpaceUtilityProvider()Ljavax/inject/Provider;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/HoneySpaceUtility;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->spaceUtilityProvider:Ljavax/inject/Provider;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "spaceUtilityProvider"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getSystemUiProxy()Lcom/honeyspace/sdk/systemui/SystemUiProxy;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "systemUiProxy"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getSystemUiRepository()Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->systemUiRepository:Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "systemUiRepository"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTaskBooster()Lcom/honeyspace/common/boost/TaskBooster;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->taskBooster:Lcom/honeyspace/common/boost/TaskBooster;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "taskBooster"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getTaskViewInteraction()Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "taskViewInteraction"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "vibrator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final init(Lkotlinx/coroutines/CoroutineScope;)V
    .locals 14

    const-string v0, "lifecycleScope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/GestureInputHandler;->setScope(Lkotlinx/coroutines/CoroutineScope;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->deviceStateUseCase:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->getDeviceState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    new-instance v0, Lcom/honeyspace/gesture/GestureInputHandler$init$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/honeyspace/gesture/GestureInputHandler$init$1;-><init>(Lcom/honeyspace/gesture/GestureInputHandler;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v0}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lcom/honeyspace/gesture/GestureInputHandler$init$2;

    invoke-direct {v5, p0, v1}, Lcom/honeyspace/gesture/GestureInputHandler$init$2;-><init>(Lcom/honeyspace/gesture/GestureInputHandler;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    new-instance v11, Lcom/honeyspace/gesture/GestureInputHandler$init$3;

    invoke-direct {v11, p0, v1}, Lcom/honeyspace/gesture/GestureInputHandler$init$3;-><init>(Lcom/honeyspace/gesture/GestureInputHandler;Lkotlin/coroutines/Continuation;)V

    const/4 v12, 0x3

    const/4 v13, 0x0

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    new-instance v5, Lcom/honeyspace/gesture/GestureInputHandler$init$4;

    invoke-direct {v5, p0, v1}, Lcom/honeyspace/gesture/GestureInputHandler$init$4;-><init>(Lcom/honeyspace/gesture/GestureInputHandler;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V
    .locals 9

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->animationSession:Lcom/honeyspace/gesture/session/AnimationSession;

    const-string v1, "animationSession"

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/gesture/session/Session;->getAlreadyClosed()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->animationSession:Lcom/honeyspace/gesture/session/AnimationSession;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/session/Session;->getClosed()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_0
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getAnimationSessionProvider()Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/honeyspace/gesture/session/AnimationSession;

    iget-boolean v4, p0, Lcom/honeyspace/gesture/GestureInputHandler;->dontFinishByCommand:Z

    invoke-virtual {v3, v4}, Lcom/honeyspace/gesture/session/AnimationSession;->setDontFinishByCommand(Z)V

    const-string v3, "animationSessionProvider\u2026shByCommand\n            }"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/gesture/session/AnimationSession;

    iput-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->animationSession:Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/session/Session;->open()V

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->animationSession:Lcom/honeyspace/gesture/session/AnimationSession;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/honeyspace/gesture/session/Session;->getSessionScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$3;

    invoke-direct {v6, p0, p1, v2}, Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$3;-><init>(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/entity/ActionEvent;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->animationSession:Lcom/honeyspace/gesture/session/AnimationSession;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/honeyspace/gesture/session/Session;->getSessionScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler;->animationSession:Lcom/honeyspace/gesture/session/AnimationSession;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/gesture/session/Session;->getAlreadyClosed()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v3, p0, Lcom/honeyspace/gesture/GestureInputHandler;->applicationScope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, p0, Lcom/honeyspace/gesture/GestureInputHandler;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v5, 0x0

    new-instance v6, Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$4;

    invoke-direct {v6, p1, p0, v2}, Lcom/honeyspace/gesture/GestureInputHandler$onActionEvent$4;-><init>(Lcom/honeyspace/gesture/entity/ActionEvent;Lcom/honeyspace/gesture/GestureInputHandler;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_1

    :cond_4
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    :goto_1
    return-void

    :cond_6
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_7
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final onInputEvent(ILandroid/view/InputEvent;)V
    .locals 19

    move-object/from16 v13, p0

    move/from16 v14, p1

    move-object/from16 v15, p2

    const-string v0, "event"

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, v15, Landroid/view/MotionEvent;

    if-eqz v0, :cond_a

    move-object v12, v15

    check-cast v12, Landroid/view/MotionEvent;

    invoke-virtual {v12}, Landroid/view/MotionEvent;->getFlags()I

    move-result v0

    const/high16 v1, 0x20000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v11, 0x1

    if-ne v14, v11, :cond_1

    invoke-direct {v13, v12}, Lcom/honeyspace/gesture/GestureInputHandler;->onExtraDisplayInputEvent(Landroid/view/MotionEvent;)V

    return-void

    :cond_1
    iget-object v0, v13, Lcom/honeyspace/gesture/GestureInputHandler;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    const-string v1, "context.resources.configuration"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v13, v0}, Lcom/honeyspace/gesture/GestureInputHandler;->isClassicDex(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    :cond_2
    invoke-virtual {v12}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getInputConsumerFactory()Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;

    move-result-object v0

    invoke-direct {v13, v14, v12}, Lcom/honeyspace/gesture/GestureInputHandler;->createCurrentBreadCrumbs(ILandroid/view/MotionEvent;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->create(Ljava/util/Map;)Ljava/util/List;

    move-result-object v4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "inputConsumers = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {v13, v4}, Lcom/honeyspace/gesture/GestureInputHandler;->getHintId(Ljava/util/List;)I

    move-result v0

    iput v0, v13, Lcom/honeyspace/gesture/GestureInputHandler;->hintId:I

    new-instance v10, Lcom/honeyspace/gesture/session/InputSession;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    iget-object v2, v13, Lcom/honeyspace/gesture/GestureInputHandler;->context:Landroid/content/Context;

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/gesture/GestureInputHandler;->getInputMonitor(I)Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    move-result-object v3

    iget-object v0, v13, Lcom/honeyspace/gesture/GestureInputHandler;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    invoke-interface {v0}, Lcom/honeyspace/gesture/region/RegionManager;->getRegionPosition()Lcom/honeyspace/gesture/region/RegionPosition;

    move-result-object v6

    iget-object v0, v13, Lcom/honeyspace/gesture/GestureInputHandler;->deviceStateUseCase:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->getDeviceState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/gesture/entity/DeviceState;

    iget-object v0, v13, Lcom/honeyspace/gesture/GestureInputHandler;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->taskbarSize()I

    move-result v8

    invoke-direct {v13, v12}, Lcom/honeyspace/gesture/GestureInputHandler;->isSpayRegion(Landroid/view/MotionEvent;)Z

    move-result v9

    iget-object v5, v13, Lcom/honeyspace/gesture/GestureInputHandler;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    iget-object v0, v13, Lcom/honeyspace/gesture/GestureInputHandler;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isOverviewDisabled()Z

    move-result v16

    move-object v0, v10

    move-object/from16 v17, v5

    move-object/from16 v5, p0

    move-object v15, v10

    move-object/from16 v10, p0

    move-object/from16 v11, v17

    move-object/from16 v18, v12

    move/from16 v12, v16

    invoke-direct/range {v0 .. v12}, Lcom/honeyspace/gesture/session/InputSession;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;Ljava/util/List;Lcom/honeyspace/gesture/session/ActionListener;Lcom/honeyspace/gesture/region/RegionPosition;Lcom/honeyspace/gesture/entity/DeviceState;IZLcom/honeyspace/gesture/session/SettledListener;Lcom/honeyspace/common/utils/UserUnlockSource;Z)V

    invoke-virtual {v13, v15}, Lcom/honeyspace/gesture/GestureInputHandler;->setInputSession(Lcom/honeyspace/gesture/session/InputSession;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getInputSession()Lcom/honeyspace/gesture/session/InputSession;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/session/InputSession;->getHasValidInputConsumer()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getTaskBooster()Lcom/honeyspace/common/boost/TaskBooster;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/boost/TaskBooster;->start()V

    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getInputSession()Lcom/honeyspace/gesture/session/InputSession;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/session/Session;->open()V

    iget-object v0, v13, Lcom/honeyspace/gesture/GestureInputHandler;->animationSession:Lcom/honeyspace/gesture/session/AnimationSession;

    if-eqz v0, :cond_6

    if-eqz v0, :cond_4

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/session/Session;->setAlreadyClosed(Z)V

    goto :goto_0

    :cond_4
    const-string v0, "animationSession"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_5
    move-object/from16 v18, v12

    :cond_6
    :goto_0
    iget-object v0, v13, Lcom/honeyspace/gesture/GestureInputHandler;->inputSession:Lcom/honeyspace/gesture/session/InputSession;

    if-nez v0, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "not isInitialized: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_7
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getInputSession()Lcom/honeyspace/gesture/session/InputSession;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/session/InputSession;->getHasValidInputConsumer()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getTaskBooster()Lcom/honeyspace/common/boost/TaskBooster;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/boost/TaskBooster;->keepBoosting()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getGestureHintHelper()Lcom/honeyspace/gesture/hint/GestureHintHelper;

    move-result-object v0

    iget v1, v13, Lcom/honeyspace/gesture/GestureInputHandler;->hintId:I

    move-object/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/gesture/hint/GestureHintHelper;->onMotionEvent(ILandroid/view/MotionEvent;)V

    goto :goto_1

    :cond_8
    move-object/from16 v2, v18

    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getInputSession()Lcom/honeyspace/gesture/session/InputSession;

    move-result-object v0

    iget v1, v13, Lcom/honeyspace/gesture/GestureInputHandler;->hintId:I

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/gesture/session/InputSession;->onMotionEvent(ILandroid/view/MotionEvent;)V

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_9

    const/4 v1, 0x3

    if-eq v0, v1, :cond_9

    goto :goto_2

    :cond_9
    const-string v0, "reset"

    invoke-static {v13, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getInputSession()Lcom/honeyspace/gesture/session/InputSession;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/session/Session;->close()V

    :cond_a
    :goto_2
    return-void
.end method

.method public onSettledEvent(Lcom/honeyspace/gesture/entity/SettledEvent;)V
    .locals 7

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/GestureInputHandler$onSettledEvent$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/gesture/GestureInputHandler$onSettledEvent$1;-><init>(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/entity/SettledEvent;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final setAnimationSessionProvider(Ljavax/inject/Provider;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/session/AnimationSession;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->animationSessionProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public final setExtraInputMonitor(Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->extraInputMonitor:Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    return-void
.end method

.method public final setExtraMonitor(Lcom/android/systemui/shared/system/InputMonitorCompat;Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;)V
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getExtraInputMonitor()Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;->bind(Lcom/android/systemui/shared/system/InputMonitorCompat;Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;)V

    return-void
.end method

.method public final setGestureHintHelper(Lcom/honeyspace/gesture/hint/GestureHintHelper;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->gestureHintHelper:Lcom/honeyspace/gesture/hint/GestureHintHelper;

    return-void
.end method

.method public final setInputConsumerFactory(Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->inputConsumerFactory:Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;

    return-void
.end method

.method public final setInputMonitor(Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->inputMonitor:Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    return-void
.end method

.method public final setInputSession(Lcom/honeyspace/gesture/session/InputSession;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->inputSession:Lcom/honeyspace/gesture/session/InputSession;

    return-void
.end method

.method public final setKeyInjector(Lcom/honeyspace/gesture/keyinject/KeyInjector;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->keyInjector:Lcom/honeyspace/gesture/keyinject/KeyInjector;

    return-void
.end method

.method public final setMinusOnePageSource(Lcom/honeyspace/gesture/datasource/MinusOnePageSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->minusOnePageSource:Lcom/honeyspace/gesture/datasource/MinusOnePageSource;

    return-void
.end method

.method public final setMonitor(Lcom/android/systemui/shared/system/InputMonitorCompat;Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;)V
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getInputMonitor()Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;->bind(Lcom/android/systemui/shared/system/InputMonitorCompat;Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;)V

    return-void
.end method

.method public final setRecentInteractionProvider(Ljavax/inject/Provider;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->recentInteractionProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public final setRecentTasks(Lg5/d;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->recentTasks:Lg5/d;

    return-void
.end method

.method public final setRefreshRateSource(Lcom/honeyspace/transition/datasource/RefreshRateSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->refreshRateSource:Lcom/honeyspace/transition/datasource/RefreshRateSource;

    return-void
.end method

.method public final setScope(Lkotlinx/coroutines/CoroutineScope;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method

.method public final setSettledListener(Lcom/honeyspace/gesture/session/SettledListener;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->settledListener:Lcom/honeyspace/gesture/session/SettledListener;

    return-void
.end method

.method public final setSpaceUtilityProvider(Ljavax/inject/Provider;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/HoneySpaceUtility;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->spaceUtilityProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public final setSystemUiProxy(Lcom/honeyspace/sdk/systemui/SystemUiProxy;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    return-void
.end method

.method public final setSystemUiRepository(Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->systemUiRepository:Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;

    return-void
.end method

.method public final setTaskBooster(Lcom/honeyspace/common/boost/TaskBooster;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->taskBooster:Lcom/honeyspace/common/boost/TaskBooster;

    return-void
.end method

.method public final setTaskViewInteraction(Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    return-void
.end method

.method public final setVibrator(Lcom/honeyspace/gesture/utils/Vibrator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    return-void
.end method
