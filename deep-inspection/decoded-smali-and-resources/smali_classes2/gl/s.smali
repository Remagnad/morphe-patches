.class public final Lgl/s;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljavax/inject/Provider;


# instance fields
.field public final a:Lgl/t;

.field public final b:I


# direct methods
.method public constructor <init>(Lgl/t;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgl/s;->a:Lgl/t;

    iput p2, p0, Lgl/s;->b:I

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    const-string v1, "database"

    const-string v2, "context"

    iget-object v3, v0, Lgl/s;->a:Lgl/t;

    iget v0, v0, Lgl/s;->b:I

    packed-switch v0, :pswitch_data_0

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(I)V

    throw v1

    :pswitch_0
    new-instance v0, Lcom/honeyspace/common/boost/TaskBooster;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/boost/TaskBooster;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    return-object v0

    :pswitch_1
    new-instance v0, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-virtual {v3}, Lgl/t;->q0()Lcom/honeyspace/common/utils/UserUnlockSource;

    move-result-object v4

    new-instance v5, Lcom/honeyspace/gesture/repository/display/DisplayRepository;

    iget-object v6, v3, Lgl/t;->Q2:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/gesture/datasource/DisplaySource;

    new-instance v7, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    iget-object v3, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v7, v3}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;-><init>(Landroid/content/Context;)V

    invoke-direct {v5, v6, v7}, Lcom/honeyspace/gesture/repository/display/DisplayRepository;-><init>(Lcom/honeyspace/gesture/datasource/DisplaySource;Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;)V

    invoke-direct {v0, v1, v2, v4, v5}, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/UserUnlockSource;Lcom/honeyspace/gesture/repository/display/DisplayRepository;)V

    return-object v0

    :pswitch_2
    iget-object v0, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->q2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;

    iget-object v4, v3, Lgl/t;->a3:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;

    invoke-static {v0, v1, v2, v4}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_Factory;->newInstance(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;)Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    move-result-object v0

    iget-object v1, v3, Lgl/t;->Y2:Ljavax/inject/Provider;

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy_MembersInjector;->injectRoleComponentObserverProvider(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Ljavax/inject/Provider;)V

    return-object v0

    :pswitch_3
    new-instance v0, Lcom/honeyspace/gesture/datasource/NavigationSettingsSource;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/datasource/NavigationSettingsSource;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    return-object v0

    :pswitch_4
    new-instance v0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v4

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, v3, Lgl/t;->A:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iget-object v1, v3, Lgl/t;->V2:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    invoke-virtual {v3}, Lgl/t;->q0()Lcom/honeyspace/common/utils/UserUnlockSource;

    move-result-object v8

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/common/utils/UserUnlockSource;)V

    return-object v0

    :pswitch_5
    new-instance v0, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    iget-object v1, v3, Lgl/t;->R2:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;-><init>(Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;)V

    return-object v0

    :pswitch_6
    new-instance v0, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->s2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    iget-object v3, v3, Lgl/t;->T:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/OverviewEventSource;

    invoke-direct {v0, v1, v2, v3}, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Lcom/honeyspace/sdk/source/OverviewEventSource;)V

    return-object v0

    :pswitch_7
    new-instance v0, Lcom/honeyspace/gesture/datasource/TaskStackSource;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/datasource/TaskStackSource;-><init>(Lkotlinx/coroutines/CoroutineScope;)V

    return-object v0

    :pswitch_8
    new-instance v0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->T:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/OverviewEventSource;

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/OverviewEventSource;)V

    return-object v0

    :pswitch_9
    new-instance v0, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    iget-object v1, v3, Lgl/t;->S2:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;

    new-instance v5, Lcom/honeyspace/gesture/repository/settings/SettingsRepository;

    iget-object v1, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-direct {v5, v1}, Lcom/honeyspace/gesture/repository/settings/SettingsRepository;-><init>(Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    new-instance v6, Lcom/honeyspace/gesture/repository/task/TaskStackRepository;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->T2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/gesture/datasource/TaskStackSource;

    invoke-direct {v6, v1, v2}, Lcom/honeyspace/gesture/repository/task/TaskStackRepository;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/datasource/TaskStackSource;)V

    iget-object v1, v3, Lgl/t;->P2:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;

    iget-object v1, v3, Lgl/t;->U2:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;

    iget-object v1, v3, Lgl/t;->R2:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;

    move-object v3, v0

    invoke-direct/range {v3 .. v9}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;-><init>(Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;Lcom/honeyspace/gesture/repository/settings/SettingsRepository;Lcom/honeyspace/gesture/repository/task/TaskStackRepository;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lcom/honeyspace/gesture/repository/taskbar/TaskbarRepository;Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;)V

    return-object v0

    :pswitch_a
    new-instance v0, Lcom/honeyspace/gesture/region/RegionManagerImpl;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v12

    iget-object v1, v3, Lgl/t;->V2:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v13, v1

    check-cast v13, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    iget-object v1, v3, Lgl/t;->T:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Lcom/honeyspace/sdk/source/OverviewEventSource;

    iget-object v1, v3, Lgl/t;->L1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v15, v1

    check-cast v15, Lcom/honeyspace/common/utils/NavigationSizeSource;

    iget-object v1, v3, Lgl/t;->P2:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v16, v1

    check-cast v16, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;

    iget-object v1, v3, Lgl/t;->W2:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v17, v1

    check-cast v17, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    move-object v10, v0

    invoke-direct/range {v10 .. v17}, Lcom/honeyspace/gesture/region/RegionManagerImpl;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/sdk/source/OverviewEventSource;Lcom/honeyspace/common/utils/NavigationSizeSource;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;)V

    return-object v0

    :pswitch_b
    new-instance v0, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;

    iget-object v1, v3, Lgl/t;->K1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;-><init>(Lcom/honeyspace/common/utils/TaskChangerSource;)V

    return-object v0

    :pswitch_c
    new-instance v0, Lcom/honeyspace/gesture/datasource/DisplaySource;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/datasource/DisplaySource;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_d
    new-instance v0, Lcom/honeyspace/common/utils/NavStarSource;

    iget-object v1, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-direct {v0, v1}, Lcom/honeyspace/common/utils/NavStarSource;-><init>(Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    return-object v0

    :pswitch_e
    new-instance v0, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->h0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/NavigationModeSource;

    iget-object v4, v3, Lgl/t;->L1:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/common/utils/NavigationSizeSource;

    iget-object v3, v3, Lgl/t;->O2:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/common/utils/NavStarSource;

    invoke-direct {v0, v1, v2, v4, v3}, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/NavigationModeSource;Lcom/honeyspace/common/utils/NavigationSizeSource;Lcom/honeyspace/common/utils/NavStarSource;)V

    return-object v0

    :pswitch_f
    new-instance v0, Ls8/a;

    invoke-direct {v0}, Ls8/a;-><init>()V

    return-object v0

    :pswitch_10
    new-instance v0, Ls8/s;

    invoke-direct {v0}, Ls8/s;-><init>()V

    return-object v0

    :pswitch_11
    new-instance v0, Ls8/b;

    invoke-direct {v0}, Ls8/b;-><init>()V

    return-object v0

    :pswitch_12
    new-instance v0, Ls8/d;

    invoke-direct {v0}, Ls8/d;-><init>()V

    return-object v0

    :pswitch_13
    iget-object v0, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, v3, Lgl/t;->s2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    iget-object v0, v3, Lgl/t;->I1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    iget-object v0, v3, Lgl/t;->J2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ls8/d;

    iget-object v0, v3, Lgl/t;->u1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ls8/p;

    iget-object v0, v3, Lgl/t;->K2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Ls8/b;

    iget-object v0, v3, Lgl/t;->y1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/honeyspace/sdk/transition/ShellTransitions;

    iget-object v0, v3, Lgl/t;->t1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Ls8/q;

    iget-object v0, v3, Lgl/t;->L2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Ls8/s;

    iget-object v0, v3, Lgl/t;->R:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Ls8/k;

    iget-object v0, v3, Lgl/t;->M2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Ls8/a;

    new-instance v0, Lt8/u;

    move-object v4, v0

    invoke-direct/range {v4 .. v15}, Lt8/u;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Lcom/honeyspace/sdk/systemui/SystemUiProxy;Ls8/d;Ls8/p;Ls8/b;Lcom/honeyspace/sdk/transition/ShellTransitions;Ls8/q;Ls8/s;Ls8/k;Ls8/a;)V

    iget-object v1, v3, Lgl/t;->T:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/core/repository/e1;

    iput-object v1, v0, Lt8/u;->tracker:Lcom/honeyspace/core/repository/e1;

    iget-object v1, v3, Lgl/t;->U:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/core/repository/t2;

    iput-object v1, v0, Lt8/u;->taskbarTracker:Lcom/honeyspace/core/repository/t2;

    return-object v0

    :pswitch_14
    new-instance v0, Lca/m;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lca/m;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_15
    new-instance v0, Lq4/k0;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->x:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object v2, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v2, v3, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/common/log/SALogging;

    iget-object v2, v3, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-object v2, v0

    move-object v3, v1

    invoke-direct/range {v2 .. v8}, Lq4/k0;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    return-object v0

    :pswitch_16
    invoke-static {}, Lcom/honeyspace/common/performance/FrameChecker_Factory;->newInstance()Lcom/honeyspace/common/performance/FrameChecker;

    move-result-object v0

    iget-object v1, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v0, v1}, Lcom/honeyspace/common/performance/FrameChecker_MembersInjector;->injectGlobalSettingsDataSource(Lcom/honeyspace/common/performance/FrameChecker;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    return-object v0

    :pswitch_17
    new-instance v0, Lcom/honeyspace/common/performance/BinderChecker;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/common/performance/BinderChecker;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_18
    new-instance v0, Lcom/honeyspace/common/performance/PerformancePolicy;

    iget-object v1, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-direct {v0, v1}, Lcom/honeyspace/common/performance/PerformancePolicy;-><init>(Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    return-object v0

    :pswitch_19
    new-instance v0, Lcom/honeyspace/common/performance/PerformanceManager;

    iget-object v1, v3, Lgl/t;->D2:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/performance/PerformancePolicy;

    iget-object v2, v3, Lgl/t;->E2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/honeyspace/common/performance/BinderChecker;

    iget-object v2, v3, Lgl/t;->F2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/honeyspace/common/performance/FrameChecker;

    iget-object v2, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v7

    move-object v2, v0

    move-object v3, v1

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/common/performance/PerformanceManager;-><init>(Lcom/honeyspace/common/performance/PerformancePolicy;Lcom/honeyspace/common/performance/BinderChecker;Lcom/honeyspace/common/performance/FrameChecker;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    return-object v0

    :pswitch_1a
    new-instance v0, Lql/c;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v10

    iget-object v1, v3, Lgl/t;->k1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lx8/d;

    new-instance v12, Ly8/b;

    iget-object v1, v3, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-direct {v12, v1}, Ly8/b;-><init>(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object v1, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v13, v1

    check-cast v13, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-object v8, v0

    invoke-direct/range {v8 .. v13}, Lql/c;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lx8/d;Ly8/b;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    return-object v0

    :pswitch_1b
    new-instance v0, Lol/c;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    new-instance v5, Ly8/b;

    iget-object v1, v3, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-direct {v5, v1}, Ly8/b;-><init>(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object v1, v3, Lgl/t;->k1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lx8/d;

    iget-object v1, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-object v1, v0

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    invoke-direct/range {v1 .. v6}, Lol/c;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Ly8/b;Lx8/d;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    return-object v0

    :pswitch_1c
    new-instance v0, Lvl/b;

    iget-object v1, v3, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v11

    iget-object v1, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v1, v3, Lgl/t;->q:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v13, v1

    check-cast v13, Lcom/honeyspace/common/utils/DisplayHelper;

    iget-object v1, v3, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v15

    iget-object v1, v3, Lgl/t;->i0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v16, v1

    check-cast v16, Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    move-object v8, v0

    invoke-direct/range {v8 .. v16}, Lvl/b;-><init>(Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/utils/DisplayHelper;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;Landroid/content/Context;Lcom/honeyspace/common/utils/ClassicDexModeHelper;)V

    return-object v0

    :pswitch_1d
    new-instance v0, Ly8/a;

    iget-object v1, v3, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget-object v2, v3, Lgl/t;->q:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/DisplayHelper;

    invoke-direct {v0, v1, v2}, Ly8/a;-><init>(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;Lcom/honeyspace/common/utils/DisplayHelper;)V

    return-object v0

    :pswitch_1e
    new-instance v0, Lx8/a;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->q:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/DisplayHelper;

    invoke-static {v1, v2}, Lcom/honeyspace/common/ui/window/WindowContextModule_ProvideDesktopDisplayContextFactory;->provideDesktopDisplayContext(Landroid/content/Context;Lcom/honeyspace/common/utils/DisplayHelper;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/honeyspace/common/ui/window/WindowContextModule_ProvideDesktopWindowContextFactory;->provideDesktopWindowContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->x2:Lgl/s;

    invoke-virtual {v2}, Lgl/s;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ly8/a;

    invoke-direct {v0, v1, v2}, Lx8/a;-><init>(Landroid/content/Context;Ly8/a;)V

    return-object v0

    :pswitch_1f
    new-instance v0, Lx8/h;

    iget-object v1, v3, Lgl/t;->q:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/honeyspace/common/utils/DisplayHelper;

    iget-object v1, v3, Lgl/t;->i0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v6

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v8

    iget-object v9, v3, Lgl/t;->y2:Lgl/s;

    iget-object v1, v3, Lgl/t;->k1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lx8/d;

    iget-object v11, v3, Lgl/t;->x2:Lgl/s;

    move-object v3, v0

    invoke-direct/range {v3 .. v11}, Lx8/h;-><init>(Lcom/honeyspace/common/utils/DisplayHelper;Lcom/honeyspace/common/utils/ClassicDexModeHelper;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Ljavax/inject/Provider;Lx8/d;Ljavax/inject/Provider;)V

    return-object v0

    :pswitch_20
    new-instance v0, Lvb/h;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/log/SALogging;

    invoke-direct {v0, v1, v2}, Lvb/h;-><init>(Landroid/content/Context;Lcom/honeyspace/common/log/SALogging;)V

    return-object v0

    :pswitch_21
    new-instance v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;

    iget-object v1, v3, Lgl/t;->z1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_22
    new-instance v0, Lcom/honeyspace/common/performance/DeJankUtils;

    invoke-direct {v0}, Lcom/honeyspace/common/performance/DeJankUtils;-><init>()V

    return-object v0

    :pswitch_23
    iget-object v0, v3, Lgl/t;->b:Lcom/honeyspace/common/di/ApplicationScopeModule;

    invoke-static {v0}, Lcom/honeyspace/common/di/ApplicationScopeModule_ProvideApplicationSingleDispatcherFactory;->provideApplicationSingleDispatcher(Lcom/honeyspace/common/di/ApplicationScopeModule;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object v0

    return-object v0

    :pswitch_24
    new-instance v0, Lxd/k;

    iget-object v1, v3, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v2, v3, Lgl/t;->s2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    iget-object v3, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v0, v1, v2, v3}, Lxd/k;-><init>(Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Lkotlinx/coroutines/CoroutineScope;)V

    return-object v0

    :pswitch_25
    new-instance v0, Lsf/d;

    invoke-direct {v0}, Lsf/d;-><init>()V

    return-object v0

    :pswitch_26
    new-instance v0, Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    return-object v0

    :pswitch_27
    new-instance v0, Le9/d;

    invoke-direct {v0}, Le9/d;-><init>()V

    return-object v0

    :pswitch_28
    new-instance v0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, v3, Lgl/t;->A:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    invoke-direct {v0, v1, v2, v3}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/BroadcastDispatcher;)V

    return-object v0

    :pswitch_29
    new-instance v0, Lce/a;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lce/a;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_2a
    new-instance v0, Lue/i;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    iget-object v3, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v1, v4, v2, v3}, Lue/i;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Landroid/content/Context;)V

    return-object v0

    :pswitch_2b
    new-instance v0, Lce/b;

    iget-object v1, v3, Lgl/t;->Q0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB;

    invoke-direct {v0, v1}, Lce/b;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB;)V

    return-object v0

    :pswitch_2c
    new-instance v0, Lue/o;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v5

    iget-object v2, v3, Lgl/t;->k2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lfe/b;

    iget-object v2, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v2}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v7

    move-object v2, v0

    move-object v3, v1

    invoke-direct/range {v2 .. v7}, Lue/o;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lfe/b;Landroid/content/Context;)V

    return-object v0

    :pswitch_2d
    new-instance v0, Lsf/a;

    invoke-direct {v0}, Lsf/a;-><init>()V

    return-object v0

    :pswitch_2e
    new-instance v0, Lsf/f;

    invoke-direct {v0}, Lsf/f;-><init>()V

    return-object v0

    :pswitch_2f
    new-instance v0, Lcom/honeyspace/gesture/datasource/LauncherStateSource;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-virtual {v3}, Lgl/t;->q0()Lcom/honeyspace/common/utils/UserUnlockSource;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/honeyspace/gesture/datasource/LauncherStateSource;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/UserUnlockSource;)V

    return-object v0

    :pswitch_30
    new-instance v0, Lcom/honeyspace/gesture/datasource/RecentsStateSource;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-virtual {v3}, Lgl/t;->q0()Lcom/honeyspace/common/utils/UserUnlockSource;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/honeyspace/gesture/datasource/RecentsStateSource;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/UserUnlockSource;)V

    return-object v0

    :pswitch_31
    new-instance v0, Lcom/honeyspace/gesture/datasource/TopTaskSource;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->c2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/gesture/datasource/RecentsStateSource;

    iget-object v3, v3, Lgl/t;->d2:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/gesture/datasource/LauncherStateSource;

    invoke-direct {v0, v1, v2, v3}, Lcom/honeyspace/gesture/datasource/TopTaskSource;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/datasource/RecentsStateSource;Lcom/honeyspace/gesture/datasource/LauncherStateSource;)V

    return-object v0

    :pswitch_32
    new-instance v0, Lcom/honeyspace/gesture/repository/task/TopTaskRepository;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->e2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/repository/task/TopTaskRepository;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/datasource/TopTaskSource;)V

    return-object v0

    :pswitch_33
    new-instance v0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->f2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/gesture/repository/task/TopTaskRepository;

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/repository/task/TopTaskRepository;)V

    return-object v0

    :pswitch_34
    new-instance v0, Lcom/honeyspace/recents/data/DisplayInfo;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/recents/data/DisplayInfo;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_35
    new-instance v0, Lcom/honeyspace/recents/OverviewEventHandler;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->T:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/honeyspace/sdk/source/OverviewEventSource;

    iget-object v2, v3, Lgl/t;->j1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lh8/n1;

    iget-object v2, v3, Lgl/t;->i1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lh8/g0;

    iget-object v2, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v2, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v9

    iget-object v2, v3, Lgl/t;->b2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/honeyspace/recents/data/DisplayInfo;

    iget-object v2, v3, Lgl/t;->g2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    move-object v2, v0

    move-object v3, v1

    invoke-direct/range {v2 .. v11}, Lcom/honeyspace/recents/OverviewEventHandler;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/OverviewEventSource;Lh8/n1;Lh8/g0;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/recents/data/DisplayInfo;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;)V

    return-object v0

    :pswitch_36
    new-instance v0, Lo9/k;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lo9/k;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_37
    new-instance v0, Lcc/f;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->S:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    invoke-direct {v0, v1, v2}, Lcc/f;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/RecentTaskDataSource;)V

    return-object v0

    :pswitch_38
    new-instance v0, Lcom/honeyspace/common/reflection/UserManagerReflection;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/common/reflection/UserManagerReflection;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_39
    iget-object v0, v3, Lgl/t;->j:Lqh/a;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-class v0, Lcom/samsung/app/honeyspace/edge/fromrecent/database/MostUsedAppsDatabase;

    const-string v2, "fromrecent.db"

    invoke-static {v1, v0, v2}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object v0

    invoke-virtual {v0}, Lf3/b0;->a()Lf3/d0;

    move-result-object v0

    check-cast v0, Lcom/samsung/app/honeyspace/edge/fromrecent/database/MostUsedAppsDatabase;

    invoke-static {v0}, Ldagger/internal/Preconditions;->checkNotNullFromProvides(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/app/honeyspace/edge/fromrecent/database/MostUsedAppsDatabase;

    return-object v0

    :pswitch_3a
    iget-object v0, v3, Lgl/t;->j:Lqh/a;

    iget-object v2, v3, Lgl/t;->W1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/app/honeyspace/edge/fromrecent/database/MostUsedAppsDatabase;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/fromrecent/database/MostUsedAppsDatabase;->r()Lmk/a;

    move-result-object v0

    invoke-static {v0}, Ldagger/internal/Preconditions;->checkNotNullFromProvides(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmk/a;

    return-object v0

    :pswitch_3b
    new-instance v0, Lf9/u0;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lf9/u0;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_3c
    new-instance v0, Lo9/q;

    iget-object v1, v3, Lgl/t;->U1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf9/u0;

    invoke-direct {v0, v1}, Lo9/q;-><init>(Lf9/u0;)V

    return-object v0

    :pswitch_3d
    new-instance v0, Lf9/s;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v0, v1, v2}, Lf9/s;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V

    return-object v0

    :pswitch_3e
    new-instance v0, Lgi/m;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lgi/m;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_3f
    new-instance v0, Lli/c;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->N1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmi/e;

    invoke-direct {v0, v1, v2}, Lli/c;-><init>(Landroid/content/Context;Lmi/e;)V

    return-object v0

    :pswitch_40
    new-instance v0, Lli/b;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lli/b;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_41
    new-instance v0, Lgi/a;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->O1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lli/b;

    iget-object v2, v3, Lgl/t;->N1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lmi/e;

    iget-object v2, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v2, v3, Lgl/t;->P1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lli/c;

    iget-object v2, v3, Lgl/t;->V0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lgi/l;

    iget-object v2, v3, Lgl/t;->X0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lpi/k;

    new-instance v10, Lgi/b;

    invoke-direct {v10}, Lgi/b;-><init>()V

    move-object v2, v0

    move-object v3, v1

    invoke-direct/range {v2 .. v10}, Lgi/a;-><init>(Landroid/content/Context;Lli/b;Lmi/e;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lli/c;Lgi/l;Lpi/k;Lgi/b;)V

    return-object v0

    :pswitch_42
    new-instance v0, Lmi/e;

    invoke-direct {v0}, Lmi/e;-><init>()V

    return-object v0

    :pswitch_43
    new-instance v0, Lli/a;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->N1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmi/e;

    iget-object v3, v3, Lgl/t;->Q1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lgi/a;

    invoke-direct {v0, v1, v2, v3}, Lli/a;-><init>(Landroid/content/Context;Lmi/e;Lgi/a;)V

    return-object v0

    :pswitch_44
    iget-object v0, v3, Lgl/t;->g:Lvi/b;

    iget-object v2, v3, Lgl/t;->T0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase;->r()Lui/b;

    move-result-object v0

    invoke-static {v0}, Ldagger/internal/Preconditions;->checkNotNullFromProvides(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lui/b;

    return-object v0

    :pswitch_45
    new-instance v0, Lcom/honeyspace/common/utils/TaskChangerSource;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v2}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v2

    iget-object v4, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-virtual {v3}, Lgl/t;->q0()Lcom/honeyspace/common/utils/UserUnlockSource;

    move-result-object v3

    invoke-direct {v0, v1, v2, v4, v3}, Lcom/honeyspace/common/utils/TaskChangerSource;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/utils/UserUnlockSource;)V

    return-object v0

    :pswitch_46
    new-instance v0, Lcom/honeyspace/common/utils/NavigationSizeSource;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v2}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v2

    iget-object v4, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v3, v3, Lgl/t;->K1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-direct {v0, v1, v2, v4, v3}, Lcom/honeyspace/common/utils/NavigationSizeSource;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/utils/TaskChangerSource;)V

    return-object v0

    :pswitch_47
    new-instance v0, Lcom/honeyspace/core/repository/w0;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v2}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/core/repository/w0;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;)V

    return-object v0

    :pswitch_48
    new-instance v0, Ls8/r;

    invoke-direct {v0}, Ls8/r;-><init>()V

    return-object v0

    :pswitch_49
    new-instance v0, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_4a
    new-instance v0, Lcom/honeyspace/core/repository/c;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/core/repository/c;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V

    return-object v0

    :pswitch_4b
    new-instance v0, Lcom/honeyspace/core/repository/y;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/core/repository/y;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V

    return-object v0

    :pswitch_4c
    new-instance v0, Lcom/honeyspace/ui/common/quickoption/NotificationManager;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/NotificationManager;-><init>()V

    return-object v0

    :pswitch_4d
    iget-object v0, v3, Lgl/t;->i:Loc/a;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-class v2, Lcom/honeyspace/data/db/SpaceListDB;

    const-string v3, "spaceList.db"

    invoke-static {v1, v2, v3}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object v2

    new-instance v3, Lw8/d0;

    invoke-direct {v3, v0, v1}, Lw8/d0;-><init>(Loc/a;Landroid/content/Context;)V

    iget-object v0, v2, Lf3/b0;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2}, Lf3/b0;->b()V

    invoke-virtual {v2}, Lf3/b0;->a()Lf3/d0;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/data/db/SpaceListDB;

    invoke-static {v0}, Ldagger/internal/Preconditions;->checkNotNullFromProvides(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/data/db/SpaceListDB;

    return-object v0

    :pswitch_4e
    invoke-static {}, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator_Factory;->newInstance()Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;

    move-result-object v0

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator_MembersInjector;->injectContext(Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;Landroid/content/Context;)V

    iget-object v1, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator_MembersInjector;->injectIoDispatcher(Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;Lkotlinx/coroutines/CoroutineDispatcher;)V

    iget-object v1, v3, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v0, v1}, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator_MembersInjector;->injectHoneySystemSource(Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;Lcom/honeyspace/sdk/HoneySystemSource;)V

    return-object v0

    :pswitch_4f
    new-instance v0, Lcom/honeyspace/common/omc/OMCConfigOperator;

    invoke-direct {v0}, Lcom/honeyspace/common/omc/OMCConfigOperator;-><init>()V

    invoke-static {v0}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_Factory;->newInstance(Lcom/honeyspace/common/omc/OMCConfigOperator;)Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    move-result-object v0

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;->injectContext(Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Landroid/content/Context;)V

    iget-object v1, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;->injectIoDispatcher(Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lkotlinx/coroutines/CoroutineDispatcher;)V

    iget-object v1, v3, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v0, v1}, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator_MembersInjector;->injectHoneySystemSource(Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lcom/honeyspace/sdk/HoneySystemSource;)V

    return-object v0

    :pswitch_50
    new-instance v0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;

    iget-object v1, v3, Lgl/t;->A0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/InstallSessionHelper;

    iget-object v2, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v2}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v2

    iget-object v4, v3, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v3, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    invoke-direct {v0, v1, v2, v4, v3}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;-><init>(Lcom/honeyspace/ui/common/InstallSessionHelper;Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/CoroutineDispatcher;)V

    return-object v0

    :pswitch_51
    iget-object v0, v3, Lgl/t;->h:Lcom/honeyspace/common/di/ConcurrencyModule;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/di/ConcurrencyModule_ProvideHomeAppContextFactory;->provideHomeAppContext(Lcom/honeyspace/common/di/ConcurrencyModule;Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    return-object v0

    :pswitch_52
    new-instance v0, Ls8/l;

    invoke-direct {v0}, Ls8/l;-><init>()V

    return-object v0

    :pswitch_53
    new-instance v0, Lcom/honeyspace/transition/datasource/RefreshRateSource;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/transition/datasource/RefreshRateSource;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V

    return-object v0

    :pswitch_54
    iget-object v0, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/transition/anim/WallpaperAnimator_Factory;->newInstance(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)Lcom/honeyspace/transition/anim/WallpaperAnimator;

    move-result-object v0

    iget-object v1, v3, Lgl/t;->w1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/transition/datasource/RefreshRateSource;

    invoke-static {v0, v1}, Lcom/honeyspace/transition/anim/WallpaperAnimator_MembersInjector;->injectRefreshRate(Lcom/honeyspace/transition/anim/WallpaperAnimator;Lcom/honeyspace/transition/datasource/RefreshRateSource;)V

    return-object v0

    :pswitch_55
    new-instance v0, Lcom/honeyspace/transition/anim/ContentsAnimator;

    invoke-direct {v0}, Lcom/honeyspace/transition/anim/ContentsAnimator;-><init>()V

    return-object v0

    :pswitch_56
    new-instance v0, Ls8/p;

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v0, v1}, Ls8/p;-><init>(Lkotlinx/coroutines/CoroutineScope;)V

    return-object v0

    :pswitch_57
    new-instance v0, Ls8/q;

    invoke-direct {v0}, Ls8/q;-><init>()V

    return-object v0

    :pswitch_58
    new-instance v0, Lh8/l2;

    invoke-direct {v0}, Lh8/l2;-><init>()V

    return-object v0

    :pswitch_59
    new-instance v0, Lh8/j2;

    invoke-direct {v0}, Lh8/j2;-><init>()V

    return-object v0

    :pswitch_5a
    new-instance v0, Lh8/m2;

    invoke-direct {v0}, Lh8/m2;-><init>()V

    return-object v0

    :pswitch_5b
    new-instance v0, Lgi/f;

    invoke-direct {v0}, Lgi/f;-><init>()V

    return-object v0

    :pswitch_5c
    new-instance v0, Lgi/g;

    invoke-direct {v0}, Lgi/g;-><init>()V

    return-object v0

    :pswitch_5d
    new-instance v0, Lgi/d;

    invoke-direct {v0}, Lgi/d;-><init>()V

    return-object v0

    :pswitch_5e
    new-instance v0, Lgi/e;

    invoke-direct {v0}, Lgi/e;-><init>()V

    return-object v0

    :pswitch_5f
    new-instance v0, Lgi/c;

    invoke-direct {v0}, Lgi/c;-><init>()V

    return-object v0

    :pswitch_60
    new-instance v0, Lx8/d;

    invoke-direct {v0}, Lx8/d;-><init>()V

    return-object v0

    :pswitch_61
    new-instance v0, Lh8/n1;

    invoke-direct {v0}, Lh8/n1;-><init>()V

    return-object v0

    :pswitch_62
    new-instance v0, Lh8/g0;

    invoke-direct {v0}, Lh8/g0;-><init>()V

    return-object v0

    :pswitch_63
    iget-object v0, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    new-instance v4, Li8/o;

    invoke-direct {v4, v0, v1, v2}, Li8/o;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    iget-object v0, v3, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object v0, v4, Li8/o;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object v0, v3, Lgl/t;->a0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/BackgroundUtils;

    iput-object v0, v4, Li8/o;->backgroundUtils:Lcom/honeyspace/sdk/BackgroundUtils;

    return-object v4

    nop

    :pswitch_data_0
    .packed-switch 0x64
        :pswitch_63
        :pswitch_62
        :pswitch_61
        :pswitch_60
        :pswitch_5f
        :pswitch_5e
        :pswitch_5d
        :pswitch_5c
        :pswitch_5b
        :pswitch_5a
        :pswitch_59
        :pswitch_58
        :pswitch_57
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_53
        :pswitch_52
        :pswitch_51
        :pswitch_50
        :pswitch_4f
        :pswitch_4e
        :pswitch_4d
        :pswitch_4c
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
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

.method public final get()Ljava/lang/Object;
    .locals 15

    iget v0, p0, Lgl/s;->b:I

    div-int/lit8 v1, v0, 0x64

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    packed-switch v0, :pswitch_data_0

    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0, v0}, Ljava/lang/AssertionError;-><init>(I)V

    throw p0

    :pswitch_0
    new-instance p0, Lcom/honeyspace/gesture/keyinject/KeyInjectorImpl;

    invoke-direct {p0}, Lcom/honeyspace/gesture/keyinject/KeyInjectorImpl;-><init>()V

    goto/16 :goto_1

    :pswitch_1
    iget-object v0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    invoke-virtual {p0}, Lgl/t;->q0()Lcom/honeyspace/common/utils/UserUnlockSource;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lcom/honeyspace/gesture/hint/GestureHintHelper_Factory;->newInstance(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/common/utils/UserUnlockSource;)Lcom/honeyspace/gesture/hint/GestureHintHelper;

    move-result-object v0

    iget-object p0, p0, Lgl/t;->I1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-static {v0, p0}, Lcom/honeyspace/gesture/hint/GestureHintHelper_MembersInjector;->injectSystemUiProxy(Lcom/honeyspace/gesture/hint/GestureHintHelper;Lcom/honeyspace/sdk/systemui/SystemUiProxy;)V

    goto/16 :goto_0

    :pswitch_2
    new-instance v0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    iget-object v1, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v2

    iget-object v1, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    new-instance v5, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;

    iget-object v1, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    new-instance v6, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;

    iget-object v7, p0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v7}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v7

    iget-object v8, p0, Lgl/t;->d0:Ljavax/inject/Provider;

    invoke-interface {v8}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v9, p0, Lgl/t;->P:Ljavax/inject/Provider;

    invoke-direct {v6, v7, v8, v9}, Lcom/honeyspace/gesture/utils/LaunchTaskHelper;-><init>(Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Ljavax/inject/Provider;)V

    iget-object v7, p0, Lgl/t;->g2:Ljavax/inject/Provider;

    invoke-interface {v7}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    invoke-direct {v5, v1, v6, v7}, Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;-><init>(Landroid/content/Context;Lcom/honeyspace/gesture/utils/LaunchTaskHelper;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;)V

    iget-object p0, p0, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v6, p0

    check-cast v6, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/gesture/overlaywindow/LeashOverlayWindowImpl;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    goto :goto_0

    :pswitch_3
    new-instance v0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    iget-object v1, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    invoke-virtual {p0}, Lgl/t;->q0()Lcom/honeyspace/common/utils/UserUnlockSource;

    move-result-object p0

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/common/utils/UserUnlockSource;)V

    goto :goto_0

    :pswitch_4
    new-instance v0, Lcom/honeyspace/gesture/datasource/PipSource;

    iget-object v1, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    iget-object p0, p0, Lgl/t;->J2:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wm/shell/pip/d;

    invoke-direct {v0, v1, v2, p0}, Lcom/honeyspace/gesture/datasource/PipSource;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/android/wm/shell/pip/d;)V

    :goto_0
    move-object p0, v0

    :goto_1
    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    iget p0, p0, Lgl/s;->b:I

    invoke-direct {v0, p0}, Ljava/lang/AssertionError;-><init>(I)V

    throw v0

    :cond_1
    invoke-virtual {p0}, Lgl/s;->a()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_2
    packed-switch v0, :pswitch_data_1

    new-instance v0, Ljava/lang/AssertionError;

    iget p0, p0, Lgl/s;->b:I

    invoke-direct {v0, p0}, Ljava/lang/AssertionError;-><init>(I)V

    throw v0

    :pswitch_5
    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    new-instance v2, Li8/g;

    invoke-direct {v2, v1, p0}, Li8/g;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object p0, v0, Lgl/t;->a0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/BackgroundUtils;

    iput-object p0, v2, Li8/g;->backgroundUtils:Lcom/honeyspace/sdk/BackgroundUtils;

    iget-object p0, v0, Lgl/t;->g1:Ljavax/inject/Provider;

    iput-object p0, v2, Li8/g;->capturedBlurViewModel:Ljavax/inject/Provider;

    iget-object p0, v0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object p0, v2, Li8/g;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    goto/16 :goto_4

    :pswitch_6
    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lgl/s;->a:Lgl/t;

    iget-object v2, v2, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    new-instance v3, Lnl/p;

    invoke-direct {v3, v1, v2, p0}, Lnl/p;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    iget-object p0, v0, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object p0, v3, Lnl/p;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    goto/16 :goto_3

    :pswitch_7
    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lgl/s;->a:Lgl/t;

    iget-object v2, v2, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    iget-object v3, p0, Lgl/s;->a:Lgl/t;

    iget-object v3, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->P:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lh8/y2;

    new-instance v4, Lnl/m;

    invoke-direct {v4, v1, v2, v3, p0}, Lnl/m;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineScope;Lh8/y2;)V

    iget-object p0, v0, Lgl/t;->e1:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lnl/p;

    iput-object p0, v4, Lnl/m;->viewFileUtils:Lnl/p;

    iget-object p0, v0, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object p0, v4, Lnl/m;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    goto/16 :goto_2

    :pswitch_8
    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    new-instance v2, Lml/o;

    invoke-direct {v2, v1, p0}, Lml/o;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object p0, v0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object p0, v2, Lml/o;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    goto/16 :goto_4

    :pswitch_9
    new-instance v2, Ldi/o;

    invoke-direct {v2}, Ldi/o;-><init>()V

    goto/16 :goto_4

    :pswitch_a
    new-instance v2, Ldi/j;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->U0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lti/w;

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v3, p0, Lgl/s;->a:Lgl/t;

    iget-object v3, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->V0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lgi/l;

    invoke-direct {v2, v0, v1, v3, p0}, Ldi/j;-><init>(Lti/w;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlinx/coroutines/CoroutineDispatcher;Lgi/l;)V

    goto/16 :goto_4

    :pswitch_b
    new-instance v2, Ldi/m;

    invoke-direct {v2}, Ldi/m;-><init>()V

    goto/16 :goto_4

    :pswitch_c
    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->U0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lti/w;

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->Z0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ldi/m;

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v6

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->V0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v7, p0

    check-cast v7, Lgi/l;

    new-instance p0, Ldi/l;

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Ldi/l;-><init>(Lti/w;Ldi/m;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlinx/coroutines/CoroutineDispatcher;Lgi/l;)V

    iget-object v0, v0, Lgl/t;->a1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldi/j;

    iput-object v0, p0, Ldi/l;->legacyRestoreHelper:Ldi/j;

    goto/16 :goto_4

    :pswitch_d
    new-instance v2, Ldi/g;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->U0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lti/w;

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {p0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    invoke-direct {v2, v0, v1, p0}, Ldi/g;-><init>(Lti/w;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlinx/coroutines/CoroutineDispatcher;)V

    goto/16 :goto_4

    :pswitch_e
    new-instance v2, Lpi/k;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-direct {v2, p0}, Lpi/k;-><init>(Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    goto/16 :goto_4

    :pswitch_f
    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->g:Lvi/b;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Lwi/a;

    invoke-direct {p0}, Lwi/a;-><init>()V

    invoke-static {p0}, Ldagger/internal/Preconditions;->checkNotNullFromProvides(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Lwi/a;

    goto/16 :goto_4

    :pswitch_10
    new-instance v2, Lgi/l;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lgi/l;-><init>(Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_11
    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, p0, Lgl/t;->g:Lvi/b;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "context"

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-class v1, Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase;

    const-string v4, "appsedge.db"

    invoke-static {p0, v1, v4}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object p0

    new-array v1, v3, [Lvi/a;

    iget-object v0, v0, Lvi/b;->a:Lvi/a;

    const/4 v4, 0x0

    aput-object v0, v1, v4

    iget-object v0, p0, Lf3/b0;->p:Ljava/util/HashSet;

    if-nez v0, :cond_3

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lf3/b0;->p:Ljava/util/HashSet;

    :cond_3
    aget-object v0, v1, v4

    iget-object v4, p0, Lf3/b0;->p:Ljava/util/HashSet;

    invoke-static {v4}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lf3/b0;->p:Ljava/util/HashSet;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lvi/a;

    iget-object v1, p0, Lf3/b0;->n:Lf/u0;

    invoke-virtual {v1, v0}, Lf/u0;->t([Lvi/a;)V

    iput-boolean v3, p0, Lf3/b0;->k:Z

    iput-boolean v3, p0, Lf3/b0;->l:Z

    iput-boolean v3, p0, Lf3/b0;->i:Z

    invoke-virtual {p0}, Lf3/b0;->a()Lf3/d0;

    move-result-object p0

    check-cast p0, Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase;

    invoke-static {p0}, Ldagger/internal/Preconditions;->checkNotNullFromProvides(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase;

    goto/16 :goto_4

    :pswitch_12
    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, p0, Lgl/t;->g:Lvi/b;

    iget-object p0, p0, Lgl/t;->T0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase;

    new-instance v1, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

    invoke-direct {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "database"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lti/w;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase;->r()Lui/b;

    move-result-object v2

    invoke-direct {v0, v2, v1, p0}, Lti/w;-><init>(Lui/b;Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase;)V

    invoke-static {v0}, Ldagger/internal/Preconditions;->checkNotNullFromProvides(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Lti/w;

    goto/16 :goto_4

    :pswitch_13
    new-instance v2, Lsf/g;

    invoke-direct {v2}, Lsf/g;-><init>()V

    goto/16 :goto_4

    :pswitch_14
    new-instance v2, Lsf/b;

    invoke-direct {v2}, Lsf/b;-><init>()V

    goto/16 :goto_4

    :pswitch_15
    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, p0, Lgl/t;->f:Lqh/a;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-class v0, Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB;

    const-string v1, "tasklock.db"

    invoke-static {p0, v0, v1}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object p0

    new-instance v0, Lbe/d;

    invoke-direct {v0}, Lbe/d;-><init>()V

    iget-object v1, p0, Lf3/b0;->d:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lf3/b0;->a()Lf3/d0;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB;

    invoke-static {p0}, Ldagger/internal/Preconditions;->checkNotNullFromProvides(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB;

    goto/16 :goto_4

    :pswitch_16
    new-instance v2, Lcom/honeyspace/core/repository/e;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {p0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    invoke-direct {v2, v0, v1, p0}, Lcom/honeyspace/core/repository/e;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    goto/16 :goto_4

    :pswitch_17
    new-instance v2, Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->O0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/BadgeDataSource;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, v0, v1, p0}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;-><init>(Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/source/BadgeDataSource;Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_18
    new-instance v2, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;-><init>(Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_19
    new-instance v2, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v4

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->M0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->x:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v8, p0

    check-cast v8, Lcom/honeyspace/sdk/HoneySystemSource;

    move-object v3, v2

    invoke-direct/range {v3 .. v8}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/HoneySystemSource;)V

    goto/16 :goto_4

    :pswitch_1a
    new-instance v2, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v2, v0, p0}, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V

    goto/16 :goto_4

    :pswitch_1b
    new-instance v2, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;-><init>(Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_1c
    new-instance v2, Lsf/e;

    invoke-direct {v2}, Lsf/e;-><init>()V

    goto/16 :goto_4

    :pswitch_1d
    new-instance v2, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->H0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lsf/e;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v6

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {p0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v8

    move-object v3, v2

    invoke-direct/range {v3 .. v8}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;-><init>(Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lsf/e;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    goto/16 :goto_4

    :pswitch_1e
    new-instance v2, Lcom/honeyspace/ui/common/taskChangerLayout/SlimStyle;

    invoke-direct {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/SlimStyle;-><init>()V

    goto/16 :goto_4

    :pswitch_1f
    new-instance v2, Lcom/honeyspace/ui/common/taskChangerLayout/VerticalStyle;

    invoke-direct {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/VerticalStyle;-><init>()V

    goto/16 :goto_4

    :pswitch_20
    new-instance v2, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;

    invoke-direct {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/StackStyle;-><init>()V

    goto/16 :goto_4

    :pswitch_21
    new-instance v2, Lcom/honeyspace/ui/common/taskChangerLayout/GridStyle;

    invoke-direct {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/GridStyle;-><init>()V

    goto/16 :goto_4

    :pswitch_22
    new-instance v2, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;

    invoke-direct {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/ListStyle;-><init>()V

    goto/16 :goto_4

    :pswitch_23
    new-instance v2, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->C0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->D0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->E0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->F0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->G0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->P:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/common/utils/HoneySpaceUtility;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v11

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->I0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->J0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v14, p0

    check-cast v14, Lkotlinx/coroutines/CoroutineScope;

    move-object v3, v2

    invoke-direct/range {v3 .. v14}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/ui/common/taskChangerLayout/LayoutStyle;Lcom/honeyspace/common/utils/HoneySpaceUtility;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;Lkotlinx/coroutines/CoroutineScope;)V

    goto/16 :goto_4

    :pswitch_24
    new-instance v2, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lgl/s;->a:Lgl/t;

    iget-object v3, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {p0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    invoke-direct {v2, v0, v1, v3, p0}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;)V

    goto/16 :goto_4

    :pswitch_25
    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/ui/common/InstallSessionHelper_Factory;->newInstance(Landroid/content/Context;)Lcom/honeyspace/ui/common/InstallSessionHelper;

    move-result-object v2

    iget-object p0, p0, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v2, p0}, Lcom/honeyspace/ui/common/InstallSessionHelper_MembersInjector;->injectHoneySystemSource(Lcom/honeyspace/ui/common/InstallSessionHelper;Lcom/honeyspace/sdk/HoneySystemSource;)V

    goto/16 :goto_4

    :pswitch_26
    new-instance v2, Lf9/r1;

    invoke-direct {v2}, Lf9/r1;-><init>()V

    goto/16 :goto_4

    :pswitch_27
    new-instance v2, Lf9/f0;

    invoke-direct {v2}, Lf9/f0;-><init>()V

    goto/16 :goto_4

    :pswitch_28
    new-instance v2, Lf9/m0;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lf9/m0;-><init>(Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_29
    new-instance v2, Lf9/b2;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lf9/b2;-><init>(Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_2a
    new-instance v2, Lh9/b;

    invoke-direct {v2}, Lh9/b;-><init>()V

    goto/16 :goto_4

    :pswitch_2b
    new-instance v2, Lf9/p1;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v3, p0, Lgl/s;->a:Lgl/t;

    new-instance v4, Lf9/q1;

    iget-object v3, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v4, v3}, Lf9/q1;-><init>(Landroid/content/Context;)V

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->t0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lh9/b;

    invoke-direct {v2, v0, v1, v4, p0}, Lf9/p1;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemSource;Lf9/q1;Lh9/b;)V

    goto/16 :goto_4

    :pswitch_2c
    new-instance v2, Lg9/c;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->u0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf9/p1;

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->r0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf9/l0;

    iget-object v3, p0, Lgl/s;->a:Lgl/t;

    iget-object v3, v3, Lgl/t;->v0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf9/b2;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->D:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-direct {v2, v0, v1, v3, p0}, Lg9/c;-><init>(Lf9/p1;Lf9/l0;Lf9/b2;Lcom/honeyspace/sdk/source/ShortcutDataSource;)V

    goto/16 :goto_4

    :pswitch_2d
    new-instance v2, Lf9/c2;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lf9/c2;-><init>(Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_2e
    new-instance v2, Lf9/l0;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lf9/l0;-><init>(Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_2f
    new-instance v2, Lf9/v0;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lf9/v0;-><init>(Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_30
    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/search/datamodel/repository/SuggestionDatabase;->m:Loc/a;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "context.applicationContext"

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-class v1, Lcom/honeyspace/search/datamodel/repository/SuggestionDatabase;

    const-string v2, "suggestion.db"

    invoke-static {p0, v1, v2}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object p0

    iput-boolean v3, p0, Lf3/b0;->k:Z

    iput-boolean v3, p0, Lf3/b0;->l:Z

    invoke-virtual {p0}, Lf3/b0;->a()Lf3/d0;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/search/datamodel/repository/SuggestionDatabase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    invoke-static {p0}, Ldagger/internal/Preconditions;->checkNotNullFromProvides(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Lcom/honeyspace/search/datamodel/repository/SuggestionDatabase;

    goto/16 :goto_4

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :pswitch_31
    new-instance v2, Lf9/u1;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->o0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/search/datamodel/repository/SuggestionDatabase;

    invoke-direct {v2, v0, p0}, Lf9/u1;-><init>(Landroid/content/Context;Lcom/honeyspace/search/datamodel/repository/SuggestionDatabase;)V

    goto/16 :goto_4

    :pswitch_32
    new-instance v2, Lf9/j;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lf9/j;-><init>(Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_33
    new-instance v2, Lf9/e2;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->m0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lf9/j;

    invoke-direct {v2, p0}, Lf9/e2;-><init>(Lf9/j;)V

    goto/16 :goto_4

    :pswitch_34
    new-instance v2, Lf9/y;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lf9/y;-><init>(Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_35
    new-instance v2, Lf9/t0;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lf9/t0;-><init>(Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_36
    new-instance v2, Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->q:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/DisplayHelper;

    invoke-direct {v2, v0, v1, p0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/DisplayHelper;)V

    goto/16 :goto_4

    :pswitch_37
    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    new-instance v2, Lf9/k2;

    invoke-direct {v2, v0}, Lf9/k2;-><init>(Landroid/content/Context;)V

    iget-object p0, p0, Lgl/t;->i0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    iput-object p0, v2, Lf9/k2;->dexModeHelper:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    goto/16 :goto_4

    :pswitch_38
    new-instance v2, Ln8/e;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, v0, p0}, Ln8/e;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_39
    new-instance v2, Lcom/honeyspace/common/utils/AccessibilityUtils;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/honeyspace/common/utils/AccessibilityUtils;-><init>(Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_3a
    new-instance v2, Lcom/honeyspace/common/boost/CustomFrequencyManager;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/honeyspace/common/boost/CustomFrequencyManager;-><init>(Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_3b
    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {p0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideTransitionDispatcherFactory;->provideTransitionDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    goto/16 :goto_4

    :pswitch_3c
    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lgl/s;->a:Lgl/t;

    iget-object v2, v2, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->d0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v1, v2, p0}, Lcom/honeyspace/common/boost/DvfsManager_Factory;->newInstance(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)Lcom/honeyspace/common/boost/DvfsManager;

    move-result-object v2

    iget-object p0, v0, Lgl/t;->e0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/boost/CustomFrequencyManager;

    invoke-static {v2, p0}, Lcom/honeyspace/common/boost/DvfsManager_MembersInjector;->injectCustomFrequencyManager(Lcom/honeyspace/common/boost/DvfsManager;Lcom/honeyspace/common/boost/CustomFrequencyManager;)V

    goto/16 :goto_4

    :pswitch_3d
    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lgl/s;->a:Lgl/t;

    iget-object v2, v2, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object v3, p0, Lgl/s;->a:Lgl/t;

    iget-object v3, v3, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, p0, Lgl/s;->a:Lgl/t;

    iget-object v4, v4, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v4}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->I:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;

    invoke-static {v1, v2, v3, v4, p0}, Lcom/honeyspace/common/log/SALogging_Factory;->newInstance(Landroid/content/Context;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/common/plugin/HPlugInAutoBackup;)Lcom/honeyspace/common/log/SALogging;

    move-result-object v2

    iget-object p0, v0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {v2, p0}, Lcom/honeyspace/common/log/SALogging_MembersInjector;->injectGeneratedComponentManager(Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    goto/16 :goto_4

    :pswitch_3e
    new-instance v2, Lcom/honeyspace/core/repository/o;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->y:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/data/db/IconDB;

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lgl/s;->a:Lgl/t;

    iget-object v3, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, v0, v1, v3, p0}, Lcom/honeyspace/core/repository/o;-><init>(Lcom/honeyspace/data/db/IconDB;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_3f
    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    new-instance v2, Li8/i;

    invoke-direct {v2, v0}, Li8/i;-><init>(Landroid/content/Context;)V

    iget-object p0, p0, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p0, v2, Li8/i;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    goto/16 :goto_4

    :pswitch_40
    new-instance v2, Lv4/b;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lv4/b;-><init>(Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_41
    new-instance v2, Lcom/honeyspace/core/repository/q;

    invoke-direct {v2}, Lcom/honeyspace/core/repository/q;-><init>()V

    goto/16 :goto_4

    :pswitch_42
    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, p0, Lgl/t;->e:Loc/a;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-class v0, Lcom/honeyspace/data/db/PostPositionDB;

    const-string v1, "postposition.db"

    invoke-static {p0, v0, v1}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object p0

    invoke-virtual {p0}, Lf3/b0;->b()V

    invoke-virtual {p0}, Lf3/b0;->a()Lf3/d0;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/data/db/PostPositionDB;

    invoke-static {p0}, Ldagger/internal/Preconditions;->checkNotNullFromProvides(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Lcom/honeyspace/data/db/PostPositionDB;

    goto/16 :goto_4

    :pswitch_43
    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {p0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    new-instance v2, Lcom/honeyspace/core/repository/f2;

    invoke-direct {v2, v1, p0}, Lcom/honeyspace/core/repository/f2;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    iget-object p0, v0, Lgl/t;->V:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/data/db/PostPositionDB;

    iput-object p0, v2, Lcom/honeyspace/core/repository/f2;->database:Lcom/honeyspace/data/db/PostPositionDB;

    goto/16 :goto_4

    :pswitch_44
    new-instance v2, Lcom/honeyspace/core/repository/t2;

    invoke-direct {v2}, Lcom/honeyspace/core/repository/t2;-><init>()V

    goto/16 :goto_4

    :pswitch_45
    new-instance v2, Lcom/honeyspace/core/repository/e1;

    invoke-direct {v2}, Lcom/honeyspace/core/repository/e1;-><init>()V

    goto/16 :goto_4

    :pswitch_46
    new-instance v2, Ls8/k;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {p0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    invoke-direct {v2, v0, p0}, Ls8/k;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    goto/16 :goto_4

    :pswitch_47
    new-instance v2, Lcom/honeyspace/core/repository/l2;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lgl/s;->a:Lgl/t;

    iget-object v3, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->R:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lg5/d;

    invoke-direct {v2, v0, v1, v3, p0}, Lcom/honeyspace/core/repository/l2;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lg5/d;)V

    goto/16 :goto_4

    :pswitch_48
    new-instance v2, Lh8/j3;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {p0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    invoke-direct {v2, v0, v1, p0}, Lh8/j3;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlinx/coroutines/CoroutineDispatcher;)V

    goto/16 :goto_4

    :pswitch_49
    new-instance v2, Lo8/c;

    invoke-direct {v2}, Lo8/c;-><init>()V

    goto/16 :goto_4

    :pswitch_4a
    new-instance v2, Lo8/d;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->L:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lo8/c;

    invoke-direct {v2, v0, p0}, Lo8/d;-><init>(Landroid/content/Context;Lo8/c;)V

    goto/16 :goto_4

    :pswitch_4b
    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl_Factory;->newInstance(Landroid/content/Context;)Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;

    move-result-object v2

    iget-object p0, p0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {v2, p0}, Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl_MembersInjector;->injectGeneratedComponentManager(Lcom/honeyspace/ui/common/iconview/style/IconStyleCreatorImpl;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    goto/16 :goto_4

    :pswitch_4c
    new-instance v2, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;-><init>(Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_4d
    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lgl/s;->a:Lgl/t;

    iget-object v2, v2, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget-object v3, p0, Lgl/s;->a:Lgl/t;

    iget-object v3, v3, Lgl/t;->I:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/common/plugin/HPlugInAutoBackup;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->J:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/IconStyleCreator;

    new-instance v4, Lp8/w;

    invoke-direct {v4, v1, v2, v3, p0}, Lp8/w;-><init>(Landroid/content/Context;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;Lcom/honeyspace/common/plugin/HPlugInAutoBackup;Lcom/honeyspace/sdk/IconStyleCreator;)V

    iget-object p0, v0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {p0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    iput-object p0, v4, Lp8/y;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object p0, v0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    iput-object p0, v4, Lp8/y;->applicationScope:Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, v0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lq8/g;

    iput-object p0, v4, Lp8/w;->honeySpaceComponentManager:Lq8/g;

    :goto_2
    move-object v2, v4

    goto/16 :goto_4

    :pswitch_4e
    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, p0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    new-instance v2, Lp8/i0;

    invoke-direct {v2, v0}, Lp8/i0;-><init>(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object v0, p0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    iput-object v0, v2, Lp8/y;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v0, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    iput-object v0, v2, Lp8/y;->applicationScope:Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, p0, Lgl/t;->x:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iput-object p0, v2, Lp8/i0;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    goto/16 :goto_4

    :pswitch_4f
    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, p0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    new-instance v2, Lp8/c;

    invoke-direct {v2, v0}, Lp8/c;-><init>(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object v0, p0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    iput-object v0, v2, Lp8/y;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object p0, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    iput-object p0, v2, Lp8/y;->applicationScope:Lkotlinx/coroutines/CoroutineScope;

    goto/16 :goto_4

    :pswitch_50
    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    new-instance v2, Lp8/u0;

    invoke-direct {v2, v1, p0}, Lp8/u0;-><init>(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;Landroid/content/Context;)V

    iget-object p0, v0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {p0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    iput-object p0, v2, Lp8/y;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object p0, v0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    iput-object p0, v2, Lp8/y;->applicationScope:Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, v0, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object p0, v2, Lp8/u0;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object p0, v0, Lgl/t;->x:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iput-object p0, v2, Lp8/u0;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    goto/16 :goto_4

    :pswitch_51
    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    new-instance v2, Lo8/b;

    invoke-direct {v2}, Lo8/b;-><init>()V

    iget-object v0, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    iput-object v0, v2, Lo8/b;->coroutineScope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, p0, Lgl/t;->F:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lp8/u0;

    iput-object v0, v2, Lo8/b;->homescreenController:Lp8/u0;

    iget-object v0, p0, Lgl/t;->G:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lp8/c;

    iput-object v0, v2, Lo8/b;->appscreenController:Lp8/c;

    iget-object v0, p0, Lgl/t;->H:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lp8/i0;

    iput-object v0, v2, Lo8/b;->folderController:Lp8/i0;

    iget-object v0, p0, Lgl/t;->K:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lp8/w;

    iput-object v0, v2, Lo8/b;->commonController:Lp8/w;

    iget-object p0, p0, Lgl/t;->M:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lo8/d;

    iput-object p0, v2, Lo8/b;->hPluginManagerImpl:Lo8/d;

    goto/16 :goto_4

    :pswitch_52
    new-instance v2, Lh8/y2;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v6

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v8

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v9

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->N:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lo8/b;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->t:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lq8/k;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->O:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v12, p0

    check-cast v12, Lh8/j3;

    move-object v3, v2

    invoke-direct/range {v3 .. v12}, Lh8/y2;-><init>(Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lo8/b;Lq8/k;Lh8/j3;)V

    goto/16 :goto_4

    :pswitch_53
    new-instance v2, Lcom/honeyspace/core/repository/o2;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v2, v0, p0}, Lcom/honeyspace/core/repository/o2;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V

    goto/16 :goto_4

    :pswitch_54
    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    new-instance v4, Lcom/honeyspace/core/repository/h1;

    iget-object v2, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v2}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v2

    iget-object v1, v1, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    invoke-direct {v4, v2, v1}, Lcom/honeyspace/core/repository/h1;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;)V

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v5

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->B:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lv8/i0;

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->D:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->A:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v9, p0

    check-cast v9, Lq8/g;

    new-instance p0, Lcom/honeyspace/core/repository/q1;

    move-object v2, p0

    invoke-direct/range {v2 .. v9}, Lcom/honeyspace/core/repository/q1;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/core/repository/h1;Landroid/content/Context;Lv8/i0;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lq8/g;)V

    iget-object v0, v0, Lgl/t;->P:Ljavax/inject/Provider;

    iput-object v0, p0, Lcom/honeyspace/core/repository/q1;->spaceUtilityProvider:Ljavax/inject/Provider;

    goto/16 :goto_4

    :pswitch_55
    new-instance v2, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {p0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    invoke-direct {v2, v0, v1, p0}, Lcom/honeyspace/common/utils/BroadcastDispatcher;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    goto/16 :goto_4

    :pswitch_56
    new-instance v2, Lcom/honeyspace/core/repository/d1;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v2, v0, p0}, Lcom/honeyspace/core/repository/d1;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V

    goto/16 :goto_4

    :pswitch_57
    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, p0, Lgl/t;->d:Loc/a;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-class v0, Lcom/honeyspace/data/db/IconDB;

    const-string v1, "Icon.db"

    invoke-static {p0, v0, v1}, Lk9/c;->r(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Lf3/b0;

    move-result-object p0

    invoke-virtual {p0}, Lf3/b0;->b()V

    iput-boolean v3, p0, Lf3/b0;->i:Z

    invoke-virtual {p0}, Lf3/b0;->a()Lf3/d0;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/data/db/IconDB;

    invoke-static {p0}, Ldagger/internal/Preconditions;->checkNotNullFromProvides(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Lcom/honeyspace/data/db/IconDB;

    goto/16 :goto_4

    :pswitch_58
    new-instance v2, Lv8/i0;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v4

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->y:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/data/db/IconDB;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v7

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v8

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->z:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->A:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v11, p0

    check-cast v11, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    move-object v3, v2

    invoke-direct/range {v3 .. v11}, Lv8/i0;-><init>(Landroid/content/Context;Lcom/honeyspace/data/db/IconDB;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/source/OpenThemeDataSource;Lcom/honeyspace/common/utils/BroadcastDispatcher;)V

    goto/16 :goto_4

    :pswitch_59
    new-instance v2, Lcom/honeyspace/core/repository/t0;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->B:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lv8/i0;

    invoke-direct {v2, p0}, Lcom/honeyspace/core/repository/t0;-><init>(Lv8/i0;)V

    goto/16 :goto_4

    :pswitch_5a
    new-instance v2, Lcom/honeyspace/core/repository/s0;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->C:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/core/repository/t0;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->Q:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/core/repository/q1;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    new-instance v6, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {v6, v0}, Lcom/honeyspace/core/repository/PredictionDataSourceImpl;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->S:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->T:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/core/repository/e1;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->U:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v9, p0

    check-cast v9, Lcom/honeyspace/core/repository/t2;

    move-object v3, v2

    invoke-direct/range {v3 .. v9}, Lcom/honeyspace/core/repository/s0;-><init>(Lcom/honeyspace/core/repository/t0;Lcom/honeyspace/core/repository/q1;Lcom/honeyspace/core/repository/PredictionDataSourceImpl;Lcom/honeyspace/sdk/source/RecentTaskDataSource;Lcom/honeyspace/core/repository/e1;Lcom/honeyspace/core/repository/t2;)V

    goto/16 :goto_4

    :pswitch_5b
    new-instance v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v2, v0, p0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V

    goto/16 :goto_4

    :pswitch_5c
    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lgl/s;->a:Lgl/t;

    iget-object v2, v2, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lq8/g;

    new-instance v3, Lu4/n;

    invoke-direct {v3, v1, v2, p0}, Lu4/n;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lq8/g;)V

    iget-object p0, v0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object p0, v3, Lu4/n;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget-object p0, v0, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object p0, v3, Lu4/n;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object p0, v0, Lgl/t;->x:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iput-object p0, v3, Lu4/n;->commonSettingsSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object p0, v0, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p0, v3, Lu4/n;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object p0, v0, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p0, v3, Lu4/n;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object p0, v0, Lgl/t;->W:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/database/PostPositionDataSource;

    iput-object p0, v3, Lu4/n;->postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    iget-object p0, v0, Lgl/t;->X:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

    iput-object p0, v3, Lu4/n;->eventSource:Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

    :goto_3
    move-object v2, v3

    goto/16 :goto_4

    :pswitch_5d
    new-instance v2, Lcom/honeyspace/core/repository/p;

    invoke-direct {v2}, Lcom/honeyspace/core/repository/p;-><init>()V

    goto/16 :goto_4

    :pswitch_5e
    new-instance v2, Lgl/p;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    invoke-direct {v2, p0}, Lgl/p;-><init>(Lgl/t;)V

    goto/16 :goto_4

    :pswitch_5f
    new-instance v2, Lcom/honeyspace/core/repository/g0;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v2, v0, p0}, Lcom/honeyspace/core/repository/g0;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V

    goto/16 :goto_4

    :pswitch_60
    new-instance v2, Lq8/c;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-direct {v2, v0, v1, p0}, Lq8/c;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    goto/16 :goto_4

    :pswitch_61
    new-instance v2, Lcom/honeyspace/common/utils/DisplayHelper;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {p0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/honeyspace/common/utils/DisplayHelper;-><init>(Landroid/content/Context;)V

    goto/16 :goto_4

    :pswitch_62
    new-instance v2, Lq8/k;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lgl/s;->a:Lgl/t;

    iget-object v3, v3, Lgl/t;->q:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/common/utils/DisplayHelper;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->s:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lq8/c;

    invoke-direct {v2, v0, v1, v3, p0}, Lq8/k;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/DisplayHelper;Lq8/c;)V

    goto/16 :goto_4

    :pswitch_63
    new-instance v2, Lq8/g;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lgl/s;->a:Lgl/t;

    iget-object v1, v1, Lgl/t;->t:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq8/k;

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object v3, p0, Lgl/t;->u:Lgl/s;

    invoke-virtual {p0}, Lgl/t;->l0()Lq7/i0;

    move-result-object p0

    invoke-direct {v2, v0, v1, v3, p0}, Lq8/g;-><init>(Lkotlinx/coroutines/CoroutineScope;Lq8/k;Ljavax/inject/Provider;Ljava/util/Map;)V

    goto :goto_4

    :pswitch_64
    new-instance v2, Lxf/d;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v2, v0, p0}, Lxf/d;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V

    goto :goto_4

    :pswitch_65
    new-instance v2, Lwf/d;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v2, v0, p0}, Lwf/d;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V

    goto :goto_4

    :pswitch_66
    new-instance v2, Lvf/d;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v2, v0, p0}, Lvf/d;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V

    goto :goto_4

    :pswitch_67
    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, p0, Lgl/t;->b:Lcom/honeyspace/common/di/ApplicationScopeModule;

    iget-object p0, p0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {p0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/honeyspace/common/di/ApplicationScopeModule_ProvideApplicationScopeFactory;->provideApplicationScope(Lcom/honeyspace/common/di/ApplicationScopeModule;Lkotlinx/coroutines/CoroutineDispatcher;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    goto :goto_4

    :pswitch_68
    new-instance v2, Luf/c;

    iget-object v0, p0, Lgl/s;->a:Lgl/t;

    iget-object v0, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lgl/s;->a:Lgl/t;

    iget-object p0, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v2, v0, p0}, Luf/c;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V

    :goto_4
    return-object v2

    nop

    :pswitch_data_0
    .packed-switch 0xc8
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_68
        :pswitch_67
        :pswitch_66
        :pswitch_65
        :pswitch_64
        :pswitch_63
        :pswitch_62
        :pswitch_61
        :pswitch_60
        :pswitch_5f
        :pswitch_5e
        :pswitch_5d
        :pswitch_5c
        :pswitch_5b
        :pswitch_5a
        :pswitch_59
        :pswitch_58
        :pswitch_57
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_53
        :pswitch_52
        :pswitch_51
        :pswitch_50
        :pswitch_4f
        :pswitch_4e
        :pswitch_4d
        :pswitch_4c
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
    .end packed-switch
.end method
