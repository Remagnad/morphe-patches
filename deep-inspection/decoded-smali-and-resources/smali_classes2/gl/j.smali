.class public final Lgl/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljavax/inject/Provider;


# instance fields
.field public final synthetic a:I

.field public final b:Lgl/t;

.field public final c:I

.field public final d:Ldagger/hilt/internal/GeneratedComponent;


# direct methods
.method public synthetic constructor <init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;II)V
    .locals 0

    iput p4, p0, Lgl/j;->a:I

    iput-object p1, p0, Lgl/j;->b:Lgl/t;

    iput-object p2, p0, Lgl/j;->d:Ldagger/hilt/internal/GeneratedComponent;

    iput p3, p0, Lgl/j;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 48

    move-object/from16 v0, p0

    iget-object v1, v0, Lgl/j;->b:Lgl/t;

    iget-object v2, v0, Lgl/j;->d:Ldagger/hilt/internal/GeneratedComponent;

    iget v0, v0, Lgl/j;->c:I

    packed-switch v0, :pswitch_data_0

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(I)V

    throw v1

    :pswitch_0
    new-instance v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v4

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->a0(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lfe/c;

    invoke-static {v1}, Lgl/t;->w(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lfe/a;

    invoke-static {v2}, Lgl/q;->f(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lcom/honeyspace/sdk/HoneySystemController;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v8

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v9

    invoke-static {v1}, Lgl/t;->U(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v1}, Lgl/t;->e0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Lsf/b;

    invoke-static {v1}, Lgl/t;->M(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v13, v3

    check-cast v13, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v2}, Lgl/q;->B(Lgl/q;)Ldagger/internal/DelegateFactory;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v1}, Lgl/t;->V(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v15, v1

    check-cast v15, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-object v3, v0

    invoke-direct/range {v3 .. v15}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;-><init>(Landroid/content/Context;Lfe/c;Lfe/a;Lcom/honeyspace/sdk/HoneySystemController;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lsf/b;Lcom/honeyspace/recents/OverviewEventHandler;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;)V

    return-object v0

    :pswitch_1
    new-instance v0, Lwe/c;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v1

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lwe/c;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_2
    new-instance v0, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->c0(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lze/a;

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/honeypots/taskswitcher/viewmodel/TaskSwitcherViewModel;-><init>(Lze/a;)V

    return-object v0

    :pswitch_3
    new-instance v0, Lce/l;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v2

    invoke-static {v2}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    invoke-static {v1}, Lgl/t;->X(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg5/d;

    invoke-direct {v0, v2, v3, v1}, Lce/l;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lg5/d;)V

    return-object v0

    :pswitch_4
    new-instance v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->b0(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lfe/d;

    invoke-static {v1}, Lgl/t;->e0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lsf/b;

    invoke-static {v1}, Lgl/t;->o(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lue/v0;

    invoke-static {v1}, Lgl/t;->i(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Lue/v0;

    invoke-static {v2}, Lgl/q;->f(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Lcom/honeyspace/sdk/HoneySystemController;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v10

    invoke-static {v1}, Lgl/t;->q(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v2}, Lgl/q;->B(Lgl/q;)Ldagger/internal/DelegateFactory;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v13, v3

    check-cast v13, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v15

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v16

    invoke-static {v1}, Lgl/t;->M(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v17, v3

    check-cast v17, Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {v1}, Lgl/t;->i0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v18, v1

    check-cast v18, Lsf/g;

    invoke-static {v2}, Lgl/q;->R(Lgl/q;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v19

    move-object v4, v0

    invoke-direct/range {v4 .. v19}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;-><init>(Lfe/d;Lsf/b;Lue/v0;Lue/v0;Lcom/honeyspace/sdk/HoneySystemController;Landroid/content/Context;Lcom/honeyspace/sdk/systemui/SystemUiProxy;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/recents/OverviewEventHandler;Lsf/g;Lcom/honeyspace/sdk/source/PreferenceDataSource;)V

    return-object v0

    :pswitch_5
    new-instance v0, Lmd/v;

    invoke-static {v1}, Lgl/t;->D(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-direct {v0, v2, v1}, Lmd/v;-><init>(Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/HoneySystemSource;)V

    return-object v0

    :pswitch_6
    new-instance v0, Lkd/d;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v1

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v2}, Lgl/q;->W(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmd/v;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-direct {v0, v1, v3, v4, v2}, Lkd/d;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lmd/v;Lcom/honeyspace/sdk/database/HoneyDataSource;)V

    return-object v0

    :pswitch_7
    new-instance v0, Ljd/i;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v6

    invoke-static {v1}, Lgl/t;->W(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v1}, Lgl/t;->D(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v1

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v11

    invoke-static {v2}, Lgl/q;->Y(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lkd/d;

    move-object v5, v0

    invoke-direct/range {v5 .. v12}, Ljd/i;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/RecentTaskDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkd/d;)V

    return-object v0

    :pswitch_8
    new-instance v0, Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v14

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->X(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v15, v3

    check-cast v15, Lpd/a;

    invoke-static {v2}, Lgl/q;->f(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v16, v3

    check-cast v16, Lcom/honeyspace/sdk/HoneySystemController;

    invoke-static {v2}, Lgl/q;->B(Lgl/q;)Ldagger/internal/DelegateFactory;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v17, v3

    check-cast v17, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v18, v2

    check-cast v18, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1}, Lgl/t;->g0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v19, v2

    check-cast v19, Lsf/f;

    invoke-static {v1}, Lgl/t;->e0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v20, v2

    check-cast v20, Lsf/b;

    invoke-static {v1}, Lgl/t;->i0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v21, v1

    check-cast v21, Lsf/g;

    move-object v13, v0

    invoke-direct/range {v13 .. v21}, Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;-><init>(Landroid/content/Context;Lpd/a;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneySharedData;Lsf/f;Lsf/b;Lsf/g;)V

    return-object v0

    :pswitch_9
    new-instance v0, Lcom/honeyspace/ui/common/intelligentPlatform/SmartSuggestionsHelper;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v1

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/intelligentPlatform/SmartSuggestionsHelper;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_a
    new-instance v0, Lad/e;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-direct {v0, v2, v1}, Lad/e;-><init>(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/HoneySystemSource;)V

    return-object v0

    :pswitch_b
    new-instance v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v4

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->U(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Ldd/a;

    invoke-static {v2}, Lgl/q;->B(Lgl/q;)Ldagger/internal/DelegateFactory;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v2}, Lgl/q;->j0(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    invoke-static {v2}, Lgl/q;->O0(Lgl/q;)Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object v8

    invoke-static {v2}, Lgl/q;->S(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/honeyspace/ui/common/intelligentPlatform/SmartSuggestionsHelper;

    invoke-static {v1}, Lgl/t;->b0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lcom/honeyspace/common/log/SALogging;

    move-object v3, v0

    invoke-direct/range {v3 .. v10}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;-><init>(Landroid/content/Context;Ldd/a;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/ui/common/intelligentPlatform/SmartSuggestionsHelper;Lcom/honeyspace/common/log/SALogging;)V

    return-object v0

    :pswitch_c
    new-instance v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;

    invoke-direct {v0}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;-><init>()V

    return-object v0

    :pswitch_d
    new-instance v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;

    invoke-direct {v0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/SpaceSharedViewModel;-><init>()V

    return-object v0

    :pswitch_e
    new-instance v0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v2}, Lgl/q;->B(Lgl/q;)Ldagger/internal/DelegateFactory;

    move-result-object v5

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v1}, Lgl/t;->j(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v6

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-static {v2}, Lgl/q;->l(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v7

    invoke-interface {v7}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {v2}, Lgl/q;->R(Lgl/q;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v8

    invoke-static {v1}, Lgl/t;->b0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/honeyspace/common/log/SALogging;

    move-object v1, v0

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    invoke-direct/range {v1 .. v8}, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/log/SALogging;)V

    return-object v0

    :pswitch_f
    check-cast v2, Lgl/q;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v0

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v2}, Lgl/q;->P(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lgc/b;

    invoke-static {v2}, Lgl/q;->G(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lgc/a;

    invoke-static {v2}, Lgl/q;->x(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/honeyspace/sdk/HoneyActionController;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1}, Lgl/t;->h(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/sdk/source/BadgeDataSource;

    invoke-static {v1}, Lgl/t;->j0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcc/f;

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v2}, Lgl/q;->j(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-static {v1}, Lgl/t;->b0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/honeyspace/common/log/SALogging;

    invoke-static {v2}, Lgl/q;->P0(Lgl/q;)Lcc/c;

    move-result-object v13

    invoke-static {v2}, Lgl/q;->N(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-static {v2}, Lgl/q;->N0(Lgl/q;)Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object v15

    invoke-static {v1}, Lgl/t;->k0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Lcom/honeyspace/common/reflection/UserManagerReflection;

    invoke-static/range {v3 .. v16}, Lta/g;->h(Landroid/content/Context;Lgc/b;Lgc/a;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/BadgeDataSource;Lcc/f;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/common/log/SALogging;Lcc/c;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/common/reflection/UserManagerReflection;)Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->F0(Lgl/q;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;)V

    return-object v0

    :pswitch_10
    new-instance v0, Lrc/h;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v1}, Lgl/t;->M(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/recents/OverviewEventHandler;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-direct {v0, v3, v4, v2, v1}, Lrc/h;-><init>(Landroid/content/Context;Lcom/honeyspace/recents/OverviewEventHandler;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySystemSource;)V

    return-object v0

    :pswitch_11
    new-instance v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v6

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->O(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Luc/a;

    invoke-static {v1}, Lgl/t;->f0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Lsf/e;

    invoke-static {v1}, Lgl/t;->g0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Lsf/f;

    invoke-static {v1}, Lgl/t;->e0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Lsf/b;

    invoke-static {v1}, Lgl/t;->j(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-static {v1}, Lgl/t;->i0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Lsf/g;

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v13, v3

    check-cast v13, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v1}, Lgl/t;->C(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Lcom/honeyspace/common/utils/HoneySpaceUtility;

    invoke-static {v2}, Lgl/q;->R(Lgl/q;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v15

    invoke-static {v1}, Lgl/t;->e(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Lsf/a;

    invoke-static {v1}, Lgl/t;->h0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v17, v1

    check-cast v17, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;

    move-object v5, v0

    invoke-direct/range {v5 .. v17}, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;-><init>(Landroid/content/Context;Luc/a;Lsf/e;Lsf/f;Lsf/b;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lsf/g;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/utils/HoneySpaceUtility;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lsf/a;Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;)V

    return-object v0

    :pswitch_12
    new-instance v0, Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v19

    invoke-static {v1}, Lgl/t;->r(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v20, v3

    check-cast v20, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v21, v2

    check-cast v21, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1}, Lgl/t;->b0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v22, v2

    check-cast v22, Lcom/honeyspace/common/log/SALogging;

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v23, v1

    check-cast v23, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-object/from16 v18, v0

    invoke-direct/range {v18 .. v23}, Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;-><init>(Landroid/content/Context;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    return-object v0

    :pswitch_13
    new-instance v0, Ll9/b;

    invoke-static {v1}, Lgl/t;->c0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf9/p1;

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/honeyspace/sdk/HoneySystemSource;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v2}, Lgl/q;->R(Lgl/q;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v7

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v8

    invoke-static {v2}, Lgl/q;->a(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lf9/f;

    move-object v1, v0

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    invoke-direct/range {v1 .. v8}, Ll9/b;-><init>(Lf9/p1;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lf9/f;)V

    return-object v0

    :pswitch_14
    new-instance v0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->R0(Lgl/q;)Lo9/k0;

    move-result-object v11

    invoke-static {v2}, Lgl/q;->I(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Lo9/n;

    invoke-static {v2}, Lgl/q;->H(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v13, v3

    check-cast v13, Lo9/m;

    invoke-static {v1}, Lgl/t;->F(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Lo9/k;

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v15

    invoke-static {v1}, Lgl/t;->a0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v16, v1

    check-cast v16, Lf9/u0;

    move-object v10, v0

    invoke-direct/range {v10 .. v16}, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;-><init>(Lo9/k0;Lo9/n;Lo9/m;Lo9/k;Lcom/honeyspace/common/di/HoneySpaceInfo;Lf9/u0;)V

    return-object v0

    :pswitch_15
    check-cast v2, Lgl/q;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v0

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v1}, Lgl/t;->D(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v1}, Lgl/t;->k0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/reflection/UserManagerReflection;

    invoke-static {v0, v3, v4, v1}, Lta/g;->k(Landroid/content/Context;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/common/reflection/UserManagerReflection;)Ldc/r;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->E0(Lgl/q;Ldc/r;)V

    return-object v0

    :pswitch_16
    new-instance v0, Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v2}, Lgl/q;->E(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-static {v2}, Lgl/q;->b(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-static {v2}, Lgl/q;->l(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-direct {v0, v1, v3, v4, v2}, Lcom/honeyspace/ui/common/model/HiddenEventOperator;-><init>(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/common/utils/CoverSyncHelper;)V

    return-object v0

    :pswitch_17
    new-instance v0, Ldc/m;

    move-object v5, v0

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v6

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lcom/honeyspace/sdk/HoneySystemSource;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v1}, Lgl/t;->D(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    invoke-static {v2}, Lgl/q;->E(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-static {v2}, Lgl/q;->b(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-static {v1}, Lgl/t;->p(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v13

    invoke-static {v2}, Lgl/q;->R(Lgl/q;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v14

    invoke-static {v2}, Lgl/q;->v(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v15, v3

    check-cast v15, Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    invoke-static {v2}, Lgl/q;->l(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v16, v3

    check-cast v16, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {v2}, Lgl/q;->h(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v17, v3

    check-cast v17, Lcom/honeyspace/ui/common/model/ChangeMessage;

    invoke-static {v1}, Lgl/t;->j(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v18, v3

    check-cast v18, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-static {v2}, Lgl/q;->T0(Lgl/q;)Lcom/honeyspace/ui/common/model/StkOperator;

    move-result-object v19

    invoke-static {v2}, Lgl/q;->n0(Lgl/q;)Lcom/honeyspace/core/repository/j;

    move-result-object v20

    invoke-static {v1}, Lgl/t;->g(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v21, v1

    check-cast v21, Lcom/honeyspace/sdk/source/AppTimerDataSource;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v22, v1

    check-cast v22, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v23, v1

    check-cast v23, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-direct/range {v5 .. v23}, Ldc/m;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/ui/common/model/HiddenEventOperator;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/ui/common/model/ChangeMessage;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/ui/common/model/StkOperator;Lcom/honeyspace/sdk/database/DataSanitizer;Lcom/honeyspace/sdk/source/AppTimerDataSource;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;)V

    return-object v0

    :pswitch_18
    check-cast v2, Lgl/q;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v0

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v2}, Lgl/q;->h(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/ui/common/model/ChangeMessage;

    invoke-static {v2}, Lgl/q;->L0(Lgl/q;)Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object v6

    invoke-static {v2}, Lgl/q;->G(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lgc/a;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v1}, Lgl/t;->D(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    invoke-static {v2}, Lgl/q;->x(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/honeyspace/sdk/HoneyActionController;

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v11

    invoke-static {v2}, Lgl/q;->P(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lgc/b;

    invoke-static {v2}, Lgl/q;->m0(Lgl/q;)Lcom/honeyspace/ui/common/model/ChangeDialer;

    move-result-object v13

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v1}, Lgl/t;->u(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-static {v1}, Lgl/t;->r(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    invoke-static {v2}, Lgl/q;->R(Lgl/q;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v17

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v18, v0

    check-cast v18, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v2}, Lgl/q;->B(Lgl/q;)Ldagger/internal/DelegateFactory;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v19, v0

    check-cast v19, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v1}, Lgl/t;->j0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v20, v0

    check-cast v20, Lcc/f;

    invoke-static {v2}, Lgl/q;->j(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v21, v0

    check-cast v21, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-static {v1}, Lgl/t;->k(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v22, v0

    check-cast v22, Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

    invoke-static {v1}, Lgl/t;->j(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v23, v0

    check-cast v23, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-static {v2}, Lgl/q;->T0(Lgl/q;)Lcom/honeyspace/ui/common/model/StkOperator;

    move-result-object v24

    invoke-static {v2}, Lgl/q;->b(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v25, v0

    check-cast v25, Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-static {v1}, Lgl/t;->b0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v26, v0

    check-cast v26, Lcom/honeyspace/common/log/SALogging;

    invoke-static {v2}, Lgl/q;->f(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v27, v0

    check-cast v27, Lcom/honeyspace/sdk/HoneySystemController;

    invoke-static {v2}, Lgl/q;->P0(Lgl/q;)Lcc/c;

    move-result-object v28

    invoke-static {v1}, Lgl/t;->p(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v29, v0

    check-cast v29, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-static {v2}, Lgl/q;->E(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v30, v0

    check-cast v30, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v31

    invoke-static {v2}, Lgl/q;->d0(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v32, v0

    check-cast v32, Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    invoke-static {v1}, Lgl/t;->g(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v33, v0

    check-cast v33, Lcom/honeyspace/sdk/source/AppTimerDataSource;

    invoke-static/range {v3 .. v33}, Lta/g;->g(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/model/ChangeMessage;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lgc/a;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/common/di/HoneySpaceInfo;Lgc/b;Lcom/honeyspace/ui/common/model/ChangeDialer;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;Lcc/f;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/sdk/source/ExternalMethodEventSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/ui/common/model/StkOperator;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/sdk/HoneySystemController;Lcc/c;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/common/ui/taskbar/TaskbarController;Lcom/honeyspace/sdk/source/AppTimerDataSource;)Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->B0(Lgl/q;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)V

    return-object v0

    :pswitch_19
    new-instance v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatSharedViewModel;

    invoke-static {v1}, Lgl/t;->j(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatSharedViewModel;-><init>(Lcom/honeyspace/sdk/source/DeviceStatusSource;)V

    return-object v0

    :pswitch_1a
    new-instance v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v2}, Lgl/q;->B(Lgl/q;)Ldagger/internal/DelegateFactory;

    move-result-object v5

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v6

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v1}, Lgl/t;->s(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v8

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/utils/ClassicDexModeHelper;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    return-object v0

    :pswitch_1b
    check-cast v2, Lgl/q;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v0

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v2}, Lgl/q;->R(Lgl/q;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v5

    invoke-static {v2}, Lgl/q;->B(Lgl/q;)Ldagger/internal/DelegateFactory;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v2}, Lgl/q;->Z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/common/utils/SupportedGridStyle;

    invoke-static {v1}, Lgl/t;->b0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/common/log/SALogging;

    invoke-static/range {v3 .. v8}, Lta/g;->f(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/common/utils/SupportedGridStyle;Lcom/honeyspace/common/log/SALogging;)Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->y0(Lgl/q;Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;)V

    return-object v0

    :pswitch_1c
    new-instance v0, Ljb/d;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v4

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v5

    invoke-static {v1}, Lgl/t;->D(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v2}, Lgl/q;->l(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {v2}, Lgl/q;->E(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-static {v1}, Lgl/t;->W(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    move-object v3, v0

    invoke-direct/range {v3 .. v10}, Ljb/d;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/sdk/source/RecentTaskDataSource;)V

    return-object v0

    :pswitch_1d
    check-cast v2, Lgl/q;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v0

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v5

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v2}, Lgl/q;->w(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lmb/a;

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v2}, Lgl/q;->x(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/sdk/HoneyActionController;

    invoke-static {v2}, Lgl/q;->K0(Lgl/q;)Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object v10

    invoke-static {v2}, Lgl/q;->R(Lgl/q;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v11

    invoke-static {v2}, Lgl/q;->d0(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    invoke-static {v1}, Lgl/t;->W(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    invoke-static/range {v3 .. v13}, Lta/g;->e(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/HoneySharedData;Lmb/a;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/ui/taskbar/TaskbarController;Lcom/honeyspace/sdk/source/RecentTaskDataSource;)Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->x0(Lgl/q;Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;)V

    return-object v0

    :pswitch_1e
    new-instance v0, Llk/t;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v4

    invoke-static {v1}, Lgl/t;->P(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lmk/a;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->b(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-static {v1}, Lgl/t;->W(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    invoke-static {v2}, Lgl/q;->E(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v1}, Lgl/t;->Y(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Lmi/e;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v2

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v12

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v1

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v13

    move-object v3, v0

    invoke-direct/range {v3 .. v13}, Llk/t;-><init>(Landroid/content/Context;Lmk/a;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/sdk/source/RecentTaskDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lmi/e;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;)V

    return-object v0

    :pswitch_1f
    new-instance v0, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->q(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llk/a;

    invoke-static {v1}, Lgl/t;->b(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lgi/a;

    invoke-static {v1}, Lgl/t;->d0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lpi/k;

    invoke-direct {v0, v3, v2, v4, v1}, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;-><init>(Landroid/content/Context;Llk/a;Lgi/a;Lpi/k;)V

    return-object v0

    :pswitch_20
    new-instance v0, Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v2}, Lgl/q;->E(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-static {v2}, Lgl/q;->b(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-static {v2}, Lgl/q;->l(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-direct {v0, v1, v3, v4, v2}, Lcom/honeyspace/ui/common/model/HiddenEventOperator;-><init>(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/common/utils/CoverSyncHelper;)V

    return-object v0

    :pswitch_21
    new-instance v0, Lab/i;

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/honeyspace/sdk/HoneySystemSource;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v7

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v2}, Lgl/q;->E(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-static {v1}, Lgl/t;->h(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Lcom/honeyspace/sdk/source/BadgeDataSource;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v11

    invoke-static {v2}, Lgl/q;->b(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-static {v1}, Lgl/t;->p(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v13, v3

    check-cast v13, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-static {v2}, Lgl/q;->u(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v15

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v16

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v17, v3

    check-cast v17, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v2}, Lgl/q;->T0(Lgl/q;)Lcom/honeyspace/ui/common/model/StkOperator;

    move-result-object v18

    invoke-static {v2}, Lgl/q;->n0(Lgl/q;)Lcom/honeyspace/core/repository/j;

    move-result-object v19

    invoke-static {v1}, Lgl/t;->g(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v20, v1

    check-cast v20, Lcom/honeyspace/sdk/source/AppTimerDataSource;

    move-object v5, v0

    invoke-direct/range {v5 .. v20}, Lab/i;-><init>(Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/sdk/source/BadgeDataSource;Landroid/content/Context;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/ui/common/model/HiddenEventOperator;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/ui/common/model/StkOperator;Lcom/honeyspace/sdk/database/DataSanitizer;Lcom/honeyspace/sdk/source/AppTimerDataSource;)V

    return-object v0

    :pswitch_22
    new-instance v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    move-object/from16 v21, v0

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v22

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->R(Lgl/q;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v23

    invoke-static {v2}, Lgl/q;->o(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v24, v3

    check-cast v24, Lab/i;

    invoke-static {v2}, Lgl/q;->B(Lgl/q;)Ldagger/internal/DelegateFactory;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v25, v3

    check-cast v25, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v2}, Lgl/q;->p(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v26, v3

    check-cast v26, Lcom/honeyspace/ui/common/model/FolderStyle;

    invoke-static {v2}, Lgl/q;->x(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v27, v3

    check-cast v27, Lcom/honeyspace/sdk/HoneyActionController;

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v28, v3

    check-cast v28, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v1}, Lgl/t;->p(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v29, v3

    check-cast v29, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v30, v3

    check-cast v30, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v2}, Lgl/q;->M0(Lgl/q;)Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object v31

    invoke-static {v1}, Lgl/t;->f(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v32, v3

    check-cast v32, Lcom/honeyspace/sdk/BackgroundUtils;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v33, v3

    check-cast v33, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v34, v3

    check-cast v34, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v1}, Lgl/t;->j(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v35, v3

    check-cast v35, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-static {v2}, Lgl/q;->l(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v36, v3

    check-cast v36, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {v2}, Lgl/q;->i(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v37, v3

    check-cast v37, Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    invoke-static {v1}, Lgl/t;->k(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v38, v3

    check-cast v38, Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

    invoke-static {v2}, Lgl/q;->b(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v39, v3

    check-cast v39, Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v40

    invoke-static {v2}, Lgl/q;->T0(Lgl/q;)Lcom/honeyspace/ui/common/model/StkOperator;

    move-result-object v41

    invoke-static {v2}, Lgl/q;->m0(Lgl/q;)Lcom/honeyspace/ui/common/model/ChangeDialer;

    move-result-object v42

    invoke-static {v2}, Lgl/q;->j(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v43, v3

    check-cast v43, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-static {v1}, Lgl/t;->u(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v44, v3

    check-cast v44, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v45

    invoke-static {v2}, Lgl/q;->f(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v46, v2

    check-cast v46, Lcom/honeyspace/sdk/HoneySystemController;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v1

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v47

    invoke-direct/range {v21 .. v47}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lab/i;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/ui/common/model/FolderStyle;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/sdk/BackgroundUtils;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/ui/common/drag/ClipDataHelper;Lcom/honeyspace/sdk/source/ExternalMethodEventSource;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/ui/common/model/StkOperator;Lcom/honeyspace/ui/common/model/ChangeDialer;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/HoneySystemController;Lkotlinx/coroutines/CoroutineDispatcher;)V

    return-object v0

    :pswitch_23
    new-instance v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v5

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v6

    invoke-static {v1}, Lgl/t;->j(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v8

    invoke-static {v2}, Lgl/q;->R(Lgl/q;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v9

    move-object v1, v0

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    invoke-direct/range {v1 .. v8}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;-><init>(Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/source/PreferenceDataSource;)V

    return-object v0

    :pswitch_24
    new-instance v0, Lo9/c;

    invoke-direct {v0}, Lo9/c;-><init>()V

    return-object v0

    :pswitch_25
    new-instance v0, Ly9/b;

    invoke-direct {v0}, Ly9/b;-><init>()V

    return-object v0

    :pswitch_26
    new-instance v0, Lo9/m;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v1

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Lo9/m;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    return-object v0

    :pswitch_27
    new-instance v0, Lo9/h;

    invoke-direct {v0}, Lo9/h;-><init>()V

    return-object v0

    :pswitch_28
    new-instance v0, Lo9/n;

    invoke-static {v1}, Lgl/t;->a(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lf9/j;

    invoke-static {v1}, Lgl/t;->A(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf9/y;

    invoke-direct {v0, v2, v1}, Lo9/n;-><init>(Lf9/j;Lf9/y;)V

    return-object v0

    :pswitch_29
    new-instance v0, Lf9/f;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v2}, Lgl/q;->R(Lgl/q;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v5

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v6

    invoke-static {v2}, Lgl/q;->l(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {v1}, Lgl/t;->z(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lf9/s;

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lf9/f;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/common/utils/CoverSyncHelper;Lf9/s;)V

    return-object v0

    :pswitch_2a
    new-instance v0, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v10

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->Q0(Lgl/q;)Lo9/p;

    move-result-object v11

    invoke-static {v2}, Lgl/q;->l0(Lgl/q;)Ls9/i0;

    move-result-object v12

    invoke-static {v1}, Lgl/t;->Z(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lo9/q;

    new-instance v14, Lo9/f;

    invoke-direct {v14}, Lo9/f;-><init>()V

    invoke-static {v1}, Lgl/t;->E(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Lf9/f0;

    invoke-static {v1}, Lgl/t;->J(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v16, v1

    check-cast v16, Lf9/l0;

    move-object v9, v0

    invoke-direct/range {v9 .. v16}, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;-><init>(Landroid/content/Context;Lo9/p;Ls9/i0;Lo9/q;Lo9/f;Lf9/f0;Lf9/l0;)V

    return-object v0

    :pswitch_2b
    new-instance v0, Llj/m;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->b(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-static {v2}, Lgl/q;->E(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-static {v1}, Lgl/t;->Q(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lti/w;

    new-instance v7, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

    invoke-direct {v7}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;-><init>()V

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v2

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v8

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v2

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v9

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-object v1, v0

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    invoke-direct/range {v1 .. v9}, Llj/m;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lti/w;Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    return-object v0

    :pswitch_2c
    check-cast v2, Lgl/q;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v0

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v2}, Lgl/q;->e(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llj/a;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v5

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v1}, Lgl/t;->D(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    invoke-static {v0, v3, v4, v5, v1}, Lta/g;->j(Landroid/content/Context;Llj/a;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;)Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->u0(Lgl/q;Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;)V

    return-object v0

    :pswitch_2d
    new-instance v0, Lta/d;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v2

    invoke-static {v2}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v1}, Lgl/t;->b0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/log/SALogging;

    invoke-direct {v0, v2, v1}, Lta/d;-><init>(Landroid/content/Context;Lcom/honeyspace/common/log/SALogging;)V

    return-object v0

    :pswitch_2e
    check-cast v2, Lgl/q;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v0

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v2}, Lgl/q;->B(Lgl/q;)Ldagger/internal/DelegateFactory;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v0, v1, v3}, Lta/g;->d(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneySharedData;)Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->t0(Lgl/q;Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;)V

    return-object v0

    :pswitch_2f
    new-instance v0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v2}, Lgl/q;->E(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1}, Lgl/t;->L(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    invoke-direct {v0, v3, v4, v2, v1}, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;-><init>(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/OpenThemeDataSource;)V

    return-object v0

    :pswitch_30
    check-cast v2, Lgl/q;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v0

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v2}, Lgl/q;->k0(Lgl/q;)Ldj/y;

    move-result-object v4

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v1}, Lgl/t;->T(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lwi/a;

    invoke-static {v1}, Lgl/t;->t(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lgi/m;

    new-instance v8, Lgi/b;

    invoke-direct {v8}, Lgi/b;-><init>()V

    invoke-static {v1}, Lgl/t;->b(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lgi/a;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1}, Lgl/t;->G(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lli/a;

    invoke-static {v1}, Lgl/t;->d0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lpi/k;

    invoke-static {v2}, Lgl/q;->J0(Lgl/q;)Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object v13

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v15

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v16

    invoke-static {v1}, Lgl/t;->r(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    invoke-static/range {v3 .. v17}, Lta/g;->i(Landroid/content/Context;Ldj/y;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lwi/a;Lgi/m;Lgi/b;Lgi/a;Lcom/honeyspace/sdk/HoneySharedData;Lli/a;Lpi/k;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/common/utils/BroadcastDispatcher;)Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->s0(Lgl/q;Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;)V

    return-object v0

    :pswitch_31
    new-instance v0, Laj/n;

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v1}, Lgl/t;->D(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->b(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-static {v1}, Lgl/t;->h(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/sdk/source/BadgeDataSource;

    invoke-static {v1}, Lgl/t;->Q(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lti/w;

    invoke-static {v1}, Lgl/t;->S(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lui/b;

    new-instance v10, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

    invoke-direct {v10}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;-><init>()V

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v1

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v11

    move-object v3, v0

    invoke-direct/range {v3 .. v11}, Laj/n;-><init>(Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/sdk/source/BadgeDataSource;Lti/w;Lui/b;Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;Lkotlinx/coroutines/CoroutineDispatcher;)V

    return-object v0

    :pswitch_32
    new-instance v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-object v12, v0

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v13

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->R(Lgl/q;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v14

    invoke-static {v2}, Lgl/q;->d(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v15, v3

    check-cast v15, Laj/n;

    invoke-static {v2}, Lgl/q;->B(Lgl/q;)Ldagger/internal/DelegateFactory;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v16, v3

    check-cast v16, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v2}, Lgl/q;->p(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v17, v3

    check-cast v17, Lcom/honeyspace/ui/common/model/FolderStyle;

    invoke-static {v2}, Lgl/q;->M0(Lgl/q;)Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object v18

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v19, v3

    check-cast v19, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v1}, Lgl/t;->p(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v20, v3

    check-cast v20, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v21, v3

    check-cast v21, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v1}, Lgl/t;->f(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v22, v3

    check-cast v22, Lcom/honeyspace/sdk/BackgroundUtils;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v23, v3

    check-cast v23, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v24, v3

    check-cast v24, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v1}, Lgl/t;->G(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v25, v3

    check-cast v25, Lli/a;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v26, v3

    check-cast v26, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v27

    invoke-static {v1}, Lgl/t;->r(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v28, v3

    check-cast v28, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    invoke-static {v1}, Lgl/t;->j(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v29, v3

    check-cast v29, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-static {v2}, Lgl/q;->l(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v30, v3

    check-cast v30, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {v2}, Lgl/q;->i(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v31, v3

    check-cast v31, Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v32

    invoke-static {v2}, Lgl/q;->T0(Lgl/q;)Lcom/honeyspace/ui/common/model/StkOperator;

    move-result-object v33

    invoke-static {v2}, Lgl/q;->b(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v34, v3

    check-cast v34, Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-static {v2}, Lgl/q;->j(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v35, v3

    check-cast v35, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-static {v1}, Lgl/t;->u(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v36, v3

    check-cast v36, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-static {v2}, Lgl/q;->x(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v37, v3

    check-cast v37, Lcom/honeyspace/sdk/HoneyActionController;

    invoke-static {v2}, Lgl/q;->f(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v38, v3

    check-cast v38, Lcom/honeyspace/sdk/HoneySystemController;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v1

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v39

    invoke-static {v2}, Lgl/q;->m0(Lgl/q;)Lcom/honeyspace/ui/common/model/ChangeDialer;

    move-result-object v40

    invoke-direct/range {v12 .. v40}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/PreferenceDataSource;Laj/n;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/ui/common/model/FolderStyle;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/BackgroundUtils;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneySystemSource;Lli/a;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/ui/common/drag/ClipDataHelper;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/ui/common/model/StkOperator;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/sdk/HoneySystemController;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/ui/common/model/ChangeDialer;)V

    return-object v0

    :pswitch_33
    new-instance v0, Lcom/honeyspace/ui/common/model/StatusLoggingHelper;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/model/StatusLoggingHelper;-><init>(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    return-object v0

    :pswitch_34
    new-instance v0, Lcom/honeyspace/ui/common/model/ChangeMessage;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v1

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v3

    invoke-static {v2}, Lgl/q;->k(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    invoke-direct {v0, v1, v3, v2}, Lcom/honeyspace/ui/common/model/ChangeMessage;-><init>(Landroid/content/Context;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/ui/common/model/ContainerDataRetriever;)V

    return-object v0

    :pswitch_35
    new-instance v0, Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v2}, Lgl/q;->E(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-static {v2}, Lgl/q;->b(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-static {v2}, Lgl/q;->l(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-direct {v0, v1, v3, v4, v2}, Lcom/honeyspace/ui/common/model/HiddenEventOperator;-><init>(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/common/utils/CoverSyncHelper;)V

    return-object v0

    :pswitch_36
    check-cast v2, Lgl/q;

    invoke-static {}, Lcom/honeyspace/ui/common/model/AppItemCreator_Factory;->newInstance()Lcom/honeyspace/ui/common/model/AppItemCreator;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->p0(Lgl/q;Lcom/honeyspace/ui/common/model/AppItemCreator;)V

    return-object v0

    :pswitch_37
    new-instance v0, Lfa/q;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v4

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lcom/honeyspace/sdk/HoneySystemSource;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v1}, Lgl/t;->D(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    invoke-static {v2}, Lgl/q;->E(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-static {v2}, Lgl/q;->b(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v10

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v11

    invoke-static {v2}, Lgl/q;->t(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    invoke-static {v2}, Lgl/q;->l(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v13, v3

    check-cast v13, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {v1}, Lgl/t;->d(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;

    invoke-static {v2}, Lgl/q;->h(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v15, v3

    check-cast v15, Lcom/honeyspace/ui/common/model/ChangeMessage;

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v16

    invoke-static {v1}, Lgl/t;->g(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v17, v1

    check-cast v17, Lcom/honeyspace/sdk/source/AppTimerDataSource;

    move-object v3, v0

    invoke-direct/range {v3 .. v17}, Lfa/q;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/ui/common/model/AppItemCreator;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/ui/common/model/HiddenEventOperator;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;Lcom/honeyspace/ui/common/model/ChangeMessage;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/source/AppTimerDataSource;)V

    return-object v0

    :pswitch_38
    check-cast v2, Lgl/q;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v0

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v2}, Lgl/q;->c(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lia/a;

    invoke-static {v2}, Lgl/q;->I0(Lgl/q;)Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-result-object v5

    invoke-static {v2}, Lgl/q;->R(Lgl/q;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v6

    invoke-static {v1}, Lgl/t;->D(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v2}, Lgl/q;->B(Lgl/q;)Ldagger/internal/DelegateFactory;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v1}, Lgl/t;->d(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;

    invoke-static {v1}, Lgl/t;->j(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-static {v2}, Lgl/q;->E(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-static {v2}, Lgl/q;->l(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v15

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v2}, Lgl/q;->V(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Lcom/honeyspace/ui/common/model/StatusLoggingHelper;

    invoke-static {v1}, Lgl/t;->l(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v18, v0

    check-cast v18, Lcom/honeyspace/sdk/source/GamePackageSource;

    invoke-static {v2}, Lgl/q;->f(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v19, v0

    check-cast v19, Lcom/honeyspace/sdk/HoneySystemController;

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v20, v0

    check-cast v20, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static/range {v3 .. v20}, Lta/g;->c(Landroid/content/Context;Lia/a;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/ui/common/model/StatusLoggingHelper;Lcom/honeyspace/sdk/source/GamePackageSource;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/sdk/HoneySystemSource;)Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->r0(Lgl/q;Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V

    return-object v0

    :pswitch_39
    check-cast v2, Lgl/q;

    invoke-static {}, Lta/g;->b()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->q0(Lgl/q;Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;)V

    return-object v0

    :pswitch_3a
    new-instance v0, Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->o0(Lgl/q;)Lq7/i0;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/entity/HoneyViewModelFactory;-><init>(Ljava/util/Map;)V

    return-object v0

    :pswitch_3b
    new-instance v0, Lcom/honeyspace/ui/common/util/BadgeInfoUpdater;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-direct {v0, v2, v3, v1}, Lcom/honeyspace/ui/common/util/BadgeInfoUpdater;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Ljavax/inject/Provider;)V

    return-object v0

    :pswitch_3c
    new-instance v0, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v1

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/tips/TaskbarRecentTips;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_3d
    check-cast v2, Lgl/q;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v0

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/ui/common/tips/TaskbarTips_Factory;->newInstance(Landroid/content/Context;)Lcom/honeyspace/ui/common/tips/TaskbarTips;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->H0(Lgl/q;Lcom/honeyspace/ui/common/tips/TaskbarTips;)V

    return-object v0

    :pswitch_3e
    new-instance v0, Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v3

    invoke-static {v2}, Lgl/q;->l(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-direct {v0, v1, v3, v2}, Lcom/honeyspace/ui/common/model/ContainerDataRetriever;-><init>(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/common/utils/CoverSyncHelper;)V

    return-object v0

    :pswitch_3f
    new-instance v0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v2}, Lgl/q;->R(Lgl/q;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v6

    invoke-static {v2}, Lgl/q;->l(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {v1}, Lgl/t;->j(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-static {v2}, Lgl/q;->k(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    invoke-static {v2}, Lgl/q;->Z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lcom/honeyspace/common/utils/SupportedGridStyle;

    move-object v4, v0

    invoke-direct/range {v4 .. v10}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;-><init>(Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/ui/common/model/ContainerDataRetriever;Lcom/honeyspace/common/utils/SupportedGridStyle;)V

    return-object v0

    :pswitch_40
    check-cast v2, Lgl/q;

    invoke-static {v1}, Lgl/t;->R(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-static {v1}, Lgl/t;->u(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder_Factory;->newInstance(Landroid/content/Context;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;)Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->D0(Lgl/q;Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;)V

    return-object v0

    :pswitch_41
    new-instance v0, Lcom/honeyspace/common/utils/SupportedGridStyle;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->l(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {v1}, Lgl/t;->j(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-direct {v0, v3, v2, v1}, Lcom/honeyspace/common/utils/SupportedGridStyle;-><init>(Landroid/content/Context;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/DeviceStatusSource;)V

    return-object v0

    :pswitch_42
    new-instance v0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v2

    invoke-static {v2}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v1}, Lgl/t;->L(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    invoke-direct {v0, v2, v1}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/OpenThemeDataSource;)V

    return-object v0

    :pswitch_43
    new-instance v0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v2}, Lgl/q;->i0(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;)V

    return-object v0

    :pswitch_44
    new-instance v0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v5

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v7

    invoke-static {v1}, Lgl/t;->b0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Lcom/honeyspace/common/log/SALogging;

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1}, Lgl/t;->H(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lcom/honeyspace/sdk/NavigationModeSource;

    move-object v4, v0

    invoke-direct/range {v4 .. v11}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/NavigationModeSource;)V

    return-object v0

    :pswitch_45
    new-instance v0, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->g0(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    invoke-static {v1}, Lgl/t;->I(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-direct {v0, v3, v2, v1}, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/util/TaskbarUtil;Lcom/honeyspace/common/utils/NavigationSizeSource;)V

    return-object v0

    :pswitch_46
    new-instance v0, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v3

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1}, Lgl/t;->y(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/utils/DisplayHelper;

    invoke-direct {v0, v3, v4, v2, v1}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;-><init>(Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/DisplayHelper;)V

    return-object v0

    :pswitch_47
    new-instance v0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v2}, Lgl/q;->L(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v1}, Lgl/t;->j(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-static {v2}, Lgl/q;->f(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lcom/honeyspace/sdk/HoneySystemController;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v2}, Lgl/q;->j(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    move-object v5, v0

    invoke-direct/range {v5 .. v12}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;)V

    return-object v0

    :pswitch_48
    new-instance v0, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-direct {v0, v2, v1}, Lcom/honeyspace/ui/common/util/TaskbarUtil;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    return-object v0

    :pswitch_49
    new-instance v0, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v3

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v5

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1}, Lgl/t;->I(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-static {v2}, Lgl/q;->g0(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    move-object v3, v0

    invoke-direct/range {v3 .. v9}, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/common/utils/NavigationSizeSource;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V

    return-object v0

    :pswitch_4a
    check-cast v2, Lgl/q;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v0

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v5

    invoke-static {v2}, Lgl/q;->L(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    invoke-static {v2}, Lgl/q;->A(Lgl/q;)Ldagger/internal/DelegateFactory;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v1}, Lgl/t;->B(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {v2}, Lgl/q;->e0(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;

    invoke-static {v2}, Lgl/q;->h0(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v2}, Lgl/q;->j(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-static {v1}, Lgl/t;->s(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    invoke-static {v1}, Lgl/t;->N(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Lcom/honeyspace/sdk/source/OverviewEventSource;

    invoke-static {v2}, Lgl/q;->l(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v2}, Lgl/q;->f(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v18, v0

    check-cast v18, Lcom/honeyspace/sdk/HoneySystemController;

    invoke-static {v2}, Lgl/q;->f0(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v19, v0

    check-cast v19, Lcom/honeyspace/ui/common/tips/TaskbarStashTips;

    invoke-static {v2}, Lgl/q;->g0(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v20, v0

    check-cast v20, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    invoke-static {v1}, Lgl/t;->r(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v21, v0

    check-cast v21, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v22, v0

    check-cast v22, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v2}, Lgl/q;->F(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v23, v0

    check-cast v23, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;

    invoke-static/range {v3 .. v23}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl_Factory;->newInstance(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Lcom/honeyspace/sdk/HoneyFactory;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/common/utils/ClassicDexModeHelper;Lcom/honeyspace/sdk/source/OverviewEventSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/ui/common/tips/TaskbarStashTips;Lcom/honeyspace/ui/common/util/TaskbarUtil;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;)Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->G0(Lgl/q;Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;)V

    return-object v0

    :pswitch_4b
    new-instance v0, Ll8/h;

    invoke-direct {v0}, Ll8/h;-><init>()V

    return-object v0

    :pswitch_4c
    new-instance v0, Lcom/honeyspace/core/repository/t;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v5

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v1}, Lgl/t;->s(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    invoke-static {v1}, Lgl/t;->l(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/honeyspace/sdk/source/GamePackageSource;

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lcom/honeyspace/sdk/HoneySystemSource;

    move-object v1, v0

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    invoke-direct/range {v1 .. v9}, Lcom/honeyspace/core/repository/t;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/common/utils/ClassicDexModeHelper;Lcom/honeyspace/sdk/source/GamePackageSource;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/HoneySystemSource;)V

    return-object v0

    :pswitch_4d
    new-instance v0, Lcom/honeyspace/core/repository/r0;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v12

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v13, v3

    check-cast v13, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v2}, Lgl/q;->r(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Lcom/honeyspace/core/repository/t;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v1}, Lgl/t;->O(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Lcom/honeyspace/core/repository/q1;

    invoke-static {v1}, Lgl/t;->l(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Lcom/honeyspace/sdk/source/GamePackageSource;

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v18, v1

    check-cast v18, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-object v11, v0

    invoke-direct/range {v11 .. v18}, Lcom/honeyspace/core/repository/r0;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/core/repository/t;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/core/repository/q1;Lcom/honeyspace/sdk/source/GamePackageSource;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    return-object v0

    :pswitch_4e
    new-instance v0, Lcom/honeyspace/ui/common/SPayHandler;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v1

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    invoke-static {v2}, Lgl/q;->B(Lgl/q;)Ldagger/internal/DelegateFactory;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/honeyspace/ui/common/SPayHandler;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    return-object v0

    :pswitch_4f
    check-cast v2, Lgl/q;

    invoke-static {}, Lta/g;->a()Lcom/honeyspace/core/repository/k0;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->A0(Lgl/q;Lcom/honeyspace/core/repository/k0;)V

    return-object v0

    :pswitch_50
    new-instance v0, Lh8/c;

    invoke-direct {v0}, Lh8/c;-><init>()V

    return-object v0

    :pswitch_51
    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->m(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/parser/DataParser;

    invoke-static {v2}, Lgl/q;->S0(Lgl/q;)Lcom/honeyspace/ui/common/model/SpaceDataInjector;

    move-result-object v1

    invoke-static {v2}, Lgl/q;->g(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/database/SpaceDataExtractor;

    invoke-static {v2}, Lgl/q;->s(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;

    invoke-static {v2}, Lgl/q;->y(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v5

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    invoke-static {v0, v1, v3, v4, v5}, Lta/g;->n(Lcom/honeyspace/ui/common/parser/DataParser;Lcom/honeyspace/ui/common/model/SpaceDataInjector;Lcom/honeyspace/sdk/database/SpaceDataExtractor;Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;)Lxf/p;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->C0(Lgl/q;Lxf/p;)V

    return-object v0

    :pswitch_52
    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->m(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/parser/DataParser;

    invoke-static {v2}, Lgl/q;->S0(Lgl/q;)Lcom/honeyspace/ui/common/model/SpaceDataInjector;

    move-result-object v1

    invoke-static {v2}, Lgl/q;->g(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/database/SpaceDataExtractor;

    invoke-static {v2}, Lgl/q;->s(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;

    invoke-static {v2}, Lgl/q;->y(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v5

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    invoke-static {v0, v1, v3, v4, v5}, Lta/g;->m(Lcom/honeyspace/ui/common/parser/DataParser;Lcom/honeyspace/ui/common/model/SpaceDataInjector;Lcom/honeyspace/sdk/database/SpaceDataExtractor;Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;)Lwf/f;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->z0(Lgl/q;Lwf/f;)V

    return-object v0

    :pswitch_53
    new-instance v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    invoke-static {v1}, Lgl/t;->R(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Landroid/content/Context;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v2}, Lgl/q;->U0(Lgl/q;)Ls8/t;

    move-result-object v6

    invoke-static {v2}, Lgl/q;->R(Lgl/q;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v7

    invoke-static {v2}, Lgl/q;->l(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {v1}, Lgl/t;->j(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lcom/honeyspace/sdk/HoneySystemSource;

    move-object v3, v0

    invoke-direct/range {v3 .. v10}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/transition/WidgetInteraction;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/sdk/HoneySystemSource;)V

    return-object v0

    :pswitch_54
    new-instance v0, Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v2

    invoke-static {v2}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-direct {v0, v2, v1}, Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemSource;)V

    return-object v0

    :pswitch_55
    new-instance v0, Lcom/honeyspace/core/repository/r2;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v3

    invoke-static {v2}, Lgl/q;->M(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/data/db/SpaceDB;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v1}, Lgl/t;->v(Lgl/t;)Lcom/honeyspace/common/di/CoroutineModule;

    move-result-object v1

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    invoke-direct {v0, v3, v4, v2, v1}, Lcom/honeyspace/core/repository/r2;-><init>(Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/data/db/SpaceDB;Lcom/honeyspace/sdk/database/HoneyDataSource;Lkotlinx/coroutines/CoroutineDispatcher;)V

    return-object v0

    :pswitch_56
    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->m(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/parser/DataParser;

    invoke-static {v2}, Lgl/q;->S0(Lgl/q;)Lcom/honeyspace/ui/common/model/SpaceDataInjector;

    move-result-object v1

    invoke-static {v2}, Lgl/q;->g(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/database/SpaceDataExtractor;

    invoke-static {v2}, Lgl/q;->s(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;

    invoke-static {v2}, Lgl/q;->y(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v5

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    invoke-static {v0, v1, v3, v4, v5}, Lta/g;->l(Lcom/honeyspace/ui/common/parser/DataParser;Lcom/honeyspace/ui/common/model/SpaceDataInjector;Lcom/honeyspace/sdk/database/SpaceDataExtractor;Lcom/honeyspace/ui/common/dump/GoogleApprovalDump;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;)Lvf/f;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->w0(Lgl/q;Lvf/f;)V

    return-object v0

    :pswitch_57
    new-instance v0, Lcom/honeyspace/ui/common/model/FolderStyle;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v1

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/model/FolderStyle;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_58
    new-instance v0, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;-><init>()V

    return-object v0

    :pswitch_59
    new-instance v0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v1}, Lgl/t;->p(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v4

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v2}, Lgl/q;->J(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;

    invoke-direct {v0, v3, v1, v4, v2}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/ui/common/drag/PinItemRequestHolder;)V

    return-object v0

    :pswitch_5a
    check-cast v2, Lgl/q;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v0

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1}, Lgl/t;->p(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v2}, Lgl/q;->z(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1}, Lgl/t;->b0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v0

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/common/log/SALogging;

    invoke-static/range {v3 .. v9}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl_Factory;->newInstance(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/database/HoneyDataSource;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/log/SALogging;)Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;

    move-result-object v0

    invoke-static {v2, v0}, Lgl/q;->v0(Lgl/q;Lcom/honeyspace/ui/common/quickoption/DeepShortcutImpl;)V

    return-object v0

    :pswitch_5b
    new-instance v0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {v1}, Lgl/t;->x(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v2}, Lgl/q;->B(Lgl/q;)Ldagger/internal/DelegateFactory;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v1}, Lgl/t;->m(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-static {v1}, Lgl/t;->f(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Lcom/honeyspace/sdk/BackgroundUtils;

    invoke-static {v1}, Lgl/t;->p(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-static {v2}, Lgl/q;->n(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Lcom/honeyspace/sdk/quickoption/DeepShortcut;

    invoke-static {v1}, Lgl/t;->K(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Lcom/honeyspace/ui/common/quickoption/NotificationManager;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v2

    invoke-static {v2}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v13

    invoke-static {v1}, Lgl/t;->u(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-static {v1}, Lgl/t;->b0(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v15, v1

    check-cast v15, Lcom/honeyspace/common/log/SALogging;

    move-object v3, v0

    invoke-direct/range {v3 .. v15}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;-><init>(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/BackgroundUtils;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/quickoption/DeepShortcut;Lcom/honeyspace/ui/common/quickoption/NotificationManager;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/common/log/SALogging;)V

    return-object v0

    :pswitch_5c
    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->D(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceCoroutineModule;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/common/di/HoneySpaceCoroutineModule_ProvideInflateDispatcherFactory;->provideInflateDispatcher(Lcom/honeyspace/common/di/HoneySpaceCoroutineModule;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object v0

    return-object v0

    :pswitch_5d
    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->D(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceCoroutineModule;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/common/di/HoneySpaceCoroutineModule_ProvideHoneySpaceSingleDispatcherFactory;->provideHoneySpaceSingleDispatcher(Lcom/honeyspace/common/di/HoneySpaceCoroutineModule;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object v0

    return-object v0

    :pswitch_5e
    new-instance v0, Ll8/a;

    invoke-direct {v0}, Ll8/a;-><init>()V

    return-object v0

    :pswitch_5f
    new-instance v0, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;-><init>()V

    return-object v0

    :pswitch_60
    new-instance v0, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {v1}, Lgl/t;->u(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-static {v1}, Lgl/t;->j(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-direct {v0, v2, v1}, Lcom/honeyspace/common/utils/CoverSyncHelper;-><init>(Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;)V

    return-object v0

    :pswitch_61
    new-instance v0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v3

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v4

    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->K(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v3

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v2}, Lgl/q;->C(Lgl/q;)Ljavax/inject/Provider;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1}, Lgl/t;->n(Lgl/t;)Ldagger/internal/DelegateFactory;

    move-result-object v2

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v1}, Lgl/t;->r(Lgl/t;)Ljavax/inject/Provider;

    move-result-object v1

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/common/utils/BroadcastDispatcher;)V

    return-object v0

    :pswitch_62
    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->D(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceCoroutineModule;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/common/di/HoneySpaceCoroutineModule_ProvideDBDispatcherFactory;->provideDBDispatcher(Lcom/honeyspace/common/di/HoneySpaceCoroutineModule;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object v0

    return-object v0

    :pswitch_63
    check-cast v2, Lgl/q;

    invoke-static {v2}, Lgl/q;->T(Lgl/q;)Loc/a;

    move-result-object v0

    invoke-static {v1}, Lgl/t;->c(Lgl/t;)Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    move-result-object v1

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v2}, Lgl/q;->Q(Lgl/q;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lta/g;->o(Loc/a;Landroid/content/Context;Lcom/honeyspace/common/di/HoneySpaceInfo;)Lcom/honeyspace/data/db/SpaceDB;

    move-result-object v0

    return-object v0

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

.method public final b()Ljava/lang/Object;
    .locals 40

    move-object/from16 v0, p0

    iget-object v1, v0, Lgl/j;->b:Lgl/t;

    iget-object v2, v0, Lgl/j;->d:Ldagger/hilt/internal/GeneratedComponent;

    iget v0, v0, Lgl/j;->c:I

    packed-switch v0, :pswitch_data_0

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(I)V

    throw v1

    :pswitch_0
    new-instance v0, Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    iget-object v3, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v4

    check-cast v2, Lgl/q;

    iget-object v3, v2, Lgl/q;->H0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, v1, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v6

    iget-object v1, v2, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v1, v2, Lgl/q;->o3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/honeyspace/ui/common/util/VibratorUtil;

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/util/VibratorUtil;)V

    return-object v0

    :pswitch_1
    new-instance v0, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;-><init>()V

    return-object v0

    :pswitch_2
    new-instance v0, Ltd/a;

    invoke-direct {v0}, Ltd/a;-><init>()V

    return-object v0

    :pswitch_3
    new-instance v0, Lxd/f1;

    iget-object v1, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    check-cast v2, Lgl/q;

    iget-object v1, v2, Lgl/q;->D1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iget-object v1, v2, Lgl/q;->E1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    iget-object v1, v2, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v1, v2, Lgl/q;->B1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    move-object v1, v0

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    invoke-direct/range {v1 .. v6}, Lxd/f1;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V

    return-object v0

    :pswitch_4
    new-instance v0, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;

    iget-object v3, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    check-cast v2, Lgl/q;

    iget-object v2, v2, Lgl/q;->H0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, v1, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    invoke-direct {v0, v3, v2, v1}, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V

    return-object v0

    :pswitch_5
    new-instance v0, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;

    check-cast v2, Lgl/q;

    iget-object v1, v2, Lgl/q;->D1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;-><init>(Lcom/honeyspace/ui/common/dex/CombinedDexInfo;)V

    return-object v0

    :pswitch_6
    new-instance v0, Lcom/honeyspace/ui/common/LocatedAppBouncing;

    iget-object v1, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/LocatedAppBouncing;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_7
    new-instance v0, Lcom/honeyspace/ui/common/folderlock/LockOperator;

    iget-object v1, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    check-cast v2, Lgl/q;

    iget-object v2, v2, Lgl/q;->H0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/folderlock/LockOperator;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V

    return-object v0

    :pswitch_8
    new-instance v0, Lcom/honeyspace/ui/common/util/AudioManagerUtil;

    iget-object v1, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/util/AudioManagerUtil;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_9
    new-instance v0, Lcom/honeyspace/ui/common/util/VibratorUtil;

    iget-object v3, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    iget-object v1, v1, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    check-cast v2, Lgl/q;

    iget-object v2, v2, Lgl/q;->n3:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/util/AudioManagerUtil;

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/ui/common/util/VibratorUtil;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/ui/common/util/AudioManagerUtil;)V

    return-object v0

    :pswitch_a
    check-cast v2, Lgl/q;

    iget-object v0, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v4

    iget-object v0, v2, Lgl/q;->e3:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Llf/a0;

    iget-object v0, v1, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v0, v2, Lgl/q;->g3:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lmf/b;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v9, Lcom/honeyspace/ui/common/model/PackageEventOperator;

    move-object v8, v9

    iget-object v0, v2, Lgl/q;->f:Lgl/t;

    iget-object v3, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v10

    iget-object v3, v0, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v3, v2, Lgl/q;->z1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    iget-object v3, v0, Lgl/t;->O0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v13, v3

    check-cast v13, Lcom/honeyspace/sdk/source/BadgeDataSource;

    iget-object v3, v0, Lgl/t;->G1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iget-object v3, v0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v15

    move-object/from16 p0, v4

    iget-object v4, v2, Lgl/q;->H0:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v16, v4

    check-cast v16, Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, v0, Lgl/t;->D:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v17, v4

    check-cast v17, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v18

    iget-object v0, v0, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v19, v0

    check-cast v19, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v0, v2, Lgl/q;->W0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v20, v0

    check-cast v20, Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object v0, v2, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-object/from16 v21, v0

    invoke-direct/range {v9 .. v21}, Lcom/honeyspace/ui/common/model/PackageEventOperator;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/sdk/source/BadgeDataSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v0, v1, Lgl/t;->A:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iget-object v0, v1, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v10

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v11

    iget-object v3, v2, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v13, v2, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object v3, v2, Lgl/q;->L1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    iget-object v15, v2, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object v3, v1, Lgl/t;->x:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v16, v3

    check-cast v16, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object v3, v1, Lgl/t;->P0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v17, v3

    check-cast v17, Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    iget-object v3, v2, Lgl/q;->W0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v18, v3

    check-cast v18, Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object v3, v2, Lgl/q;->n1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v19, v3

    check-cast v19, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    iget-object v3, v1, Lgl/t;->B1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v20, v3

    check-cast v20, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    iget-object v3, v1, Lgl/t;->W:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v21, v3

    check-cast v21, Lcom/honeyspace/sdk/database/PostPositionDataSource;

    iget-object v3, v1, Lgl/t;->D:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v22, v3

    check-cast v22, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v3, v2, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v23, v3

    check-cast v23, Lcom/honeyspace/sdk/HoneyScreenManager;

    iget-object v3, v1, Lgl/t;->X:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v24, v3

    check-cast v24, Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

    iget-object v3, v1, Lgl/t;->N0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v25, v3

    check-cast v25, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    iget-object v3, v2, Lgl/q;->S1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v26, v3

    check-cast v26, Lcom/honeyspace/ui/common/model/AppItemCreator;

    iget-object v3, v1, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v27, v3

    check-cast v27, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object v3, v2, Lgl/q;->N1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v28, v3

    check-cast v28, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    iget-object v3, v2, Lgl/q;->z1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v29, v3

    check-cast v29, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    iget-object v3, v2, Lgl/q;->Y0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v30, v3

    check-cast v30, Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object v3, v2, Lgl/q;->R0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v31, v3

    check-cast v31, Lcom/honeyspace/sdk/HoneySystemController;

    iget-object v3, v1, Lgl/t;->J1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v32, v3

    check-cast v32, Lcom/honeyspace/sdk/source/InstallSessionSource;

    invoke-static {v2}, Lgl/q;->T0(Lgl/q;)Lcom/honeyspace/ui/common/model/StkOperator;

    move-result-object v33

    iget-object v3, v2, Lgl/q;->M1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v34, v3

    check-cast v34, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iget-object v3, v1, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v35, v3

    check-cast v35, Lcom/honeyspace/common/log/SALogging;

    invoke-static {v2}, Lgl/q;->m0(Lgl/q;)Lcom/honeyspace/ui/common/model/ChangeDialer;

    move-result-object v36

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v37

    iget-object v0, v1, Lgl/t;->F1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v38, v0

    check-cast v38, Lcom/honeyspace/sdk/source/GamePackageSource;

    iget-object v0, v1, Lgl/t;->G1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v39, v0

    check-cast v39, Lcom/honeyspace/sdk/source/AppTimerDataSource;

    new-instance v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-object v3, v0

    move-object/from16 v4, p0

    invoke-direct/range {v3 .. v39}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;-><init>(Landroid/content/Context;Llf/a0;Lcom/honeyspace/sdk/HoneySystemSource;Lmf/b;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/ui/common/model/ContainerDataRetriever;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lcom/honeyspace/sdk/database/PostPositionDataSource;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/source/ExternalMethodEventSource;Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/sdk/source/InstallSessionSource;Lcom/honeyspace/ui/common/model/StkOperator;Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/ui/common/model/ChangeDialer;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/GamePackageSource;Lcom/honeyspace/sdk/source/AppTimerDataSource;)V

    iget-object v1, v2, Lgl/q;->f:Lgl/t;

    iget-object v1, v1, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v1, v2, Lgl/q;->j1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/model/FolderStyle;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->folderStyle:Lcom/honeyspace/ui/common/model/FolderStyle;

    iget-object v1, v2, Lgl/q;->x1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/SPayHandler;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->payHandler:Lcom/honeyspace/ui/common/SPayHandler;

    iget-object v1, v2, Lgl/q;->g1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->clipDataHelper:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    iget-object v1, v2, Lgl/q;->h3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lpf/k;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->saLoggingHelper:Lpf/k;

    return-object v0

    :pswitch_b
    new-instance v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSpaceSharedViewModel;

    invoke-direct {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSpaceSharedViewModel;-><init>()V

    return-object v0

    :pswitch_c
    new-instance v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSharedViewModel;

    iget-object v1, v1, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSharedViewModel;-><init>(Lcom/honeyspace/sdk/source/DeviceStatusSource;)V

    return-object v0

    :pswitch_d
    new-instance v0, Lpf/k;

    iget-object v3, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    check-cast v2, Lgl/q;

    iget-object v4, v2, Lgl/q;->H0:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    iget-object v5, v1, Lgl/t;->x:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object v6, v1, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object v7, v2, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object v1, v1, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/honeyspace/common/log/SALogging;

    iget-object v1, v2, Lgl/q;->W1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/honeyspace/ui/common/model/StatusLoggingHelper;

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Lpf/k;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/ui/common/model/StatusLoggingHelper;)V

    return-object v0

    :pswitch_e
    new-instance v0, Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    check-cast v2, Lgl/q;

    iget-object v1, v2, Lgl/q;->W0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object v3, v2, Lgl/q;->z1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    iget-object v4, v2, Lgl/q;->S1:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/model/AppItemCreator;

    iget-object v2, v2, Lgl/q;->Y0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-direct {v0, v1, v3, v4, v2}, Lcom/honeyspace/ui/common/model/HiddenEventOperator;-><init>(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/ui/common/model/AppItemCreator;Lcom/honeyspace/common/utils/CoverSyncHelper;)V

    return-object v0

    :pswitch_f
    new-instance v0, Llf/a0;

    iget-object v3, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    check-cast v2, Lgl/q;

    iget-object v2, v2, Lgl/q;->W0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object v4, v1, Lgl/t;->P0:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    iget-object v1, v1, Lgl/t;->o2:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-direct {v0, v3, v2, v4, v1}, Llf/a0;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)V

    return-object v0

    :pswitch_10
    new-instance v0, Ljf/q;

    move-object v5, v0

    check-cast v2, Lgl/q;

    iget-object v6, v2, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object v3, v2, Lgl/q;->e3:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Llf/a0;

    iget-object v3, v1, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v3, v2, Lgl/q;->W0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object v3, v1, Lgl/t;->P0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    iget-object v3, v2, Lgl/q;->z1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    iget-object v3, v2, Lgl/q;->S1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Lcom/honeyspace/ui/common/model/AppItemCreator;

    iget-object v3, v1, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v13

    iget-object v4, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v4}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v14

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v15

    iget-object v3, v2, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-object/from16 v16, v3

    iget-object v3, v1, Lgl/t;->D:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v17, v3

    check-cast v17, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v3, v2, Lgl/q;->L1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v18, v3

    check-cast v18, Lcom/honeyspace/ui/common/model/ContainerDataRetriever;

    iget-object v3, v2, Lgl/q;->n1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v19, v3

    check-cast v19, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    invoke-virtual {v2}, Lgl/q;->W0()Lcom/honeyspace/core/repository/j;

    move-result-object v20

    iget-object v3, v1, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v21, v3

    check-cast v21, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object v3, v1, Lgl/t;->W:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v22, v3

    check-cast v22, Lcom/honeyspace/sdk/database/PostPositionDataSource;

    iget-object v3, v1, Lgl/t;->B1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v23, v3

    check-cast v23, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    iget-object v3, v2, Lgl/q;->f3:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v24, v3

    check-cast v24, Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    iget-object v3, v2, Lgl/q;->Y0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v25, v3

    check-cast v25, Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object v3, v2, Lgl/q;->U1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v26, v3

    check-cast v26, Lcom/honeyspace/ui/common/model/ChangeMessage;

    invoke-static {v2}, Lgl/q;->T0(Lgl/q;)Lcom/honeyspace/ui/common/model/StkOperator;

    move-result-object v27

    iget-object v3, v1, Lgl/t;->G1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v28, v3

    check-cast v28, Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iget-object v1, v1, Lgl/t;->A0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v29, v1

    check-cast v29, Lcom/honeyspace/ui/common/InstallSessionHelper;

    iget-object v1, v2, Lgl/q;->H0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v30, v1

    check-cast v30, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct/range {v5 .. v30}, Ljf/q;-><init>(Lcom/honeyspace/common/di/HoneySpaceInfo;Llf/a0;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/ui/common/model/AppItemCreator;Lkotlinx/coroutines/CoroutineDispatcher;Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/ui/common/model/ContainerDataRetriever;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;Lcom/honeyspace/sdk/database/DataSanitizer;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/sdk/database/PostPositionDataSource;Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lcom/honeyspace/ui/common/model/HiddenEventOperator;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/ui/common/model/ChangeMessage;Lcom/honeyspace/ui/common/model/StkOperator;Lcom/honeyspace/sdk/source/AppTimerDataSource;Lcom/honeyspace/ui/common/InstallSessionHelper;Lkotlinx/coroutines/CoroutineScope;)V

    return-object v0

    :pswitch_11
    check-cast v2, Lgl/q;

    iget-object v0, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v4

    iget-object v0, v2, Lgl/q;->g3:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lmf/b;

    iget-object v6, v2, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object v0, v2, Lgl/q;->Y0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object v0, v1, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object v0, v2, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/sdk/HoneyScreenManager;

    new-instance v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    move-object v3, v0

    invoke-direct/range {v3 .. v9}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;-><init>(Landroid/content/Context;Lmf/b;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v1, v2, Lgl/q;->x1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/SPayHandler;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->payHandler:Lcom/honeyspace/ui/common/SPayHandler;

    iget-object v1, v2, Lgl/q;->h3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lpf/k;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->saLoggingHelper:Lpf/k;

    return-object v0

    :pswitch_12
    check-cast v2, Lgl/q;

    iget-object v0, v1, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v0, v2, Lgl/q;->W0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object v0, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v6

    iget-object v0, v2, Lgl/q;->H0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, v1, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v8

    iget-object v9, v2, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object v10, v2, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v1}, Lgl/t;->widgetProviderUtils()Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;

    move-result-object v11

    new-instance v0, Ldf/f;

    move-object v3, v0

    invoke-direct/range {v3 .. v11}, Ldf/f;-><init>(Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/database/HoneyDataSource;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    invoke-direct {v1}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;-><init>()V

    iput-object v1, v0, Ldf/f;->oneUiSpanSupporter:Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    return-object v0

    :pswitch_13
    new-instance v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    iget-object v3, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    check-cast v2, Lgl/q;

    iget-object v4, v2, Lgl/q;->c3:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lff/e;

    iget-object v5, v2, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/HoneyScreenManager;

    iget-object v6, v1, Lgl/t;->z:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    iget-object v7, v2, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v7}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v8, v2, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object v1, v1, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;-><init>(Landroid/content/Context;Lff/e;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/source/OpenThemeDataSource;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/source/DeviceStatusSource;)V

    return-object v0

    :pswitch_14
    new-instance v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;

    invoke-direct {v0}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListSpaceViewModel;-><init>()V

    return-object v0

    :pswitch_15
    new-instance v0, Lcom/honeyspace/ui/common/widget/BadgeIconProviderUtils;

    iget-object v1, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/widget/BadgeIconProviderUtils;-><init>(Landroid/content/Context;)V

    return-object v0

    :pswitch_16
    new-instance v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    iget-object v1, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    check-cast v2, Lgl/q;

    iget-object v4, v2, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object v1, v2, Lgl/q;->M1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    new-instance v6, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    invoke-direct {v6}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;-><init>()V

    iget-object v1, v2, Lgl/q;->Y0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object v1, v2, Lgl/q;->Z2:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/honeyspace/ui/common/widget/BadgeIconProviderUtils;

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/ui/common/widget/BadgeIconProviderUtils;)V

    return-object v0

    :pswitch_17
    check-cast v2, Lgl/q;

    iget-object v0, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v4

    iget-object v0, v2, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v0, v1, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v0, v2, Lgl/q;->D1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iget-object v0, v2, Lgl/q;->H1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    iget-object v0, v1, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/common/log/SALogging;

    iget-object v0, v1, Lgl/t;->A:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iget-object v0, v2, Lgl/q;->B1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    iget-object v12, v2, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    new-instance v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-object v3, v0

    invoke-direct/range {v3 .. v12}, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/common/ui/taskbar/TaskbarController;Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/ui/common/util/TaskbarUtil;Lcom/honeyspace/sdk/source/PreferenceDataSource;)V

    iget-object v1, v2, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->honeySpaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object v1, v2, Lgl/q;->R0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneySystemController;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->honeySystemController:Lcom/honeyspace/sdk/HoneySystemController;

    return-object v0

    :pswitch_18
    new-instance v0, Lce/j;

    iget-object v2, v1, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v2}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, v1, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    iget-object v4, v1, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v1, v1, Lgl/t;->K0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-direct {v0, v2, v3, v4, v1}, Lce/j;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0xc8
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
    .locals 30

    move-object/from16 v0, p0

    iget v1, v0, Lgl/j;->a:I

    iget-object v2, v0, Lgl/j;->d:Ldagger/hilt/internal/GeneratedComponent;

    iget-object v3, v0, Lgl/j;->b:Lgl/t;

    iget v4, v0, Lgl/j;->c:I

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    div-int/lit8 v1, v4, 0x64

    if-eqz v1, :cond_2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    invoke-virtual/range {p0 .. p0}, Lgl/j;->b()Ljava/lang/Object;

    move-result-object v0

    goto/16 :goto_1

    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, v4}, Ljava/lang/AssertionError;-><init>(I)V

    throw v0

    :cond_1
    invoke-virtual/range {p0 .. p0}, Lgl/j;->a()Ljava/lang/Object;

    move-result-object v0

    goto/16 :goto_1

    :cond_2
    packed-switch v4, :pswitch_data_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, v4}, Ljava/lang/AssertionError;-><init>(I)V

    throw v0

    :pswitch_1
    new-instance v0, Lv8/i;

    check-cast v2, Lgl/q;

    iget-object v1, v2, Lgl/q;->T0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/data/db/SpaceDB;

    iget-object v4, v2, Lgl/q;->H0:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v2, Lgl/q;->U0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    iget-object v3, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v3}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v3

    invoke-direct {v0, v1, v4, v2, v3}, Lv8/i;-><init>(Lcom/honeyspace/data/db/SpaceDB;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Landroid/content/Context;)V

    goto/16 :goto_1

    :pswitch_2
    new-instance v0, Lcom/honeyspace/core/repository/i0;

    check-cast v2, Lgl/q;

    iget-object v1, v2, Lgl/q;->V0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv8/i;

    invoke-direct {v0, v1}, Lcom/honeyspace/core/repository/i0;-><init>(Lv8/i;)V

    goto/16 :goto_1

    :pswitch_3
    new-instance v0, Lcom/honeyspace/ui/common/parser/DataParser;

    move-object v4, v0

    iget-object v1, v3, Lgl/t;->z1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/content/Context;

    check-cast v2, Lgl/q;

    iget-object v1, v2, Lgl/q;->W0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object v7, v2, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object v1, v3, Lgl/t;->x:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object v1, v3, Lgl/t;->W:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/honeyspace/sdk/database/PostPositionDataSource;

    iget-object v1, v2, Lgl/q;->X0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    invoke-virtual {v2}, Lgl/q;->V0()Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;

    move-result-object v11

    iget-object v1, v3, Lgl/t;->A0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lcom/honeyspace/ui/common/InstallSessionHelper;

    new-instance v1, Lcom/honeyspace/common/omc/OMCLayout;

    move-object v13, v1

    invoke-direct {v1}, Lcom/honeyspace/common/omc/OMCLayout;-><init>()V

    new-instance v1, Lcom/honeyspace/ui/common/pai/PAILayout;

    move-object v14, v1

    invoke-direct {v1}, Lcom/honeyspace/ui/common/pai/PAILayout;-><init>()V

    new-instance v1, Lcom/honeyspace/common/omc/OMCConfigOperator;

    move-object v15, v1

    invoke-direct {v1}, Lcom/honeyspace/common/omc/OMCConfigOperator;-><init>()V

    iget-object v1, v3, Lgl/t;->A1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v16, v1

    check-cast v16, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;

    iget-object v1, v3, Lgl/t;->B1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v17, v1

    check-cast v17, Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;

    iget-object v1, v3, Lgl/t;->C1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v18, v1

    check-cast v18, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;

    iget-object v1, v3, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v19, v1

    check-cast v19, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v1, v2, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-object/from16 v20, v1

    iget-object v1, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v21

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v22

    iget-object v1, v2, Lgl/q;->U0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v23, v1

    check-cast v23, Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    iget-object v1, v3, Lgl/t;->A:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v24, v1

    check-cast v24, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iget-object v1, v2, Lgl/q;->H0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v25, v1

    check-cast v25, Lkotlinx/coroutines/CoroutineScope;

    invoke-virtual {v2}, Lgl/q;->W0()Lcom/honeyspace/core/repository/j;

    move-result-object v26

    iget-object v1, v3, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v27, v1

    check-cast v27, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object v1, v2, Lgl/q;->Y0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v28, v1

    check-cast v28, Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object v1, v2, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v29, v1

    check-cast v29, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-direct/range {v4 .. v29}, Lcom/honeyspace/ui/common/parser/DataParser;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/database/PostPositionDataSource;Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;Lcom/honeyspace/ui/common/InstallSessionHelper;Lcom/honeyspace/common/omc/OMCLayout;Lcom/honeyspace/ui/common/pai/PAILayout;Lcom/honeyspace/common/omc/OMCConfigOperator;Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;Lcom/honeyspace/common/postposition/WorkspacePostPositionOperator;Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/database/DataSanitizer;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/HoneySharedData;)V

    goto/16 :goto_1

    :pswitch_4
    check-cast v2, Lgl/q;

    iget-object v0, v2, Lgl/q;->Z0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/parser/DataParser;

    new-instance v1, Luf/e;

    invoke-direct {v1, v0}, Luf/e;-><init>(Lcom/honeyspace/ui/common/parser/DataParser;)V

    iget-object v0, v2, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {v1, v0}, Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/ViewModelOwnerHoneySpace;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v0, v2, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {v1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v0, v2, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v0, v2, Lgl/q;->c1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyActionController;

    invoke-static {v1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneyActionController(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneyActionController;)V

    iget-object v0, v2, Lgl/q;->R0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneySystemController;

    invoke-static {v1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneySystemController(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneySystemController;)V

    iget-object v0, v2, Lgl/q;->X0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    invoke-static {v1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectOmcOperator(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;)V

    invoke-virtual {v2}, Lgl/q;->V0()Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectAutoInstallsLayout(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;)V

    iget-object v0, v2, Lgl/q;->R0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneySystemController;

    invoke-static {v1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectSystemController(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneySystemController;)V

    iget-object v0, v2, Lgl/q;->H0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneySpaceScope(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v0, v2, Lgl/q;->d1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    invoke-static {v1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneySpaceSingleDispatcher(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;)V

    iget-object v0, v2, Lgl/q;->e1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    invoke-static {v1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectInflateDispatcher(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;)V

    iget-object v0, v2, Lgl/q;->U0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    invoke-static {v1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectDbDispatcher(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;)V

    iget-object v0, v2, Lgl/q;->f:Lgl/t;

    iget-object v3, v0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectMainDispatcher(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lkotlinx/coroutines/CoroutineDispatcher;)V

    iget-object v3, v0, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v1, v3}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneySystemSource(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneySystemSource;)V

    iget-object v3, v2, Lgl/q;->i1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-static {v1, v3}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectQuickOptionUtil(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;)V

    iget-object v3, v0, Lgl/t;->f0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/common/boost/DvfsManager;

    invoke-static {v1, v3}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectDvfsManager(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/common/boost/DvfsManager;)V

    invoke-virtual {v2}, Lgl/q;->X0()Lcom/honeyspace/ui/common/bnr/RestoredAppLauncher;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectRestoredAppLauncher(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/ui/common/bnr/RestoredAppLauncher;)V

    iget-object v3, v2, Lgl/q;->j1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/model/FolderStyle;

    invoke-static {v1, v3}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectFolderStyle(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/ui/common/model/FolderStyle;)V

    iget-object v3, v0, Lgl/t;->D:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-static {v1, v3}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectShortcutDataSource(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/source/ShortcutDataSource;)V

    iget-object v3, v2, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {v1, v3}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v3, v2, Lgl/q;->W0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-static {v1, v3}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneyDataSource(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/database/HoneyDataSource;)V

    iget-object v2, v2, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1, v2}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectHoneySharedData(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/HoneySharedData;)V

    iget-object v2, v0, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {v1, v2}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v2, v0, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-static {v1, v2}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectDeviceStatusSource(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/source/DeviceStatusSource;)V

    iget-object v0, v0, Lgl/t;->A:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    invoke-static {v1, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent_MembersInjector;->injectBroadcastDispatcher(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/common/utils/BroadcastDispatcher;)V

    goto/16 :goto_0

    :pswitch_5
    check-cast v2, Lgl/q;

    new-instance v0, Lkl/b;

    invoke-direct {v0}, Lkl/b;-><init>()V

    const-string v3, "DexSpace"

    iget-object v4, v2, Lgl/q;->k1:Ljavax/inject/Provider;

    const-string v5, "EasySpace"

    iget-object v6, v2, Lgl/q;->o1:Ljavax/inject/Provider;

    const-string v7, "HomeOnlySpace"

    iget-object v8, v2, Lgl/q;->p1:Ljavax/inject/Provider;

    const-string v9, "OneUISpace"

    iget-object v10, v2, Lgl/q;->q1:Ljavax/inject/Provider;

    invoke-static/range {v3 .. v10}, Lq7/p;->a(Ljava/lang/String;Ljavax/inject/Provider;Ljava/lang/String;Ljavax/inject/Provider;Ljava/lang/String;Ljavax/inject/Provider;Ljava/lang/String;Ljavax/inject/Provider;)Lq7/i0;

    move-result-object v1

    iput-object v1, v0, Lkl/b;->honeySpaceMap:Ljava/util/Map;

    goto/16 :goto_1

    :pswitch_6
    new-instance v0, Lgl/m;

    check-cast v2, Lgl/q;

    invoke-direct {v0, v3, v2}, Lgl/m;-><init>(Lgl/t;Lgl/q;)V

    goto/16 :goto_1

    :pswitch_7
    check-cast v2, Lgl/q;

    new-instance v0, Lgl/z;

    invoke-direct {v0}, Lgl/z;-><init>()V

    new-instance v1, Lkl/a;

    iget-object v3, v2, Lgl/q;->S0:Lgl/j;

    invoke-direct {v1, v3}, Lkl/a;-><init>(Ljavax/inject/Provider;)V

    iput-object v1, v0, Lgl/z;->honeyFactory:Lkl/a;

    iget-object v1, v2, Lgl/q;->r1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkl/b;

    iput-object v1, v0, Lgl/z;->honeySpaceFactory:Lkl/b;

    goto/16 :goto_1

    :pswitch_8
    check-cast v2, Lgl/q;

    iget-object v0, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/core/repository/s1;

    invoke-direct {v1, v0}, Lcom/honeyspace/core/repository/s1;-><init>(Landroid/content/Context;)V

    iget-object v0, v2, Lgl/q;->s1:Lgl/j;

    iput-object v0, v1, Lcom/honeyspace/core/repository/s1;->builtInPluginProver:Ljavax/inject/Provider;

    iget-object v0, v2, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneySharedData;

    iput-object v0, v1, Lcom/honeyspace/core/repository/s1;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    goto/16 :goto_0

    :pswitch_9
    new-instance v0, Lcom/honeyspace/core/repository/j0;

    check-cast v2, Lgl/q;

    iget-object v1, v2, Lgl/q;->t1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/core/repository/s1;

    iget-object v4, v2, Lgl/q;->u1:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lh8/c;

    iget-object v5, v2, Lgl/q;->W0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object v3, v3, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v2, v2, Lgl/q;->R0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/sdk/HoneySystemController;

    new-instance v8, Lcom/honeyspace/core/repository/h0;

    invoke-direct {v8}, Lcom/honeyspace/core/repository/h0;-><init>()V

    move-object v2, v0

    move-object v3, v1

    invoke-direct/range {v2 .. v8}, Lcom/honeyspace/core/repository/j0;-><init>(Lcom/honeyspace/core/repository/s1;Lh8/c;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/core/repository/h0;)V

    goto/16 :goto_1

    :pswitch_a
    check-cast v2, Lgl/q;

    iget-object v0, v2, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object v1, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    new-instance v3, Lh8/g3;

    invoke-direct {v3, v0, v1}, Lh8/g3;-><init>(Lcom/honeyspace/common/di/HoneySpaceInfo;Lkotlinx/coroutines/CoroutineDispatcher;)V

    iget-object v0, v2, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneyFactory;

    iput-object v0, v3, Lh8/g3;->honeyFactory:Lcom/honeyspace/sdk/HoneyFactory;

    iget-object v0, v2, Lgl/q;->t1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/core/repository/s1;

    iput-object v0, v3, Lh8/g3;->pluginManager:Lcom/honeyspace/core/repository/s1;

    iget-object v0, v2, Lgl/q;->v1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/HoneySpaceDataSource;

    iput-object v0, v3, Lh8/g3;->honeySpaceDataSource:Lcom/honeyspace/sdk/database/HoneySpaceDataSource;

    iget-object v0, v2, Lgl/q;->W0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object v0, v3, Lh8/g3;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object v0, v2, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneySharedData;

    iput-object v0, v3, Lh8/g3;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    move-object v0, v3

    goto/16 :goto_1

    :pswitch_b
    check-cast v2, Lgl/q;

    iget-object v0, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v4

    iget-object v0, v2, Lgl/q;->H0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v6

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v7

    iget-object v0, v3, Lgl/t;->d0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v0, v3, Lgl/t;->t1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/android/wm/shell/startingsurface/d;

    iget-object v0, v3, Lgl/t;->u1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/android/wm/shell/splitscreen/d;

    iget-object v11, v2, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object v0, v3, Lgl/t;->q:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/honeyspace/common/utils/DisplayHelper;

    iget-object v0, v3, Lgl/t;->R:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lg5/d;

    iget-object v0, v2, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v0, v3, Lgl/t;->v1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Lcom/honeyspace/transition/anim/ContentsAnimator;

    iget-object v0, v3, Lgl/t;->x1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Lcom/honeyspace/transition/anim/WallpaperAnimator;

    invoke-static/range {v4 .. v16}, Lcom/honeyspace/transition/ShellTransitionManager_Factory;->newInstance(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/android/wm/shell/startingsurface/d;Lcom/android/wm/shell/splitscreen/d;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/common/utils/DisplayHelper;Lg5/d;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/transition/anim/ContentsAnimator;Lcom/honeyspace/transition/anim/WallpaperAnimator;)Lcom/honeyspace/transition/ShellTransitionManager;

    move-result-object v0

    iget-object v1, v2, Lgl/q;->f:Lgl/t;

    iget-object v1, v1, Lgl/t;->y1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/transition/ShellTransitions;

    invoke-static {v0, v1}, Lcom/honeyspace/transition/ShellTransitionManager_MembersInjector;->injectProxy(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/transition/ShellTransitions;)V

    iget-object v1, v2, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v0, v1}, Lcom/honeyspace/transition/ShellTransitionManager_MembersInjector;->injectScreenMgr(Lcom/honeyspace/transition/ShellTransitionManager;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    goto/16 :goto_1

    :pswitch_c
    check-cast v2, Lgl/q;

    iget-object v0, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ll8/g;

    invoke-direct {v1, v0}, Ll8/g;-><init>(Landroid/content/Context;)V

    iget-object v0, v2, Lgl/q;->Q0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/transition/ShellTransitionManager;

    iput-object v0, v1, Ll8/g;->transitionManager:Lcom/honeyspace/transition/ShellTransitionManager;

    iget-object v0, v2, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object v0, v1, Ll8/g;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object v0, v2, Lgl/q;->f:Lgl/t;

    iget-object v3, v0, Lgl/t;->x:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iput-object v3, v1, Ll8/g;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object v3, v0, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v3, v1, Ll8/g;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v3, v0, Lgl/t;->P:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lh8/y2;

    iput-object v3, v1, Ll8/g;->honeySpaceManagerContainer:Lh8/y2;

    iget-object v3, v0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object v3, v1, Ll8/g;->componentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget-object v3, v0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    iput-object v4, v1, Ll8/g;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    iput-object v4, v1, Ll8/g;->immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v3}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    iput-object v3, v1, Ll8/g;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v3, v2, Lgl/q;->H0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    iput-object v3, v1, Ll8/g;->spaceScope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v2, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object v2, v1, Ll8/g;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    iget-object v0, v0, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/BackgroundManager;

    iput-object v0, v1, Ll8/g;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    :goto_0
    move-object v0, v1

    goto/16 :goto_1

    :pswitch_d
    new-instance v0, Lh8/d2;

    invoke-direct {v0}, Lh8/d2;-><init>()V

    goto/16 :goto_1

    :pswitch_e
    new-instance v0, Lh8/k2;

    invoke-direct {v0}, Lh8/k2;-><init>()V

    goto/16 :goto_1

    :pswitch_f
    new-instance v0, Lh8/o2;

    invoke-direct {v0}, Lh8/o2;-><init>()V

    goto/16 :goto_1

    :pswitch_10
    new-instance v0, Lh8/n2;

    invoke-direct {v0}, Lh8/n2;-><init>()V

    goto/16 :goto_1

    :pswitch_11
    new-instance v0, Lh8/h2;

    invoke-direct {v0}, Lh8/h2;-><init>()V

    goto/16 :goto_1

    :pswitch_12
    check-cast v2, Lgl/q;

    iget-object v0, v2, Lgl/q;->b:Lcom/honeyspace/common/di/HoneySpaceCoroutineModule;

    iget-object v1, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/di/HoneySpaceCoroutineModule_ProvideHoneySpaceScopeFactory;->provideHoneySpaceScope(Lcom/honeyspace/common/di/HoneySpaceCoroutineModule;Lkotlinx/coroutines/CoroutineDispatcher;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    goto/16 :goto_1

    :pswitch_13
    new-instance v0, Lh8/g2;

    iget-object v1, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    check-cast v2, Lgl/q;

    iget-object v2, v2, Lgl/q;->H0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v0, v1, v2}, Lh8/g2;-><init>(Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlinx/coroutines/CoroutineScope;)V

    goto/16 :goto_1

    :pswitch_14
    new-instance v0, Lh8/i2;

    invoke-direct {v0}, Lh8/i2;-><init>()V

    goto/16 :goto_1

    :pswitch_15
    new-instance v0, Lh8/a2;

    invoke-direct {v0}, Lh8/a2;-><init>()V

    goto/16 :goto_1

    :pswitch_16
    new-instance v0, Lh8/b2;

    invoke-direct {v0}, Lh8/b2;-><init>()V

    goto/16 :goto_1

    :pswitch_17
    new-instance v0, Lh8/c2;

    invoke-direct {v0}, Lh8/c2;-><init>()V

    goto/16 :goto_1

    :pswitch_18
    new-instance v0, Lh8/e2;

    invoke-direct {v0}, Lh8/e2;-><init>()V

    goto/16 :goto_1

    :pswitch_19
    new-instance v0, Lh8/z1;

    invoke-direct {v0}, Lh8/z1;-><init>()V

    goto/16 :goto_1

    :pswitch_1a
    new-instance v0, Lgi/j;

    invoke-direct {v0}, Lgi/j;-><init>()V

    goto/16 :goto_1

    :pswitch_1b
    new-instance v0, Lgi/i;

    invoke-direct {v0}, Lgi/i;-><init>()V

    goto/16 :goto_1

    :pswitch_1c
    new-instance v0, Lgi/h;

    invoke-direct {v0}, Lgi/h;-><init>()V

    goto/16 :goto_1

    :pswitch_1d
    new-instance v0, Lh8/h0;

    invoke-direct {v0}, Lh8/h0;-><init>()V

    goto/16 :goto_1

    :pswitch_1e
    new-instance v0, Lh8/i0;

    invoke-direct {v0}, Lh8/i0;-><init>()V

    goto/16 :goto_1

    :pswitch_1f
    new-instance v0, Lh8/x0;

    invoke-direct {v0}, Lh8/x0;-><init>()V

    goto/16 :goto_1

    :pswitch_20
    new-instance v0, Lh8/q1;

    invoke-direct {v0}, Lh8/q1;-><init>()V

    goto/16 :goto_1

    :pswitch_21
    new-instance v0, Lh8/e;

    invoke-direct {v0}, Lh8/e;-><init>()V

    goto/16 :goto_1

    :pswitch_22
    new-instance v0, Lh8/y0;

    invoke-direct {v0}, Lh8/y0;-><init>()V

    goto/16 :goto_1

    :pswitch_23
    new-instance v0, Lh8/s0;

    invoke-direct {v0}, Lh8/s0;-><init>()V

    goto/16 :goto_1

    :pswitch_24
    new-instance v0, Lh8/l1;

    invoke-direct {v0}, Lh8/l1;-><init>()V

    goto/16 :goto_1

    :pswitch_25
    new-instance v0, Lh8/s;

    invoke-direct {v0}, Lh8/s;-><init>()V

    goto/16 :goto_1

    :pswitch_26
    new-instance v0, Lh8/x1;

    invoke-direct {v0}, Lh8/x1;-><init>()V

    goto/16 :goto_1

    :pswitch_27
    new-instance v0, Lh8/v;

    invoke-direct {v0}, Lh8/v;-><init>()V

    goto/16 :goto_1

    :pswitch_28
    new-instance v0, Lh8/v0;

    invoke-direct {v0}, Lh8/v0;-><init>()V

    goto/16 :goto_1

    :pswitch_29
    new-instance v0, Lh8/u;

    invoke-direct {v0}, Lh8/u;-><init>()V

    goto/16 :goto_1

    :pswitch_2a
    new-instance v0, Lh8/a0;

    invoke-direct {v0}, Lh8/a0;-><init>()V

    goto/16 :goto_1

    :pswitch_2b
    new-instance v0, Lh8/p1;

    invoke-direct {v0}, Lh8/p1;-><init>()V

    goto/16 :goto_1

    :pswitch_2c
    new-instance v0, Lh8/o1;

    invoke-direct {v0}, Lh8/o1;-><init>()V

    goto/16 :goto_1

    :pswitch_2d
    new-instance v0, Lh8/f1;

    invoke-direct {v0}, Lh8/f1;-><init>()V

    goto/16 :goto_1

    :pswitch_2e
    new-instance v0, Lh8/t0;

    invoke-direct {v0}, Lh8/t0;-><init>()V

    goto/16 :goto_1

    :pswitch_2f
    new-instance v0, Lh8/z0;

    invoke-direct {v0}, Lh8/z0;-><init>()V

    goto/16 :goto_1

    :pswitch_30
    new-instance v0, Lh8/g;

    invoke-direct {v0}, Lh8/g;-><init>()V

    goto/16 :goto_1

    :pswitch_31
    new-instance v0, Lh8/k0;

    invoke-direct {v0}, Lh8/k0;-><init>()V

    goto/16 :goto_1

    :pswitch_32
    new-instance v0, Lh8/a1;

    invoke-direct {v0}, Lh8/a1;-><init>()V

    goto/16 :goto_1

    :pswitch_33
    new-instance v0, Lh8/j0;

    invoke-direct {v0}, Lh8/j0;-><init>()V

    goto/16 :goto_1

    :pswitch_34
    new-instance v0, Lh8/p;

    invoke-direct {v0}, Lh8/p;-><init>()V

    goto/16 :goto_1

    :pswitch_35
    new-instance v0, Lh8/f;

    invoke-direct {v0}, Lh8/f;-><init>()V

    goto/16 :goto_1

    :pswitch_36
    new-instance v0, Lh8/r;

    invoke-direct {v0}, Lh8/r;-><init>()V

    goto/16 :goto_1

    :pswitch_37
    new-instance v0, Lh8/u1;

    invoke-direct {v0}, Lh8/u1;-><init>()V

    goto/16 :goto_1

    :pswitch_38
    new-instance v0, Lh8/n0;

    invoke-direct {v0}, Lh8/n0;-><init>()V

    goto/16 :goto_1

    :pswitch_39
    new-instance v0, Lh8/k1;

    invoke-direct {v0}, Lh8/k1;-><init>()V

    goto/16 :goto_1

    :pswitch_3a
    new-instance v0, Lh8/w0;

    invoke-direct {v0}, Lh8/w0;-><init>()V

    goto/16 :goto_1

    :pswitch_3b
    new-instance v0, Lh8/w;

    invoke-direct {v0}, Lh8/w;-><init>()V

    goto/16 :goto_1

    :pswitch_3c
    new-instance v0, Lh8/w1;

    invoke-direct {v0}, Lh8/w1;-><init>()V

    goto/16 :goto_1

    :pswitch_3d
    new-instance v0, Lh8/c0;

    invoke-direct {v0}, Lh8/c0;-><init>()V

    goto/16 :goto_1

    :pswitch_3e
    new-instance v0, Lh8/h1;

    invoke-direct {v0}, Lh8/h1;-><init>()V

    goto/16 :goto_1

    :pswitch_3f
    new-instance v0, Lh8/i1;

    invoke-direct {v0}, Lh8/i1;-><init>()V

    goto/16 :goto_1

    :pswitch_40
    new-instance v0, Lh8/f0;

    invoke-direct {v0}, Lh8/f0;-><init>()V

    goto/16 :goto_1

    :pswitch_41
    new-instance v0, Lh8/m1;

    invoke-direct {v0}, Lh8/m1;-><init>()V

    goto/16 :goto_1

    :pswitch_42
    new-instance v0, Lh8/g1;

    invoke-direct {v0}, Lh8/g1;-><init>()V

    goto/16 :goto_1

    :pswitch_43
    new-instance v0, Lh8/q0;

    invoke-direct {v0}, Lh8/q0;-><init>()V

    goto/16 :goto_1

    :pswitch_44
    new-instance v0, Lh8/m;

    invoke-direct {v0}, Lh8/m;-><init>()V

    goto/16 :goto_1

    :pswitch_45
    new-instance v0, Lh8/n;

    invoke-direct {v0}, Lh8/n;-><init>()V

    goto/16 :goto_1

    :pswitch_46
    new-instance v0, Lh8/p0;

    invoke-direct {v0}, Lh8/p0;-><init>()V

    goto/16 :goto_1

    :pswitch_47
    new-instance v0, Lh8/o0;

    invoke-direct {v0}, Lh8/o0;-><init>()V

    goto/16 :goto_1

    :pswitch_48
    new-instance v0, Lh8/o;

    invoke-direct {v0}, Lh8/o;-><init>()V

    goto/16 :goto_1

    :pswitch_49
    new-instance v0, Lh8/b0;

    invoke-direct {v0}, Lh8/b0;-><init>()V

    goto/16 :goto_1

    :pswitch_4a
    new-instance v0, Lh8/v1;

    invoke-direct {v0}, Lh8/v1;-><init>()V

    goto/16 :goto_1

    :pswitch_4b
    new-instance v0, Lh8/z;

    invoke-direct {v0}, Lh8/z;-><init>()V

    goto/16 :goto_1

    :pswitch_4c
    new-instance v0, Lh8/k;

    invoke-direct {v0}, Lh8/k;-><init>()V

    goto/16 :goto_1

    :pswitch_4d
    new-instance v0, Lh8/y;

    invoke-direct {v0}, Lh8/y;-><init>()V

    goto/16 :goto_1

    :pswitch_4e
    new-instance v0, Lh8/b1;

    invoke-direct {v0}, Lh8/b1;-><init>()V

    goto/16 :goto_1

    :pswitch_4f
    new-instance v0, Lh8/x;

    invoke-direct {v0}, Lh8/x;-><init>()V

    goto/16 :goto_1

    :pswitch_50
    new-instance v0, Lh8/c1;

    invoke-direct {v0}, Lh8/c1;-><init>()V

    goto/16 :goto_1

    :pswitch_51
    new-instance v0, Lh8/d1;

    invoke-direct {v0}, Lh8/d1;-><init>()V

    goto/16 :goto_1

    :pswitch_52
    new-instance v0, Lh8/h;

    invoke-direct {v0}, Lh8/h;-><init>()V

    goto/16 :goto_1

    :pswitch_53
    new-instance v0, Lh8/i;

    invoke-direct {v0}, Lh8/i;-><init>()V

    goto/16 :goto_1

    :pswitch_54
    new-instance v0, Lh8/l;

    invoke-direct {v0}, Lh8/l;-><init>()V

    goto/16 :goto_1

    :pswitch_55
    new-instance v0, Lh8/q;

    invoke-direct {v0}, Lh8/q;-><init>()V

    goto/16 :goto_1

    :pswitch_56
    new-instance v0, Lh8/e0;

    invoke-direct {v0}, Lh8/e0;-><init>()V

    goto/16 :goto_1

    :pswitch_57
    new-instance v0, Lh8/r0;

    invoke-direct {v0}, Lh8/r0;-><init>()V

    goto/16 :goto_1

    :pswitch_58
    new-instance v0, Lh8/t;

    invoke-direct {v0}, Lh8/t;-><init>()V

    goto/16 :goto_1

    :pswitch_59
    new-instance v0, Lh8/d0;

    invoke-direct {v0}, Lh8/d0;-><init>()V

    goto/16 :goto_1

    :pswitch_5a
    new-instance v0, Lh8/r1;

    invoke-direct {v0}, Lh8/r1;-><init>()V

    goto/16 :goto_1

    :pswitch_5b
    new-instance v0, Lh8/s1;

    invoke-direct {v0}, Lh8/s1;-><init>()V

    goto/16 :goto_1

    :pswitch_5c
    new-instance v0, Lh8/t1;

    invoke-direct {v0}, Lh8/t1;-><init>()V

    goto/16 :goto_1

    :pswitch_5d
    new-instance v0, Lh8/j1;

    invoke-direct {v0}, Lh8/j1;-><init>()V

    goto/16 :goto_1

    :pswitch_5e
    new-instance v0, Lh8/l0;

    invoke-direct {v0}, Lh8/l0;-><init>()V

    goto/16 :goto_1

    :pswitch_5f
    new-instance v0, Lh8/m0;

    invoke-direct {v0}, Lh8/m0;-><init>()V

    goto/16 :goto_1

    :pswitch_60
    new-instance v0, Lh8/j;

    invoke-direct {v0}, Lh8/j;-><init>()V

    goto/16 :goto_1

    :pswitch_61
    new-instance v0, Lh8/e1;

    invoke-direct {v0}, Lh8/e1;-><init>()V

    goto/16 :goto_1

    :pswitch_62
    new-instance v0, Lh8/u0;

    invoke-direct {v0}, Lh8/u0;-><init>()V

    goto/16 :goto_1

    :pswitch_63
    new-instance v0, Lh8/d;

    check-cast v2, Lgl/q;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v1, 0x50

    const-string v3, "expectedSize"

    invoke-static {v1, v3}, Lk9/c;->i(ILjava/lang/String;)V

    new-instance v4, Lj6/d;

    invoke-direct {v4, v1}, Lj6/d;-><init>(I)V

    iget-object v1, v2, Lgl/q;->g:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v5, "OpenFolder"

    invoke-virtual {v4, v5, v1}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v2, Lgl/q;->h:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v5, "RemovedRunningHotSeatTask"

    invoke-virtual {v4, v5, v1}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v2, Lgl/q;->i:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v5, "AddToHotSeat"

    invoke-virtual {v4, v5, v1}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v2, Lgl/q;->j:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v5, "HotseatChanged"

    invoke-virtual {v4, v5, v1}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v2, Lgl/q;->k:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v5, "HideApps"

    invoke-virtual {v4, v5, v1}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v2, Lgl/q;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v5, "StartCleanUp"

    invoke-virtual {v4, v5, v1}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v2, Lgl/q;->m:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v5, "UpdateHomeGrid"

    invoke-virtual {v4, v5, v1}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v2, Lgl/q;->n:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v5, "UpdateDividerVisibility"

    invoke-virtual {v4, v5, v1}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v2, Lgl/q;->o:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v5, "UpdateApplistGrid"

    invoke-virtual {v4, v5, v1}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v2, Lgl/q;->p:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v5, "EnterApps"

    invoke-virtual {v4, v5, v1}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v2, Lgl/q;->q:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v5, "CloseFolderBy"

    invoke-virtual {v4, v5, v1}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v2, Lgl/q;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v5, "MoveHomePage"

    invoke-virtual {v4, v5, v1}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v2, Lgl/q;->s:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v5, "EnterMinusOneEditPage"

    invoke-virtual {v4, v5, v1}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v2, Lgl/q;->f:Lgl/t;

    iget-object v5, v1, Lgl/t;->i1:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "GestureMoveEvent"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->t:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "CloseAllPanels"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->u:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "AddWidgetAndShortcut"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v1, Lgl/t;->j1:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "TaskPositionEvent"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->v:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "AddToHome"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->w:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "AddToApps"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->x:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "RemoveFromHome"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->y:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "RemoveFromApp"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->z:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "CreateApplistFolder"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->A:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "RemoveFolder"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->B:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "CreateHomeFolder"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->C:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "AddToStackedWidget"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->D:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "CreateStackedWidget"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->E:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "UpdateStackedWidget"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->F:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "DoAutoRotation"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->G:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "AutoRotationSubscription"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->H:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "LocateApp"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->I:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "LocateWidget"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->J:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "AppSearchBar"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->K:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "AppDiscover"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->L:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "MonetizePluginConnected"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->M:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "ShowBadgeForDiscoverTab"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->N:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "StartedFromSettings"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->O:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "ExecuteCloseExternal"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->P:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "ShowSearchMode"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->Q:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "ShowNoSearchResult"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->R:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "EditStackedWidget"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->S:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "UpdateWorkspaceIconSize"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->T:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "CloseRecents"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->U:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "OpenRecents"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->V:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "StartMinusOnePage"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->W:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "InvalidateWorkspace"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->X:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "UpdateOMCItems"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->Y:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "CloseAppPicker"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->Z:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "AddFolderItem"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->a0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "ChangeDialer"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->b0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "GetVoiceSearchText"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->c0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "PredictionSuggestedAppsLaunch"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->d0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "GoToWorkspaceTab"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->e0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "AddLockedAppFromFolder"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->f0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "OverviewToggleOnHomeTop"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->g0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "OpenDexDockedFolder"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->h0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "ResetEducationWorkPref"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->i0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "TaskbarLongClickEvent"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->j0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "TaskbarOpenFolder"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->k0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "DeletePageEvent"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->l0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "CloseMultiInstanceRunningApps"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->m0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "OpenQuickOption"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->n0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "CloseQuickOption"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->o0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "WorkspaceGridChanged"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->p0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "CloseExternalFolder"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->q0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "StartPageReorder"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->r0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "NotifyGridPanelOnConfigChange"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->s0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "OverlayAppsVisible"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->t0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "AccessibilityMoveItem"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->u0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "UniversalMoveItem"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->v0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "OpenWidgetGlobalOptions"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->w0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "GestureResetHint"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->x0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "GestureMoveHint"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v1, Lgl/t;->k1:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "UpdatePanelWindow"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->y0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "PausePanel"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->z0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "PopupFolder"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v1, Lgl/t;->l1:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "AddFavorite"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v1, Lgl/t;->m1:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "DeleteFavoriteInFolder"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v1, Lgl/t;->n1:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "DeleteFavorite"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v1, Lgl/t;->o1:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "DragAvailableAppStart"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v1, Lgl/t;->p1:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableSharedFlow;

    const-string v6, "DragAvailableAppEnd"

    invoke-virtual {v4, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4}, Lj6/d;->a()Lq7/i0;

    move-result-object v4

    const/16 v5, 0x11

    invoke-static {v5, v3}, Lk9/c;->i(ILjava/lang/String;)V

    new-instance v3, Lj6/d;

    invoke-direct {v3, v5}, Lj6/d;-><init>(I)V

    iget-object v5, v2, Lgl/q;->A0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string v6, "FavoriteCount"

    invoke-virtual {v3, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->B0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string v6, "AnimationIsRunning"

    invoke-virtual {v3, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->C0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string v6, "HotseatCount"

    invoke-virtual {v3, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->D0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string v6, "HistoryCount"

    invoke-virtual {v3, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->D0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string v6, "RunningCount"

    invoke-virtual {v3, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->E0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string v6, "GetWorkspaceLayoutParameter"

    invoke-virtual {v3, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->F0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string v6, "GetWorkspaceIconStyle"

    invoke-virtual {v3, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->G0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string v6, "IsTaskbarStashed"

    invoke-virtual {v3, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v1, Lgl/t;->q1:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string v6, "RunningTaskId"

    invoke-virtual {v3, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->I0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string v6, "IsNewDex"

    invoke-virtual {v3, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->J0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string v6, "IsShowDropTargetBar"

    invoke-virtual {v3, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->K0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string v6, "TaskbarState"

    invoke-virtual {v3, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v2, Lgl/q;->L0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string v6, "WideNavi"

    invoke-virtual {v3, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v5, v1, Lgl/t;->r1:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string v6, "LauncherShowing"

    invoke-virtual {v3, v6, v5}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v1, Lgl/t;->s1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string v5, "RecentShowing"

    invoke-virtual {v3, v5, v1}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v2, Lgl/q;->M0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string v5, "MoreTaskVisible"

    invoke-virtual {v3, v5, v1}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v2, Lgl/q;->N0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/MutableStateFlow;

    const-string v2, "HomeDataLoading"

    invoke-virtual {v3, v2, v1}, Lj6/d;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3}, Lj6/d;->a()Lq7/i0;

    move-result-object v1

    invoke-direct {v0, v4, v1}, Lh8/d;-><init>(Ljava/util/Map;Ljava/util/Map;)V

    goto :goto_1

    :pswitch_64
    check-cast v2, Lgl/q;

    new-instance v0, Lr8/n;

    invoke-direct {v0}, Lr8/n;-><init>()V

    iget-object v1, v2, Lgl/q;->f:Lgl/t;

    iget-object v1, v1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/BackgroundManager;

    iput-object v1, v0, Lr8/n;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    iget-object v1, v2, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object v1, v0, Lr8/n;->spaceInfo:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object v1, v2, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneySharedData;

    iput-object v1, v0, Lr8/n;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v1, v2, Lgl/q;->R0:Ljavax/inject/Provider;

    iput-object v1, v0, Lr8/n;->systemCotrollerProvider:Ljavax/inject/Provider;

    :goto_1
    return-object v0

    :pswitch_65
    if-nez v4, :cond_3

    invoke-static {}, Ldagger/hilt/android/internal/managers/ActivityRetainedComponentManager_LifecycleModule_ProvideActivityRetainedLifecycleFactory;->provideActivityRetainedLifecycle()Ldagger/hilt/android/ActivityRetainedLifecycle;

    move-result-object v0

    return-object v0

    :cond_3
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, v4}, Ljava/lang/AssertionError;-><init>(I)V

    throw v0

    :goto_2
    if-nez v4, :cond_4

    check-cast v2, Lgl/r;

    iget-object v0, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v0}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v4

    iget-object v0, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v5

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v6

    iget-object v0, v2, Lgl/r;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, v0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v8

    iget-object v1, v0, Lgl/t;->d0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v1, v0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v10

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v11

    iget-object v1, v0, Lgl/t;->g2:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    iget-object v1, v0, Lgl/t;->d3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v13, v1

    check-cast v13, Lcom/honeyspace/gesture/datasource/PipSource;

    iget-object v1, v0, Lgl/t;->f0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Lcom/honeyspace/common/boost/DvfsManager;

    invoke-virtual {v0}, Lgl/t;->q0()Lcom/honeyspace/common/utils/UserUnlockSource;

    move-result-object v15

    iget-object v1, v0, Lgl/t;->x1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v16, v1

    check-cast v16, Lcom/honeyspace/transition/anim/WallpaperAnimator;

    iget-object v1, v0, Lgl/t;->b3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v17, v1

    check-cast v17, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    iget-object v1, v0, Lgl/t;->a0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v18, v1

    check-cast v18, Lcom/honeyspace/sdk/BackgroundUtils;

    invoke-static/range {v7 .. v18}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_Factory;->newInstance(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/datasource/PipSource;Lcom/honeyspace/common/boost/DvfsManager;Lcom/honeyspace/common/utils/UserUnlockSource;Lcom/honeyspace/transition/anim/WallpaperAnimator;Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Lcom/honeyspace/sdk/BackgroundUtils;)Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;

    move-result-object v7

    iget-object v1, v0, Lgl/t;->Y2:Ljavax/inject/Provider;

    invoke-static {v7, v1}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_MembersInjector;->injectRoleComponentObserverProvider(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Ljavax/inject/Provider;)V

    iget-object v0, v0, Lgl/t;->J2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/wm/shell/pip/d;

    invoke-static {v7, v0}, Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager_MembersInjector;->injectPip(Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationManager;Lcom/android/wm/shell/pip/d;)V

    iget-object v0, v3, Lgl/t;->e3:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    iget-object v0, v3, Lgl/t;->f3:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    iget-object v0, v3, Lgl/t;->g2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    iget-object v0, v3, Lgl/t;->X2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/honeyspace/gesture/region/RegionManager;

    iget-object v0, v3, Lgl/t;->P2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;

    invoke-static/range {v4 .. v12}, Lcom/honeyspace/gesture/session/AnimationSession_Factory;->newInstance(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/gesture/recentsanimation/RecentsAnimationAction;Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;)Lcom/honeyspace/gesture/session/AnimationSession;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/gesture/usecase/TaskListUseCase;

    new-instance v3, Lcom/honeyspace/gesture/repository/task/TaskListRepository;

    iget-object v2, v2, Lgl/r;->a:Lgl/t;

    iget-object v4, v2, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v4}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v4

    iget-object v5, v2, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v5}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v5

    iget-object v6, v2, Lgl/t;->S:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/source/RecentTaskDataSource;

    invoke-direct {v3, v4, v5, v6}, Lcom/honeyspace/gesture/repository/task/TaskListRepository;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/RecentTaskDataSource;)V

    iget-object v2, v2, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v2}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v3, v2}, Lcom/honeyspace/gesture/usecase/TaskListUseCase;-><init>(Lcom/honeyspace/gesture/repository/task/TaskListRepository;Landroid/content/Context;)V

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/session/AnimationSession_MembersInjector;->injectTaskListUseCase(Lcom/honeyspace/gesture/session/AnimationSession;Lcom/honeyspace/gesture/usecase/TaskListUseCase;)V

    return-object v0

    :cond_4
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, v4}, Ljava/lang/AssertionError;-><init>(I)V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_65
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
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
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
