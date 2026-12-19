.class public final Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/MembersInjector;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/MembersInjector<",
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

.field private final minusOnePageSourceProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/datasource/MinusOnePageSource;",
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

.field private final taskViewInteractionProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;",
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
.method public constructor <init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->inputMonitorProvider:Ljavax/inject/Provider;

    move-object v1, p2

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->extraInputMonitorProvider:Ljavax/inject/Provider;

    move-object v1, p3

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->inputConsumerFactoryProvider:Ljavax/inject/Provider;

    move-object v1, p4

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->systemUiProxyProvider:Ljavax/inject/Provider;

    move-object v1, p5

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->systemUiRepositoryProvider:Ljavax/inject/Provider;

    move-object v1, p6

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->taskBoosterProvider:Ljavax/inject/Provider;

    move-object v1, p7

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->animationSessionProvider:Ljavax/inject/Provider;

    move-object v1, p8

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->taskViewInteractionProvider:Ljavax/inject/Provider;

    move-object v1, p9

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->recentInteractionProvider:Ljavax/inject/Provider;

    move-object v1, p10

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->spaceUtilityProvider:Ljavax/inject/Provider;

    move-object v1, p11

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->refreshRateSourceProvider:Ljavax/inject/Provider;

    move-object v1, p12

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->minusOnePageSourceProvider:Ljavax/inject/Provider;

    move-object v1, p13

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->gestureHintHelperProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p14

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->keyInjectorProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p15

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->vibratorProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->settledListenerProvider:Ljavax/inject/Provider;

    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->recentTasksProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static create(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)Ldagger/MembersInjector;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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
            "Ldagger/MembersInjector<",
            "Lcom/honeyspace/gesture/GestureInputHandler;",
            ">;"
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

    new-instance v18, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;

    move-object/from16 v0, v18

    invoke-direct/range {v0 .. v17}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;-><init>(Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;Ljavax/inject/Provider;)V

    return-object v18
.end method

.method public static injectAnimationSessionProvider(Lcom/honeyspace/gesture/GestureInputHandler;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/GestureInputHandler;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/session/AnimationSession;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->animationSessionProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static injectExtraInputMonitor(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->extraInputMonitor:Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    return-void
.end method

.method public static injectGestureHintHelper(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/hint/GestureHintHelper;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->gestureHintHelper:Lcom/honeyspace/gesture/hint/GestureHintHelper;

    return-void
.end method

.method public static injectInputConsumerFactory(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->inputConsumerFactory:Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;

    return-void
.end method

.method public static injectInputMonitor(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->inputMonitor:Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    return-void
.end method

.method public static injectKeyInjector(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/keyinject/KeyInjector;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->keyInjector:Lcom/honeyspace/gesture/keyinject/KeyInjector;

    return-void
.end method

.method public static injectMinusOnePageSource(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/datasource/MinusOnePageSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->minusOnePageSource:Lcom/honeyspace/gesture/datasource/MinusOnePageSource;

    return-void
.end method

.method public static injectRecentInteractionProvider(Lcom/honeyspace/gesture/GestureInputHandler;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/GestureInputHandler;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->recentInteractionProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static injectRecentTasks(Lcom/honeyspace/gesture/GestureInputHandler;Lg5/d;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->recentTasks:Lg5/d;

    return-void
.end method

.method public static injectRefreshRateSource(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/transition/datasource/RefreshRateSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->refreshRateSource:Lcom/honeyspace/transition/datasource/RefreshRateSource;

    return-void
.end method

.method public static injectSettledListener(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/session/SettledListener;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->settledListener:Lcom/honeyspace/gesture/session/SettledListener;

    return-void
.end method

.method public static injectSpaceUtilityProvider(Lcom/honeyspace/gesture/GestureInputHandler;Ljavax/inject/Provider;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/GestureInputHandler;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/utils/HoneySpaceUtility;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->spaceUtilityProvider:Ljavax/inject/Provider;

    return-void
.end method

.method public static injectSystemUiProxy(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/sdk/systemui/SystemUiProxy;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->systemUiProxy:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    return-void
.end method

.method public static injectSystemUiRepository(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->systemUiRepository:Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;

    return-void
.end method

.method public static injectTaskBooster(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/common/boost/TaskBooster;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->taskBooster:Lcom/honeyspace/common/boost/TaskBooster;

    return-void
.end method

.method public static injectTaskViewInteraction(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->taskViewInteraction:Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    return-void
.end method

.method public static injectVibrator(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/utils/Vibrator;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    return-void
.end method


# virtual methods
.method public injectMembers(Lcom/honeyspace/gesture/GestureInputHandler;)V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->inputMonitorProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectInputMonitor(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->extraInputMonitorProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectExtraInputMonitor(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;)V

    .line 4
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->inputConsumerFactoryProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectInputConsumerFactory(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;)V

    .line 5
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->systemUiProxyProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectSystemUiProxy(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/sdk/systemui/SystemUiProxy;)V

    .line 6
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->systemUiRepositoryProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectSystemUiRepository(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;)V

    .line 7
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->taskBoosterProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/boost/TaskBooster;

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectTaskBooster(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/common/boost/TaskBooster;)V

    .line 8
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->animationSessionProvider:Ljavax/inject/Provider;

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectAnimationSessionProvider(Lcom/honeyspace/gesture/GestureInputHandler;Ljavax/inject/Provider;)V

    .line 9
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->taskViewInteractionProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectTaskViewInteraction(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;)V

    .line 10
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->recentInteractionProvider:Ljavax/inject/Provider;

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectRecentInteractionProvider(Lcom/honeyspace/gesture/GestureInputHandler;Ljavax/inject/Provider;)V

    .line 11
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->spaceUtilityProvider:Ljavax/inject/Provider;

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectSpaceUtilityProvider(Lcom/honeyspace/gesture/GestureInputHandler;Ljavax/inject/Provider;)V

    .line 12
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->refreshRateSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/transition/datasource/RefreshRateSource;

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectRefreshRateSource(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/transition/datasource/RefreshRateSource;)V

    .line 13
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->minusOnePageSourceProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/datasource/MinusOnePageSource;

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectMinusOnePageSource(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/datasource/MinusOnePageSource;)V

    .line 14
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->gestureHintHelperProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/hint/GestureHintHelper;

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectGestureHintHelper(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/hint/GestureHintHelper;)V

    .line 15
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->keyInjectorProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/keyinject/KeyInjector;

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectKeyInjector(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/keyinject/KeyInjector;)V

    .line 16
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->vibratorProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/utils/Vibrator;

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectVibrator(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/utils/Vibrator;)V

    .line 17
    iget-object v0, p0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->settledListenerProvider:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/session/SettledListener;

    invoke-static {p1, v0}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectSettledListener(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/session/SettledListener;)V

    .line 18
    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->recentTasksProvider:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lg5/d;

    invoke-static {p1, p0}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectRecentTasks(Lcom/honeyspace/gesture/GestureInputHandler;Lg5/d;)V

    return-void
.end method

.method public bridge synthetic injectMembers(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/gesture/GestureInputHandler;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectMembers(Lcom/honeyspace/gesture/GestureInputHandler;)V

    return-void
.end method
