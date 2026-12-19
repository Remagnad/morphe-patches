.class public abstract Lll/a;
.super Landroidx/lifecycle/LifecycleService;
.source "SourceFile"

# interfaces
.implements Ldagger/hilt/internal/GeneratedComponentManagerHolder;


# instance fields
.field public volatile e:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

.field public final h:Ljava/lang/Object;

.field public i:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroidx/lifecycle/LifecycleService;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lll/a;->h:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lll/a;->i:Z

    return-void
.end method


# virtual methods
.method public final componentManager()Ldagger/hilt/internal/GeneratedComponentManager;
    .locals 2

    iget-object v0, p0, Lll/a;->e:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    if-nez v0, :cond_1

    iget-object v0, p0, Lll/a;->h:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lll/a;->e:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    if-nez v1, :cond_0

    new-instance v1, Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    invoke-direct {v1, p0}, Ldagger/hilt/android/internal/managers/ServiceComponentManager;-><init>(Landroid/app/Service;)V

    iput-object v1, p0, Lll/a;->e:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    iget-object p0, p0, Lll/a;->e:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    return-object p0
.end method

.method public final generatedComponent()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lll/a;->e:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    if-nez v0, :cond_1

    iget-object v0, p0, Lll/a;->h:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lll/a;->e:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    if-nez v1, :cond_0

    new-instance v1, Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    invoke-direct {v1, p0}, Ldagger/hilt/android/internal/managers/ServiceComponentManager;-><init>(Landroid/app/Service;)V

    iput-object v1, p0, Lll/a;->e:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    iget-object p0, p0, Lll/a;->e:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    invoke-virtual {p0}, Ldagger/hilt/android/internal/managers/ServiceComponentManager;->generatedComponent()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public onCreate()V
    .locals 20

    move-object/from16 v0, p0

    iget-boolean v1, v0, Lll/a;->i:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lll/a;->i:Z

    invoke-virtual/range {p0 .. p0}, Lll/a;->generatedComponent()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lll/v;

    invoke-static/range {p0 .. p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;

    check-cast v1, Lgl/r;

    iget-object v3, v1, Lgl/r;->a:Lgl/t;

    iget-object v4, v3, Lgl/t;->N2:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lt8/u;

    iput-object v4, v2, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->tisBinder:Lt8/u;

    iget-object v4, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v4}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v5

    iget-object v6, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lkotlinx/coroutines/CoroutineScope;

    iget-object v7, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v7}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v8

    invoke-static {v7}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v9

    new-instance v10, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    iget-object v7, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v7}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    iget-object v11, v3, Lgl/t;->P2:Ljavax/inject/Provider;

    invoke-interface {v11}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;

    new-instance v12, Lcom/honeyspace/gesture/repository/display/DisplayRepository;

    iget-object v13, v3, Lgl/t;->Q2:Ljavax/inject/Provider;

    invoke-interface {v13}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/honeyspace/gesture/datasource/DisplaySource;

    new-instance v14, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    invoke-static {v4}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v15

    invoke-direct {v14, v15}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;-><init>(Landroid/content/Context;)V

    invoke-direct {v12, v13, v14}, Lcom/honeyspace/gesture/repository/display/DisplayRepository;-><init>(Lcom/honeyspace/gesture/datasource/DisplaySource;Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;)V

    iget-object v13, v3, Lgl/t;->R2:Ljavax/inject/Provider;

    invoke-interface {v13}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;

    invoke-direct {v10, v7, v11, v12, v13}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lcom/honeyspace/gesture/repository/display/DisplayRepository;Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;)V

    iget-object v7, v3, Lgl/t;->X2:Ljavax/inject/Provider;

    invoke-interface {v7}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v7

    move-object v11, v7

    check-cast v11, Lcom/honeyspace/gesture/region/RegionManager;

    iget-object v7, v3, Lgl/t;->V2:Ljavax/inject/Provider;

    invoke-interface {v7}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v7

    move-object v12, v7

    check-cast v12, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    iget-object v7, v3, Lgl/t;->g2:Ljavax/inject/Provider;

    invoke-interface {v7}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v7

    move-object v13, v7

    check-cast v13, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    new-instance v14, Lcom/honeyspace/gesture/repository/UserUnlockRepository;

    invoke-virtual {v3}, Lgl/t;->q0()Lcom/honeyspace/common/utils/UserUnlockSource;

    move-result-object v7

    invoke-direct {v14, v7}, Lcom/honeyspace/gesture/repository/UserUnlockRepository;-><init>(Lcom/honeyspace/common/utils/UserUnlockSource;)V

    invoke-virtual {v3}, Lgl/t;->q0()Lcom/honeyspace/common/utils/UserUnlockSource;

    move-result-object v15

    iget-object v7, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v7}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v7

    move-object/from16 v16, v7

    check-cast v16, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v7, v3, Lgl/t;->W2:Ljavax/inject/Provider;

    invoke-interface {v7}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v7

    move-object/from16 v17, v7

    check-cast v17, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    iget-object v7, v3, Lgl/t;->Y2:Ljavax/inject/Provider;

    invoke-interface {v7}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v7

    move-object/from16 v18, v7

    check-cast v18, Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    iget-object v7, v3, Lgl/t;->T:Ljavax/inject/Provider;

    invoke-interface {v7}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v7

    move-object/from16 v19, v7

    check-cast v19, Lcom/honeyspace/sdk/source/OverviewEventSource;

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v15, v16

    move-object/from16 v16, v17

    move-object/from16 v17, v18

    move-object/from16 v18, v19

    invoke-static/range {v5 .. v18}, Lcom/honeyspace/gesture/GestureInputHandler_Factory;->newInstance(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;Lcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/repository/UserUnlockRepository;Lcom/honeyspace/common/utils/UserUnlockSource;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;Lcom/honeyspace/gesture/utils/RoleComponentObserver;Lcom/honeyspace/sdk/source/OverviewEventSource;)Lcom/honeyspace/gesture/GestureInputHandler;

    move-result-object v5

    new-instance v6, Lcom/honeyspace/gesture/inputproxy/InputMonitorProxyImpl;

    invoke-direct {v6}, Lcom/honeyspace/gesture/inputproxy/InputMonitorProxyImpl;-><init>()V

    invoke-static {v5, v6}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectInputMonitor(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;)V

    new-instance v6, Lcom/honeyspace/gesture/inputproxy/InputMonitorProxyImpl;

    invoke-direct {v6}, Lcom/honeyspace/gesture/inputproxy/InputMonitorProxyImpl;-><init>()V

    invoke-static {v5, v6}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectExtraInputMonitor(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;)V

    iget-object v6, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v4}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v8

    iget-object v6, v3, Lgl/t;->X2:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    move-object v9, v6

    check-cast v9, Lcom/honeyspace/gesture/region/RegionManager;

    iget-object v6, v3, Lgl/t;->Z2:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    move-object v10, v6

    check-cast v10, Lcom/honeyspace/gesture/datasource/NavigationSettingsSource;

    iget-object v6, v3, Lgl/t;->I1:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    move-object v11, v6

    check-cast v11, Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    iget-object v6, v3, Lgl/t;->d0:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    move-object v12, v6

    check-cast v12, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v6, v3, Lgl/t;->b3:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    move-object v13, v6

    check-cast v13, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    invoke-static/range {v7 .. v13}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory_Factory;->newInstance(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/datasource/NavigationSettingsSource;Lcom/honeyspace/sdk/systemui/SystemUiProxy;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;

    move-result-object v6

    invoke-virtual {v1}, Lgl/r;->a()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory_MembersInjector;->injectVibrator(Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;Lcom/honeyspace/gesture/utils/Vibrator;)V

    invoke-static {v5, v6}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectInputConsumerFactory(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;)V

    iget-object v6, v3, Lgl/t;->I1:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-static {v5, v6}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectSystemUiProxy(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/sdk/systemui/SystemUiProxy;)V

    iget-object v6, v3, Lgl/t;->S2:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;

    invoke-static {v5, v6}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectSystemUiRepository(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;)V

    iget-object v6, v3, Lgl/t;->c3:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/common/boost/TaskBooster;

    invoke-static {v5, v6}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectTaskBooster(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/common/boost/TaskBooster;)V

    iget-object v6, v1, Lgl/r;->b:Lgl/j;

    invoke-static {v5, v6}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectAnimationSessionProvider(Lcom/honeyspace/gesture/GestureInputHandler;Ljavax/inject/Provider;)V

    iget-object v6, v3, Lgl/t;->f3:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    invoke-static {v5, v6}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectTaskViewInteraction(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;)V

    iget-object v6, v3, Lgl/t;->e3:Ljavax/inject/Provider;

    invoke-static {v5, v6}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectRecentInteractionProvider(Lcom/honeyspace/gesture/GestureInputHandler;Ljavax/inject/Provider;)V

    iget-object v6, v3, Lgl/t;->P:Ljavax/inject/Provider;

    invoke-static {v5, v6}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectSpaceUtilityProvider(Lcom/honeyspace/gesture/GestureInputHandler;Ljavax/inject/Provider;)V

    iget-object v6, v3, Lgl/t;->w1:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/transition/datasource/RefreshRateSource;

    invoke-static {v5, v6}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectRefreshRateSource(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/transition/datasource/RefreshRateSource;)V

    invoke-virtual {v3}, Lgl/t;->q0()Lcom/honeyspace/common/utils/UserUnlockSource;

    move-result-object v6

    invoke-static {v6}, Lcom/honeyspace/gesture/datasource/MinusOnePageSource_Factory;->newInstance(Lcom/honeyspace/common/utils/UserUnlockSource;)Lcom/honeyspace/gesture/datasource/MinusOnePageSource;

    move-result-object v6

    iget-object v7, v3, Lgl/t;->P:Ljavax/inject/Provider;

    invoke-static {v6, v7}, Lcom/honeyspace/gesture/datasource/MinusOnePageSource_MembersInjector;->injectSpaceUtilityProvider(Lcom/honeyspace/gesture/datasource/MinusOnePageSource;Ljavax/inject/Provider;)V

    invoke-static {v5, v6}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectMinusOnePageSource(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/datasource/MinusOnePageSource;)V

    iget-object v6, v3, Lgl/t;->g3:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/gesture/hint/GestureHintHelper;

    invoke-static {v5, v6}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectGestureHintHelper(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/hint/GestureHintHelper;)V

    iget-object v6, v3, Lgl/t;->h3:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/gesture/keyinject/KeyInjector;

    invoke-static {v5, v6}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectKeyInjector(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/keyinject/KeyInjector;)V

    invoke-virtual {v1}, Lgl/r;->a()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectVibrator(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/utils/Vibrator;)V

    new-instance v6, Lcom/honeyspace/gesture/SettledEventImpl;

    iget-object v7, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v7}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v4}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v9

    iget-object v4, v3, Lgl/t;->h3:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    move-object v10, v4

    check-cast v10, Lcom/honeyspace/gesture/keyinject/KeyInjector;

    iget-object v4, v3, Lgl/t;->I1:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    move-object v11, v4

    check-cast v11, Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-virtual {v1}, Lgl/r;->a()Lcom/honeyspace/gesture/utils/Vibrator;

    move-result-object v12

    iget-object v1, v3, Lgl/t;->u1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v13, v1

    check-cast v13, Lcom/android/wm/shell/splitscreen/d;

    move-object v7, v6

    invoke-direct/range {v7 .. v13}, Lcom/honeyspace/gesture/SettledEventImpl;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/keyinject/KeyInjector;Lcom/honeyspace/sdk/systemui/SystemUiProxy;Lcom/honeyspace/gesture/utils/Vibrator;Lcom/android/wm/shell/splitscreen/d;)V

    invoke-static {v5, v6}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectSettledListener(Lcom/honeyspace/gesture/GestureInputHandler;Lcom/honeyspace/gesture/session/SettledListener;)V

    iget-object v1, v3, Lgl/t;->R:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg5/d;

    invoke-static {v5, v1}, Lcom/honeyspace/gesture/GestureInputHandler_MembersInjector;->injectRecentTasks(Lcom/honeyspace/gesture/GestureInputHandler;Lg5/d;)V

    iput-object v5, v2, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->gestureInputHandler:Lcom/honeyspace/gesture/GestureInputHandler;

    iget-object v1, v3, Lgl/t;->T:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/OverviewEventSource;

    iput-object v1, v2, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->overviewEventSource:Lcom/honeyspace/sdk/source/OverviewEventSource;

    iget-object v1, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v1, v2, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-virtual {v3}, Lgl/t;->q0()Lcom/honeyspace/common/utils/UserUnlockSource;

    move-result-object v1

    iput-object v1, v2, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    iget-object v1, v3, Lgl/t;->b3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    iput-object v1, v2, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->inputConsumerProxy:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    iget-object v1, v3, Lgl/t;->h2:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/recents/OverviewEventHandler;

    iput-object v1, v2, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->overviewEventHandler:Lcom/honeyspace/recents/OverviewEventHandler;

    iget-object v1, v3, Lgl/t;->T:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/core/repository/e1;

    iput-object v1, v2, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->tracker:Lcom/honeyspace/core/repository/e1;

    iget-object v1, v3, Lgl/t;->Y2:Ljavax/inject/Provider;

    iput-object v1, v2, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->roleComponentObserverProvider:Ljavax/inject/Provider;

    iget-object v1, v3, Lgl/t;->h0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/NavigationModeSource;

    iput-object v1, v2, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->naviModeSource:Lcom/honeyspace/sdk/NavigationModeSource;

    iget-object v1, v3, Lgl/t;->g2:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    iput-object v1, v2, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    :cond_0
    invoke-super/range {p0 .. p0}, Landroidx/lifecycle/LifecycleService;->onCreate()V

    return-void
.end method
