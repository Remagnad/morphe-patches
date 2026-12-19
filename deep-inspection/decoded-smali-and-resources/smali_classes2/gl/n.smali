.class public final Lgl/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljavax/inject/Provider;


# instance fields
.field public final synthetic a:I

.field public final b:Lgl/t;

.field public final c:I

.field public final d:Ldagger/hilt/internal/GeneratedComponent;

.field public final e:Ldagger/hilt/internal/GeneratedComponent;


# direct methods
.method public synthetic constructor <init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V
    .locals 0

    iput p5, p0, Lgl/n;->a:I

    iput-object p1, p0, Lgl/n;->b:Lgl/t;

    iput-object p2, p0, Lgl/n;->d:Ldagger/hilt/internal/GeneratedComponent;

    iput-object p3, p0, Lgl/n;->e:Ldagger/hilt/internal/GeneratedComponent;

    iput p4, p0, Lgl/n;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 26

    move-object/from16 v0, p0

    iget v1, v0, Lgl/n;->a:I

    iget v2, v0, Lgl/n;->c:I

    iget-object v3, v0, Lgl/n;->b:Lgl/t;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    iget-object v1, v0, Lgl/n;->e:Ldagger/hilt/internal/GeneratedComponent;

    iget-object v0, v0, Lgl/n;->d:Ldagger/hilt/internal/GeneratedComponent;

    packed-switch v2, :pswitch_data_1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, v2}, Ljava/lang/AssertionError;-><init>(I)V

    throw v0

    :pswitch_1
    check-cast v1, Lgl/o;

    iget-object v4, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v2, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v2, v0, Lgl/q;->n1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    iget-object v2, v0, Lgl/q;->c1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/sdk/HoneyActionController;

    iget-object v2, v3, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v2, v0, Lgl/q;->M1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iget-object v2, v0, Lgl/q;->N1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    iget-object v2, v0, Lgl/q;->v3:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;

    iget-object v2, v0, Lgl/q;->i1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v2, v0, Lgl/q;->J1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    iget-object v2, v3, Lgl/t;->D:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v2, v0, Lgl/q;->s3:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;

    iget-object v2, v3, Lgl/t;->x:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object v2, v0, Lgl/q;->Y0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object v2, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v18

    iget-object v2, v0, Lgl/q;->o3:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v19, v2

    check-cast v19, Lcom/honeyspace/ui/common/util/VibratorUtil;

    iget-object v2, v0, Lgl/q;->D1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v20, v2

    check-cast v20, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iget-object v2, v0, Lgl/q;->R0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v21, v2

    check-cast v21, Lcom/honeyspace/sdk/HoneySystemController;

    iget-object v2, v0, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-object/from16 p0, v1

    iget-object v1, v3, Lgl/t;->h0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v23, v1

    check-cast v23, Lcom/honeyspace/sdk/NavigationModeSource;

    iget-object v1, v3, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v24, v1

    check-cast v24, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object v0, v0, Lgl/q;->B1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v25, v0

    check-cast v25, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    move-object/from16 v22, v2

    invoke-static/range {v4 .. v25}, Lof/d5;->a(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/ui/common/util/VibratorUtil;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/NavigationModeSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/ui/common/util/TaskbarUtil;)Lof/b5;

    move-result-object v0

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lgl/o;->r(Lgl/o;Lof/b5;)V

    goto/16 :goto_3

    :pswitch_2
    check-cast v1, Lgl/o;

    iget-object v2, v1, Lgl/o;->a:Landroid/content/Context;

    iget-object v3, v3, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/common/log/SALogging;

    check-cast v0, Lgl/q;

    iget-object v0, v0, Lgl/q;->B1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    new-instance v4, Lgf/a0;

    invoke-direct {v4, v2, v3, v0}, Lgf/a0;-><init>(Landroid/content/Context;Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V

    invoke-static {v1, v4}, Lgl/o;->q(Lgl/o;Lgf/a0;)V

    goto/16 :goto_1

    :pswitch_3
    check-cast v1, Lgl/o;

    iget-object v4, v1, Lgl/o;->a:Landroid/content/Context;

    iget-object v2, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v2}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v5

    check-cast v0, Lgl/q;

    iget-object v2, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v2, v0, Lgl/q;->o3:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/ui/common/util/VibratorUtil;

    invoke-static {v1}, Lgl/o;->s(Lgl/o;)Lxd/m;

    move-result-object v8

    iget-object v2, v0, Lgl/q;->i1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    new-instance v10, Ltd/b;

    iget-object v2, v1, Lgl/o;->a:Landroid/content/Context;

    invoke-direct {v10, v2}, Ltd/b;-><init>(Landroid/content/Context;)V

    iget-object v2, v0, Lgl/q;->H1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    invoke-static {v1}, Lgl/o;->t(Lgl/o;)Lxd/x0;

    move-result-object v12

    iget-object v2, v0, Lgl/q;->t3:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lxd/f1;

    iget-object v2, v0, Lgl/q;->W0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object v2, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v2, v0, Lgl/q;->Y0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object v2, v3, Lgl/t;->z:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    iget-object v2, v0, Lgl/q;->C1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v18, v2

    check-cast v18, Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;

    iget-object v2, v3, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v19, v2

    check-cast v19, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v2, v0, Lgl/q;->E1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v20, v2

    check-cast v20, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    iget-object v2, v0, Lgl/q;->r3:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v21, v2

    check-cast v21, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;

    iget-object v2, v3, Lgl/t;->A:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v22, v2

    check-cast v22, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iget-object v2, v3, Lgl/t;->h0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v23, v2

    check-cast v23, Ln8/e;

    iget-object v2, v0, Lgl/q;->B1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v24, v2

    check-cast v24, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    iget-object v0, v0, Lgl/q;->u3:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v25, v0

    check-cast v25, Ltd/a;

    invoke-static/range {v4 .. v25}, Lxd/s0;->a(Landroid/content/Context;Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/util/VibratorUtil;Lxd/m;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Ltd/b;Lcom/honeyspace/common/ui/taskbar/TaskbarController;Lxd/x0;Lxd/f1;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/OpenThemeDataSource;Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;Lcom/honeyspace/common/utils/BroadcastDispatcher;Ln8/e;Lcom/honeyspace/ui/common/util/TaskbarUtil;Ltd/a;)Lxd/r0;

    move-result-object v0

    invoke-static {v1, v0}, Lgl/o;->p(Lgl/o;Lxd/r0;)V

    goto/16 :goto_3

    :pswitch_4
    check-cast v1, Lgl/o;

    iget-object v0, v1, Lgl/o;->a:Landroid/content/Context;

    new-instance v2, Laf/j;

    invoke-direct {v2, v0}, Laf/j;-><init>(Landroid/content/Context;)V

    invoke-static {v1, v2}, Lgl/o;->o(Lgl/o;Laf/j;)V

    :goto_0
    move-object v0, v2

    goto/16 :goto_3

    :pswitch_5
    check-cast v1, Lgl/o;

    iget-object v4, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v2, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v2, v3, Lgl/t;->h2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/recents/OverviewEventHandler;

    iget-object v2, v3, Lgl/t;->r2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lsf/d;

    iget-object v2, v3, Lgl/t;->R0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lsf/b;

    iget-object v2, v3, Lgl/t;->H0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lsf/e;

    iget-object v2, v3, Lgl/t;->i2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lsf/f;

    iget-object v2, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v12, v0, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object v0, v3, Lgl/t;->K0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    iget-object v0, v3, Lgl/t;->j2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lsf/a;

    iget-object v0, v3, Lgl/t;->q2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Lcom/honeyspace/ui/common/gesture/GestureTouchEventTracker;

    invoke-static/range {v4 .. v15}, Lie/r1;->a(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/recents/OverviewEventHandler;Lsf/d;Lsf/b;Lsf/e;Lsf/f;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;Lsf/a;Lcom/honeyspace/ui/common/gesture/GestureTouchEventTracker;)Lie/q1;

    move-result-object v0

    invoke-static {v1, v0}, Lgl/o;->n(Lgl/o;Lie/q1;)V

    goto/16 :goto_3

    :pswitch_6
    check-cast v1, Lgl/o;

    iget-object v2, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v0, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneySharedData;

    new-instance v3, Lqd/h;

    invoke-direct {v3, v2, v0}, Lqd/h;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;)V

    invoke-static {v1, v3}, Lgl/o;->m(Lgl/o;Lqd/h;)V

    goto/16 :goto_2

    :pswitch_7
    check-cast v1, Lgl/o;

    iget-object v4, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v2, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v2, v0, Lgl/q;->n1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    iget-object v2, v0, Lgl/q;->M1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iget-object v2, v0, Lgl/q;->s3:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;

    iget-object v9, v0, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object v0, v0, Lgl/q;->o3:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/honeyspace/ui/common/util/VibratorUtil;

    iget-object v0, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v0, v3, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/honeyspace/common/log/SALogging;

    invoke-static/range {v4 .. v12}, Lfd/w0;->a(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/ui/common/util/VibratorUtil;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/log/SALogging;)Lfd/v0;

    move-result-object v0

    invoke-static {v1, v0}, Lgl/o;->l(Lgl/o;Lfd/v0;)V

    goto/16 :goto_3

    :pswitch_8
    check-cast v1, Lgl/o;

    iget-object v4, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v2, v0, Lgl/q;->i1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v2, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v2, v3, Lgl/t;->O0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/sdk/source/BadgeDataSource;

    iget-object v2, v0, Lgl/q;->o3:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/honeyspace/ui/common/util/VibratorUtil;

    iget-object v2, v3, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v2, v0, Lgl/q;->r3:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;

    iget-object v2, v0, Lgl/q;->D1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iget-object v2, v3, Lgl/t;->x:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object v0, v0, Lgl/q;->z1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-static/range {v4 .. v13}, Lhc/l3;->a(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/BadgeDataSource;Lcom/honeyspace/ui/common/util/VibratorUtil;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/taskbar/DockedTaskbarAnimationHelper;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;)Lhc/k3;

    move-result-object v0

    invoke-static {v1, v0}, Lgl/o;->j(Lgl/o;Lhc/k3;)V

    goto/16 :goto_3

    :pswitch_9
    check-cast v1, Lgl/o;

    iget-object v4, v1, Lgl/o;->a:Landroid/content/Context;

    iget-object v2, v3, Lgl/t;->H0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lsf/e;

    iget-object v2, v3, Lgl/t;->I1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    check-cast v0, Lgl/q;

    iget-object v2, v0, Lgl/q;->R0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/sdk/HoneySystemController;

    iget-object v0, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v0, v3, Lgl/t;->r2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lsf/d;

    iget-object v0, v3, Lgl/t;->K0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-static/range {v4 .. v10}, Lvc/j;->a(Landroid/content/Context;Lsf/e;Lcom/honeyspace/sdk/systemui/SystemUiProxy;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/sdk/HoneySharedData;Lsf/d;Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;)Lvc/i;

    move-result-object v0

    invoke-static {v1, v0}, Lgl/o;->i(Lgl/o;Lvc/i;)V

    goto/16 :goto_3

    :pswitch_a
    check-cast v1, Lgl/o;

    iget-object v2, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v4, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v5, v0, Lgl/q;->c1:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/HoneyActionController;

    iget-object v3, v3, Lgl/t;->Z1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcc/f;

    invoke-static {v0}, Lgl/q;->P0(Lgl/q;)Lcc/c;

    move-result-object v0

    invoke-static {v2, v4, v5, v3, v0}, Lhc/n2;->a(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyActionController;Lcc/f;Lcc/c;)Lhc/m2;

    move-result-object v0

    invoke-static {v1, v0}, Lgl/o;->h(Lgl/o;Lhc/m2;)V

    goto/16 :goto_3

    :pswitch_b
    check-cast v1, Lgl/o;

    iget-object v4, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v2, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v2, v0, Lgl/q;->W0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object v2, v3, Lgl/t;->a0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/sdk/BackgroundUtils;

    iget-object v2, v0, Lgl/q;->Y0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object v0, v0, Lgl/q;->B1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    invoke-static/range {v4 .. v9}, Loc/t;->a(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/BackgroundUtils;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/ui/common/util/TaskbarUtil;)Loc/s;

    move-result-object v0

    invoke-static {v1, v0}, Lgl/o;->g(Lgl/o;Loc/s;)V

    goto/16 :goto_3

    :pswitch_c
    check-cast v1, Lgl/o;

    iget-object v2, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v3, v0, Lgl/q;->i1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v0, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneySharedData;

    new-instance v4, Lhc/x1;

    invoke-direct {v4, v2, v3, v0}, Lhc/x1;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/HoneySharedData;)V

    invoke-static {v1, v4}, Lgl/o;->f(Lgl/o;Lhc/x1;)V

    :goto_1
    move-object v0, v4

    goto/16 :goto_3

    :pswitch_d
    check-cast v1, Lgl/o;

    iget-object v4, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v2, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v2, v0, Lgl/q;->i1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v2, v3, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v2, v3, Lgl/t;->D:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v2, v0, Lgl/q;->c1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/honeyspace/sdk/HoneyActionController;

    iget-object v2, v0, Lgl/q;->D1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iget-object v2, v0, Lgl/q;->J1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    iget-object v2, v3, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object v2, v3, Lgl/t;->Z1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lcc/f;

    iget-object v2, v0, Lgl/q;->o3:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Lcom/honeyspace/ui/common/util/VibratorUtil;

    iget-object v2, v0, Lgl/q;->G1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;

    iget-object v2, v3, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Lcom/honeyspace/common/log/SALogging;

    iget-object v2, v0, Lgl/q;->H1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    iget-object v0, v0, Lgl/q;->B1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v18, v0

    check-cast v18, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    invoke-static/range {v4 .. v18}, Lhc/r1;->a(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcc/f;Lcom/honeyspace/ui/common/util/VibratorUtil;Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/common/ui/taskbar/TaskbarController;Lcom/honeyspace/ui/common/util/TaskbarUtil;)Lhc/q1;

    move-result-object v0

    invoke-static {v1, v0}, Lgl/o;->e(Lgl/o;Lhc/q1;)V

    goto/16 :goto_3

    :pswitch_e
    check-cast v1, Lgl/o;

    iget-object v5, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v2, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/sdk/HoneySharedData;

    new-instance v7, Lwb/d;

    iget-object v2, v1, Lgl/o;->e:Lgl/t;

    iget-object v2, v2, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/common/log/SALogging;

    iget-object v4, v1, Lgl/o;->a:Landroid/content/Context;

    invoke-direct {v7, v4, v2}, Lwb/d;-><init>(Landroid/content/Context;Lcom/honeyspace/common/log/SALogging;)V

    iget-object v2, v0, Lgl/q;->i1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v2, v3, Lgl/t;->I1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    iget-object v2, v0, Lgl/q;->N1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    iget-object v2, v3, Lgl/t;->x:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object v2, v0, Lgl/q;->J1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    iget-object v2, v0, Lgl/q;->Y0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object v2, v0, Lgl/q;->K1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Lcom/honeyspace/common/utils/SupportedGridStyle;

    iget-object v2, v0, Lgl/q;->E1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    iget-object v2, v3, Lgl/t;->q2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Lcom/honeyspace/ui/common/gesture/GestureTouchEventTracker;

    iget-object v2, v3, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Lcom/honeyspace/common/log/SALogging;

    iget-object v0, v0, Lgl/q;->B1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v18, v0

    check-cast v18, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    new-instance v0, Lxb/m0;

    move-object v4, v0

    invoke-direct/range {v4 .. v18}, Lxb/m0;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lwb/d;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/systemui/SystemUiProxy;Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/common/utils/SupportedGridStyle;Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;Lcom/honeyspace/ui/common/gesture/GestureTouchEventTracker;Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V

    invoke-static {v1, v0}, Lgl/o;->d(Lgl/o;Lxb/m0;)V

    goto/16 :goto_3

    :pswitch_f
    check-cast v1, Lgl/o;

    iget-object v2, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v0, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v3, v3, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/HoneySystemSource;

    new-instance v4, Lnb/l;

    invoke-direct {v4, v2, v0, v3}, Lnb/l;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneySystemSource;)V

    invoke-static {v1, v4}, Lgl/o;->c(Lgl/o;Lnb/l;)V

    goto/16 :goto_1

    :pswitch_10
    check-cast v1, Lgl/o;

    iget-object v0, v1, Lgl/o;->a:Landroid/content/Context;

    new-instance v2, Lqk/n;

    invoke-direct {v2, v0}, Lqk/n;-><init>(Landroid/content/Context;)V

    invoke-static {v1, v2}, Lgl/o;->b(Lgl/o;Lqk/n;)V

    goto/16 :goto_0

    :pswitch_11
    check-cast v1, Lgl/o;

    iget-object v5, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v6, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object v2, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v8, v0, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object v2, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v9

    iget-object v2, v3, Lgl/t;->d0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v0, v0, Lgl/q;->D1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    new-instance v0, Leb/h1;

    move-object v4, v0

    invoke-direct/range {v4 .. v11}, Leb/h1;-><init>(Landroid/content/Context;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;)V

    invoke-static {v1, v0}, Lgl/o;->a(Lgl/o;Leb/h1;)V

    goto/16 :goto_3

    :pswitch_12
    new-instance v0, Ls9/p0;

    invoke-direct {v0}, Ls9/p0;-><init>()V

    goto/16 :goto_3

    :pswitch_13
    check-cast v1, Lgl/o;

    new-instance v0, Laa/g;

    invoke-direct {v0}, Laa/g;-><init>()V

    iget-object v1, v1, Lgl/o;->f:Lgl/q;

    iget-object v1, v1, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object v1, v0, Laa/g;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    goto/16 :goto_3

    :pswitch_14
    check-cast v1, Lgl/o;

    iget-object v5, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v2, v0, Lgl/q;->R0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/sdk/HoneySystemController;

    iget-object v2, v0, Lgl/q;->i2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lo9/h;

    iget-object v2, v0, Lgl/q;->k2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Ly9/b;

    iget-object v2, v3, Lgl/t;->a2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lo9/k;

    iget-object v2, v3, Lgl/t;->j0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lf9/k2;

    iget-object v2, v3, Lgl/t;->k0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lf9/t0;

    iget-object v2, v3, Lgl/t;->u0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Lf9/p1;

    iget-object v2, v0, Lgl/q;->J1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    iget-object v2, v3, Lgl/t;->t0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Lh9/b;

    iget-object v2, v3, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    new-instance v2, Lr9/q;

    iget-object v4, v1, Lgl/o;->q:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Laa/g;

    move-object/from16 p0, v15

    iget-object v15, v1, Lgl/o;->r:Ljavax/inject/Provider;

    invoke-interface {v15}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ls9/p0;

    move-object/from16 v16, v14

    invoke-virtual {v1}, Lgl/o;->u()Ly9/a;

    move-result-object v14

    move-object/from16 v17, v13

    iget-object v13, v1, Lgl/o;->f:Lgl/q;

    move-object/from16 v18, v12

    iget-object v12, v13, Lgl/q;->k2:Ljavax/inject/Provider;

    invoke-interface {v12}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ly9/b;

    invoke-direct {v2, v4, v15, v14, v12}, Lr9/q;-><init>(Laa/g;Ls9/p0;Ly9/a;Ly9/b;)V

    new-instance v15, Lba/e;

    iget-object v4, v13, Lgl/q;->J1:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    iget-object v12, v13, Lgl/q;->A1:Ljavax/inject/Provider;

    invoke-interface {v12}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/honeyspace/sdk/HoneyWindowController;

    invoke-virtual {v1}, Lgl/o;->u()Ly9/a;

    move-result-object v13

    iget-object v14, v1, Lgl/o;->a:Landroid/content/Context;

    invoke-direct {v15, v14, v4, v12, v13}, Lba/e;-><init>(Landroid/content/Context;Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;Lcom/honeyspace/sdk/HoneyWindowController;Ly9/a;)V

    iget-object v3, v3, Lgl/t;->T1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf9/s;

    iget-object v0, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v19, v0

    check-cast v19, Lcom/honeyspace/sdk/HoneySharedData;

    new-instance v0, Lr9/n;

    move-object v4, v0

    move-object/from16 v12, v18

    move-object/from16 v13, v17

    move-object/from16 v14, v16

    move-object/from16 v17, v15

    move-object/from16 v15, p0

    move-object/from16 v16, v2

    move-object/from16 v18, v3

    invoke-direct/range {v4 .. v19}, Lr9/n;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemController;Lo9/h;Ly9/b;Lo9/k;Lf9/k2;Lf9/t0;Lf9/p1;Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;Lh9/b;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lr9/q;Lba/e;Lf9/s;Lcom/honeyspace/sdk/HoneySharedData;)V

    invoke-static {v1, v0}, Lgl/o;->k(Lgl/o;Lr9/n;)V

    goto/16 :goto_3

    :pswitch_15
    check-cast v1, Lgl/o;

    iget-object v2, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v0, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneySharedData;

    new-instance v3, Loj/g;

    invoke-direct {v3, v2, v0}, Loj/g;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;)V

    iget-object v0, v1, Lgl/o;->f:Lgl/q;

    iget-object v2, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {v3, v2}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v2, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {v3, v2}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v2, v1, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {v3, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v2, v1, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {v3, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v2, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {v3, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v2, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v3, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v2, v1, Lgl/o;->e:Lgl/t;

    iget-object v4, v2, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {v3, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v0, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {v3, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v0, v1, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v3, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v0, v2, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {v3, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object v0, v1, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {v3, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object v0, v2, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {v3, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    :goto_2
    move-object v0, v3

    goto/16 :goto_3

    :pswitch_16
    check-cast v1, Lgl/o;

    iget-object v2, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v0, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v4, v3, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object v3, v3, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/common/log/SALogging;

    new-instance v5, Lxa/l;

    invoke-direct {v5, v2, v0, v4, v3}, Lxa/l;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/common/log/SALogging;)V

    iget-object v0, v1, Lgl/o;->f:Lgl/q;

    iget-object v2, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {v5, v2}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v2, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {v5, v2}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v2, v1, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {v5, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v2, v1, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {v5, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v2, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {v5, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v2, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v5, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v2, v1, Lgl/o;->e:Lgl/t;

    iget-object v3, v2, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {v5, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v3, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {v5, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v3, v1, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v5, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v3, v2, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {v5, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object v1, v1, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {v5, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object v1, v2, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {v5, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object v0, v0, Lgl/q;->R0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneySystemController;

    iput-object v0, v5, Lxa/l;->honeySystemController:Lcom/honeyspace/sdk/HoneySystemController;

    iget-object v0, v2, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v0, v5, Lxa/l;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-object v0, v5

    goto/16 :goto_3

    :pswitch_17
    check-cast v1, Lgl/o;

    iget-object v2, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v0, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v3, v3, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/HoneySystemSource;

    new-instance v4, Lhj/e0;

    invoke-direct {v4, v2, v0, v3}, Lhj/e0;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneySystemSource;)V

    iget-object v0, v1, Lgl/o;->f:Lgl/q;

    iget-object v2, v0, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {v4, v2}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v2, v0, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {v4, v2}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v2, v1, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {v4, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v2, v1, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {v4, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v2, v0, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {v4, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v2, v0, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v4, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v2, v1, Lgl/o;->e:Lgl/t;

    iget-object v3, v2, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {v4, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v0, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {v4, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v0, v1, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v4, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v0, v2, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {v4, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object v0, v1, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {v4, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object v0, v2, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {v4, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    goto/16 :goto_1

    :pswitch_18
    check-cast v1, Lgl/o;

    iget-object v5, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v6, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object v2, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v2, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v2}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v8

    iget-object v2, v3, Lgl/t;->d0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v2, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v11, v0, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object v0, v3, Lgl/t;->S1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lgi/m;

    new-instance v0, Lyi/i;

    move-object v4, v0

    invoke-direct/range {v4 .. v12}, Lyi/i;-><init>(Landroid/content/Context;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lgi/m;)V

    iget-object v2, v1, Lgl/o;->f:Lgl/q;

    iget-object v3, v2, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v3, v2, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v3, v1, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v3, v1, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v3, v2, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v3, v2, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v3, v1, Lgl/o;->e:Lgl/t;

    iget-object v4, v3, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v4, v2, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v4, v1, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v4, v3, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object v4, v1, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object v4, v3, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object v4, v2, Lgl/q;->i1:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iput-object v4, v0, Leb/o0;->quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v4, v3, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object v4, v0, Leb/o0;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v4, v3, Lgl/t;->D:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iput-object v4, v0, Leb/o0;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-virtual {v1}, Lgl/o;->w()Leb/w2;

    move-result-object v4

    iput-object v4, v0, Leb/o0;->openFolderStore:Leb/w2;

    invoke-virtual {v1}, Lgl/o;->v()Leb/o2;

    move-result-object v1

    iput-object v1, v0, Leb/o0;->openFolderFactory:Leb/o2;

    iget-object v1, v2, Lgl/q;->J1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    iput-object v1, v0, Leb/o0;->whiteBgColorUpdater:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    iget-object v1, v3, Lgl/t;->r:Ljavax/inject/Provider;

    iput-object v1, v0, Leb/o0;->globalSettingsDataSourceProvider:Ljavax/inject/Provider;

    iget-object v1, v3, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object v1, v0, Leb/o0;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object v1, v2, Lgl/q;->p3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/folderlock/LockOperator;

    iput-object v1, v0, Leb/o0;->lockOperator:Lcom/honeyspace/ui/common/folderlock/LockOperator;

    iget-object v1, v3, Lgl/t;->A:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iput-object v1, v0, Leb/o0;->broadcastDispatcher:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iget-object v1, v2, Lgl/q;->o3:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/util/VibratorUtil;

    iput-object v1, v0, Leb/o0;->vibratorUtil:Lcom/honeyspace/ui/common/util/VibratorUtil;

    iget-object v1, v3, Lgl/t;->o2:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    iput-object v1, v0, Leb/o0;->workProfileStringCache:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    iget-object v1, v3, Lgl/t;->G1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iput-object v1, v0, Leb/o0;->appTimerDataSource:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    iget-object v1, v2, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object v1, v0, Leb/o0;->preferenceSettings:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    goto/16 :goto_3

    :pswitch_19
    check-cast v1, Lgl/o;

    iget-object v2, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v3, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v0, v0, Lgl/q;->H0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    new-instance v4, Lja/d;

    invoke-direct {v4, v2, v3, v0}, Lja/d;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v0, v1, Lgl/o;->e:Lgl/t;

    iget-object v1, v0, Lgl/t;->M:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/plugin/HPluginManager;

    iput-object v1, v4, Lja/d;->hPluginManager:Lcom/honeyspace/common/plugin/HPluginManager;

    iget-object v0, v0, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v0, v4, Lja/d;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    goto/16 :goto_1

    :pswitch_1a
    check-cast v1, Lgl/o;

    iget-object v5, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v2, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v2, v0, Lgl/q;->i1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v8, v0, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object v2, v0, Lgl/q;->Y0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object v2, v3, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object v2, v3, Lgl/t;->o2:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    iget-object v12, v0, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object v2, v0, Lgl/q;->D1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iget-object v2, v0, Lgl/q;->o3:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Lcom/honeyspace/ui/common/util/VibratorUtil;

    iget-object v2, v1, Lgl/o;->k:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Lja/d;

    iget-object v2, v3, Lgl/t;->h0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Lcom/honeyspace/sdk/NavigationModeSource;

    iget-object v0, v0, Lgl/q;->B1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    new-instance v0, Lka/y1;

    move-object v4, v0

    invoke-direct/range {v4 .. v17}, Lka/y1;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/ui/common/util/VibratorUtil;Lja/d;Lcom/honeyspace/sdk/NavigationModeSource;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V

    iget-object v2, v1, Lgl/o;->f:Lgl/q;

    iget-object v3, v2, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v3, v2, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v3, v1, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v3, v1, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v3, v2, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v3, v2, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v3, v1, Lgl/o;->e:Lgl/t;

    iget-object v4, v3, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v4, v2, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v4, v1, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v4, v3, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object v1, v1, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object v1, v3, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object v1, v2, Lgl/q;->c1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyActionController;

    iput-object v1, v0, Lka/y1;->honeyActionController:Lcom/honeyspace/sdk/HoneyActionController;

    iget-object v1, v3, Lgl/t;->A:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iput-object v1, v0, Lka/y1;->broadcastDispatcher:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    goto/16 :goto_3

    :pswitch_1b
    check-cast v1, Lgl/o;

    iget-object v0, v1, Lgl/o;->d:Lcom/honeyspace/common/di/HoneyCoroutineModule;

    iget-object v1, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainImmediateDispatcherFactory;->provideMainImmediateDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/di/HoneyCoroutineModule_ProvideHoneyScopeFactory;->provideHoneyScope(Lcom/honeyspace/common/di/HoneyCoroutineModule;Lkotlinx/coroutines/CoroutineDispatcher;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    goto/16 :goto_3

    :pswitch_1c
    check-cast v1, Lgl/o;

    iget-object v5, v1, Lgl/o;->a:Landroid/content/Context;

    check-cast v0, Lgl/q;

    iget-object v2, v0, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v2, v0, Lgl/q;->i1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v8, v0, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object v2, v0, Lgl/q;->J1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    iget-object v2, v0, Lgl/q;->Y0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object v2, v3, Lgl/t;->x:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object v2, v3, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object v2, v0, Lgl/q;->K1:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lcom/honeyspace/common/utils/SupportedGridStyle;

    iget-object v0, v0, Lgl/q;->B1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lcom/honeyspace/ui/common/util/TaskbarUtil;

    new-instance v0, Lra/g0;

    move-object v4, v0

    invoke-direct/range {v4 .. v14}, Lra/g0;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/common/utils/SupportedGridStyle;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V

    iget-object v2, v1, Lgl/o;->f:Lgl/q;

    iget-object v3, v2, Lgl/q;->a1:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectSpaceViewModelStoreOwner(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;)V

    iget-object v3, v2, Lgl/q;->m3:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/lifecycle/ViewModelProvider$Factory;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent_MembersInjector;->injectViewModelFactory(Lcom/honeyspace/ui/common/entity/HoneyUIComponent;Landroidx/lifecycle/ViewModelProvider$Factory;)V

    iget-object v3, v1, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyInfo;)V

    iget-object v3, v1, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyData(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyData;)V

    iget-object v3, v2, Lgl/q;->b1:Ldagger/internal/DelegateFactory;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/HoneyFactory;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyFactory(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyFactory;)V

    iget-object v3, v2, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyScreenManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneyScreenManager;)V

    iget-object v3, v1, Lgl/o;->e:Lgl/t;

    iget-object v4, v3, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/BackgroundManager;

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectBackgroundManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/BackgroundManager;)V

    iget-object v4, v2, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneySpaceInfo(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneySpaceInfo;)V

    iget-object v4, v1, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyPotScope(Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v4, v3, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectAccessibilityUtils(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iget-object v4, v1, Lgl/o;->i:Ldagger/internal/Factory;

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectUiLifecycleProvider(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljavax/inject/Provider;)V

    iget-object v4, v3, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/entity/HoneyPot_MembersInjector;->injectHoneyGeneratedComponentManager(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iget-object v4, v2, Lgl/q;->W0:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object v4, v0, Lra/g0;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object v4, v2, Lgl/q;->A1:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/HoneyWindowController;

    iput-object v4, v0, Lra/g0;->honeyWindowController:Lcom/honeyspace/sdk/HoneyWindowController;

    iget-object v4, v3, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v4, v0, Lra/g0;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v4, v3, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v4}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    iput-object v4, v0, Lra/g0;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v4, v2, Lgl/q;->D1:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iput-object v4, v0, Lra/g0;->combinedDexInfo:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iget-object v4, v2, Lgl/q;->c2:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lta/d;

    iput-object v4, v0, Lra/g0;->appscreenSALogging:Lta/d;

    new-instance v4, Lta/c;

    iget-object v6, v1, Lgl/o;->a:Landroid/content/Context;

    iget-object v1, v1, Lgl/o;->h:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, v2, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v1, v2, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/honeyspace/sdk/HoneyScreenManager;

    iget-object v1, v3, Lgl/t;->B0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    iget-object v1, v2, Lgl/q;->D1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iget-object v12, v2, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-object v5, v4

    invoke-direct/range {v5 .. v12}, Lta/c;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/sdk/source/PreferenceDataSource;)V

    iput-object v4, v0, Lra/g0;->appscreenMultiselectPanel:Lta/c;

    goto :goto_3

    :pswitch_1d
    check-cast v1, Lgl/o;

    iget-object v0, v1, Lgl/o;->a:Landroid/content/Context;

    new-instance v2, Lqf/d;

    invoke-direct {v2, v0}, Lqf/d;-><init>(Landroid/content/Context;)V

    iget-object v0, v1, Lgl/o;->b:Lcom/honeyspace/sdk/HoneyInfo;

    iput-object v0, v2, Lqf/d;->honeyInfo:Lcom/honeyspace/sdk/HoneyInfo;

    iget-object v0, v1, Lgl/o;->c:Lcom/honeyspace/sdk/HoneyData;

    iput-object v0, v2, Lqf/d;->honeyData:Lcom/honeyspace/sdk/HoneyData;

    iget-object v0, v1, Lgl/o;->f:Lgl/q;

    iget-object v0, v0, Lgl/q;->Q1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/util/BadgeInfoUpdater;

    iput-object v0, v2, Lqf/d;->badgeInfoUpdater:Lcom/honeyspace/ui/common/util/BadgeInfoUpdater;

    goto/16 :goto_0

    :goto_3
    return-object v0

    :goto_4
    if-nez v2, :cond_0

    new-instance v0, Lcom/samsung/app/honeyspace/edge/appsedge/app/viewmodel/AppsEdgeSettingViewModel;

    iget-object v1, v3, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, v3, Lgl/t;->X0:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lpi/k;

    invoke-direct {v0, v1, v2}, Lcom/samsung/app/honeyspace/edge/appsedge/app/viewmodel/AppsEdgeSettingViewModel;-><init>(Landroid/content/Context;Lpi/k;)V

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, v2}, Ljava/lang/AssertionError;-><init>(I)V

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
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
