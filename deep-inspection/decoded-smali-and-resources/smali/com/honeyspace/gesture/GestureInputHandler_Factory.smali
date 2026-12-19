.class public final Lcom/honeyspace/gesture/GestureInputHandler_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/gesture/GestureInputHandler;",
        ">;"
    }
.end annotation


# instance fields
.field private final animationSessionProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/session/AnimationSession;",
            ">;"
        }
    .end annotation
.end field

.field private final applicationScopeProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;"
        }
    .end annotation
.end field

.field private final contextProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private final deviceStateUseCaseProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;",
            ">;"
        }
    .end annotation
.end field

.field private final extraInputMonitorProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;",
            ">;"
        }
    .end annotation
.end field

.field private final gestureHintHelperProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/hint/GestureHintHelper;",
            ">;"
        }
    .end annotation
.end field

.field private final globalSettingsDataSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            ">;"
        }
    .end annotation
.end field

.field private final inputConsumerFactoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;",
            ">;"
        }
    .end annotation
.end field

.field private final inputMonitorProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;",
            ">;"
        }
    .end annotation
.end field

.field private final keyInjectorProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/keyinject/KeyInjector;",
            ">;"
        }
    .end annotation
.end field

.field private final mainDispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;"
        }
    .end annotation
.end field

.field private final mainImmediateDispatcherProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;"
        }
    .end annotation
.end field

.field private final minusOnePageSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/datasource/MinusOnePageSource;",
            ">;"
        }
    .end annotation
.end field

.field private final overviewEventSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/OverviewEventSource;",
            ">;"
        }
    .end annotation
.end field

.field private final recentInteractionProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;",
            ">;"
        }
    .end annotation
.end field

.field private final recentTasksProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lg5/d;",
            ">;"
        }
    .end annotation
.end field

.field private final refreshRateSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/transition/datasource/RefreshRateSource;",
            ">;"
        }
    .end annotation
.end field

.field private final regionManagerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/region/RegionManager;",
            ">;"
        }
    .end annotation
.end field

.field private final roleComponentObserverProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/RoleComponentObserver;",
            ">;"
        }
    .end annotation
.end field

.field private final settledListenerProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/session/SettledListener;",
            ">;"
        }
    .end annotation
.end field

.field private final spaceUtilityProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/HoneySpaceUtility;",
            ">;"
        }
    .end annotation
.end field

.field private final systemGestureUseCaseProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;",
            ">;"
        }
    .end annotation
.end field

.field private final systemUiProxyProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/systemui/SystemUiProxy;",
            ">;"
        }
    .end annotation
.end field

.field private final systemUiRepositoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;",
            ">;"
        }
    .end annotation
.end field

.field private final taskBoosterProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/boost/TaskBooster;",
            ">;"
        }
    .end annotation
.end field

.field private final taskChangerUseCaseProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;",
            ">;"
        }
    .end annotation
.end field

.field private final taskViewInteractionProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;",
            ">;"
        }
    .end annotation
.end field

.field private final topTaskUseCaseProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/TopTaskUseCase;",
            ">;"
        }
    .end annotation
.end field

.field private final userUnlockRepositoryProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/UserUnlockRepository;",
            ">;"
        }
    .end annotation
.end field

.field private final userUnlockSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/UserUnlockSource;",
            ">;"
        }
    .end annotation
.end field

.field private final vibratorProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/Vibrator;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/region/RegionManager;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/TopTaskUseCase;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/UserUnlockRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/UserUnlockSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/RoleComponentObserver;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/OverviewEventSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/systemui/SystemUiProxy;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/boost/TaskBooster;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/session/AnimationSession;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/HoneySpaceUtility;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/transition/datasource/RefreshRateSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/datasource/MinusOnePageSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/hint/GestureHintHelper;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/keyinject/KeyInjector;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/Vibrator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/session/SettledListener;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lg5/d;",
            ">;)V"
        }
    .end annotation

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->contextProvider:Ljavax/inject/Provider;

    move-object v1, p2

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->applicationScopeProvider:Ljavax/inject/Provider;

    move-object v1, p3

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->mainImmediateDispatcherProvider:Ljavax/inject/Provider;

    move-object v1, p4

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->mainDispatcherProvider:Ljavax/inject/Provider;

    move-object v1, p5

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->deviceStateUseCaseProvider:Ljavax/inject/Provider;

    move-object v1, p6

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->regionManagerProvider:Ljavax/inject/Provider;

    move-object v1, p7

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->systemGestureUseCaseProvider:Ljavax/inject/Provider;

    move-object v1, p8

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->topTaskUseCaseProvider:Ljavax/inject/Provider;

    move-object v1, p9

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->userUnlockRepositoryProvider:Ljavax/inject/Provider;

    move-object v1, p10

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->userUnlockSourceProvider:Ljavax/inject/Provider;

    move-object v1, p11

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->globalSettingsDataSourceProvider:Ljavax/inject/Provider;

    move-object v1, p12

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->taskChangerUseCaseProvider:Ljavax/inject/Provider;

    move-object v1, p13

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->roleComponentObserverProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p14

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->overviewEventSourceProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p15

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->inputMonitorProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->extraInputMonitorProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->inputConsumerFactoryProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p18

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->systemUiProxyProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->systemUiRepositoryProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->taskBoosterProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p21

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->animationSessionProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p22

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->taskViewInteractionProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p23

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->recentInteractionProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p24

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->spaceUtilityProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p25

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->refreshRateSourceProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p26

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->minusOnePageSourceProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p27

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->gestureHintHelperProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p28

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->keyInjectorProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p29

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->vibratorProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p30

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->settledListenerProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p31

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->recentTasksProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Lcom/honeyspace/gesture/GestureInputHandler_Factory;
    .locals 33
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/inject/Provider<",
            "Landroid/content/Context;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineScope;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lkotlinx/coroutines/CoroutineDispatcher;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/region/RegionManager;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/TopTaskUseCase;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/UserUnlockRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/UserUnlockSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/RoleComponentObserver;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/OverviewEventSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/systemui/SystemUiProxy;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/boost/TaskBooster;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/session/AnimationSession;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/HoneySpaceUtility;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/transition/datasource/RefreshRateSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/datasource/MinusOnePageSource;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/hint/GestureHintHelper;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/keyinject/KeyInjector;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/Vibrator;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/session/SettledListener;",
            ">;",
            "Ljavax/inject/Provider<",
            "Lg5/d;",
            ">;)",
            "Lcom/honeyspace/gesture/GestureInputHandler_Factory;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move-object/from16 v14, p13

    move-object/from16 v15, p14

    move-object/from16 v16, p15

    move-object/from16 v17, p16

    move-object/from16 v18, p17

    move-object/from16 v19, p18

    move-object/from16 v20, p19

    move-object/from16 v21, p20

    move-object/from16 v22, p21

    move-object/from16 v23, p22

    move-object/from16 v24, p23

    move-object/from16 v25, p24

    move-object/from16 v26, p25

    move-object/from16 v27, p26

    move-object/from16 v28, p27

    move-object/from16 v29, p28

    move-object/from16 v30, p29

    move-object/from16 v31, p30

    new-instance v32, Lcom/honeyspace/gesture/GestureInputHandler_Factory;

    move-object/from16 v0, v32

    invoke-direct/range {v0 .. v31}, Lcom/honeyspace/gesture/GestureInputHandler_Factory;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v32
.end method

.method public static newInstance(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;Lcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/repository/UserUnlockRepository;Lcom/honeyspace/common/utils/UserUnlockSource;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;Lcom/honeyspace/gesture/utils/RoleComponentObserver;Lcom/honeyspace/sdk/source/OverviewEventSource;)Lcom/honeyspace/gesture/GestureInputHandler;
    .locals 16

    new-instance v15, Lcom/honeyspace/gesture/GestureInputHandler;

    move-object v0, v15

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move-object/from16 v14, p13

    invoke-direct/range {v0 .. v14}, Lcom/honeyspace/gesture/GestureInputHandler;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;Lcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/repository/UserUnlockRepository;Lcom/honeyspace/common/utils/UserUnlockSource;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;Lcom/honeyspace/gesture/utils/RoleComponentObserver;Lcom/honeyspace/sdk/source/OverviewEventSource;)V

    return-object v15
.end method


# virtual methods
.method public get()Lcom/honeyspace/gesture/GestureInputHandler;
    .locals 15

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->contextProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/content/Context;

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->applicationScopeProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->mainImmediateDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->mainDispatcherProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->deviceStateUseCaseProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->regionManagerProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/honeyspace/gesture/region/RegionManager;

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->systemGestureUseCaseProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->topTaskUseCaseProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->userUnlockRepositoryProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/gesture/repository/UserUnlockRepository;

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->userUnlockSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/honeyspace/common/utils/UserUnlockSource;

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->globalSettingsDataSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->taskChangerUseCaseProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->roleComponentObserverProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->overviewEventSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lcom/honeyspace/sdk/source/OverviewEventSource;

    invoke-static/range {v1 .. v14}, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->newInstance(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;Lcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/repository/UserUnlockRepository;Lcom/honeyspace/common/utils/UserUnlockSource;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;Lcom/honeyspace/gesture/utils/RoleComponentObserver;Lcom/honeyspace/sdk/source/OverviewEventSource;)Lcom/honeyspace/gesture/GestureInputHandler;

    move-result-object v0

    .line 3
    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->inputMonitorProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectInputMonitor(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;)V

    .line 4
    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->extraInputMonitorProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectExtraInputMonitor(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;)V

    .line 5
    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->inputConsumerFactoryProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectInputConsumerFactory(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;)V

    .line 6
    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->systemUiProxyProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectSystemUiProxy(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/sdk/systemui/SystemUiProxy;)V

    .line 7
    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->systemUiRepositoryProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectSystemUiRepository(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;)V

    .line 8
    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->taskBoosterProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/boost/TaskBooster;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectTaskBooster(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/common/boost/TaskBooster;)V

    .line 9
    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->animationSessionProvider:Ljavax/inject/Provider;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectAnimationSessionProvider(Lcom/honeyspace/gesture/GestureInputHandler;Ljavax/inject/Provider;)V

    .line 10
    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->taskViewInteractionProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectTaskViewInteraction(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;)V

    .line 11
    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->recentInteractionProvider:Ljavax/inject/Provider;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectRecentInteractionProvider(Lcom/honeyspace/gesture/GestureInputHandler;Ljavax/inject/Provider;)V

    .line 12
    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->spaceUtilityProvider:Ljavax/inject/Provider;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectSpaceUtilityProvider(Lcom/honeyspace/gesture/GestureInputHandler;Ljavax/inject/Provider;)V

    .line 13
    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->refreshRateSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/transition/datasource/RefreshRateSource;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectRefreshRateSource(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/transition/datasource/RefreshRateSource;)V

    .line 14
    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->minusOnePageSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/gesture/datasource/MinusOnePageSource;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectMinusOnePageSource(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/datasource/MinusOnePageSource;)V

    .line 15
    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->gestureHintHelperProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/gesture/hint/GestureHintHelper;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectGestureHintHelper(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/hint/GestureHintHelper;)V

    .line 16
    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->keyInjectorProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/gesture/keyinject/KeyInjector;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectKeyInjector(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/keyinject/KeyInjector;)V

    .line 17
    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->vibratorProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/gesture/utils/Vibrator;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectVibrator(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/utils/Vibrator;)V

    .line 18
    iget-object v1, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->settledListenerProvider:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/gesture/session/SettledListener;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectSettledListener(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/session/SettledListener;)V

    .line 19
    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->recentTasksProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lg5/d;

    invoke-static {v0, p0}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectRecentTasks(Lcom/honeyspace/gesture/GestureInputHandler;Lg5/d;)V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->get()Lcom/honeyspace/gesture/GestureInputHandler;

    move-result-object p0

    return-object p0
.end method
