.class public final Lf/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lb/b;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroidx/activity/i;


# direct methods
.method public synthetic constructor <init>(Landroidx/activity/i;I)V
    .locals 0

    iput p2, p0, Lf/r;->a:I

    iput-object p1, p0, Lf/r;->b:Landroidx/activity/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;)V
    .locals 2

    iget p1, p0, Lf/r;->a:I

    const/4 v0, 0x1

    iget-object p0, p0, Lf/r;->b:Landroidx/activity/i;

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    check-cast p0, Lhl/i;

    iget-boolean p1, p0, Lhl/i;->i:Z

    if-nez p1, :cond_0

    iput-boolean v0, p0, Lhl/i;->i:Z

    invoke-virtual {p0}, Lhl/i;->generatedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lhl/h;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;

    check-cast p1, Lgl/i;

    iget-object p1, p1, Lgl/i;->a:Lgl/t;

    iget-object v0, p1, Lgl/t;->P:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh8/y2;

    iput-object v0, p0, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;->honeySpaceManagerContainer:Lh8/y2;

    iget-object v0, p1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object v0, p0, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget-object v0, p1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/BackgroundManager;

    iput-object v0, p0, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    iget-object p1, p1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object p1, p0, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;->componentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    :cond_0
    return-void

    :pswitch_1
    check-cast p0, Lgl/b0;

    iget-boolean p1, p0, Lgl/b0;->i:Z

    if-nez p1, :cond_1

    iput-boolean v0, p0, Lgl/b0;->i:Z

    invoke-virtual {p0}, Lgl/b0;->generatedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lgl/p0;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sec/android/app/launcher/Launcher;

    check-cast p1, Lgl/i;

    iget-object p1, p1, Lgl/i;->a:Lgl/t;

    iget-object v0, p1, Lgl/t;->P:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh8/y2;

    iput-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->honeySpaceManagerContainer:Lh8/y2;

    iget-object v0, p1, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v0, p1, Lgl/t;->z2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx8/h;

    iput-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->secondaryLauncherService:Lx8/h;

    iget-object v0, p1, Lgl/t;->A2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvl/b;

    iput-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->taskSwitcherEventHandler:Lvl/b;

    iget-object v0, p1, Lgl/t;->B2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lol/c;

    iput-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->moreTaskEventHandler:Lol/c;

    iget-object v0, p1, Lgl/t;->C2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lql/c;

    iput-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->previewWindowEventHandler:Lql/c;

    iget-object v0, p1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/BackgroundManager;

    iput-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    iget-object v0, p1, Lgl/t;->G2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/performance/PerformanceManager;

    iput-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->performanceManager:Lcom/honeyspace/common/performance/PerformanceManager;

    iget-object v0, p1, Lgl/t;->A:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iput-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->broadcastDispatcher:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    iget-object v0, p1, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-object v0, p1, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/log/SALogging;

    iput-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->saLogging:Lcom/honeyspace/common/log/SALogging;

    iget-object v0, p1, Lgl/t;->o2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    iput-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->workProfileStringCache:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    iget-object v0, p1, Lgl/t;->H2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lq4/k0;

    iput-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->settingSALogging:Lq4/k0;

    iget-object p1, p1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object p1, p0, Lcom/sec/android/app/launcher/Launcher;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    :cond_1
    return-void

    :pswitch_2
    check-cast p0, Lgl/a0;

    iget-boolean p1, p0, Lgl/a0;->i:Z

    if-nez p1, :cond_2

    iput-boolean v0, p0, Lgl/a0;->i:Z

    invoke-virtual {p0}, Lgl/a0;->generatedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lgl/h;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sec/android/app/launcher/AddItemActivity;

    check-cast p1, Lgl/i;

    iget-object p1, p1, Lgl/i;->a:Lgl/t;

    iget-object v0, p1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget-object v0, p1, Lgl/t;->D:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iput-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->shortcutDataSource:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    new-instance v0, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;-><init>()V

    iput-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->samsungWidgetSupportedSpans:Lcom/honeyspace/ui/common/widget/SamsungWidgetSupportedSpans;

    iget-object v0, p1, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v0, p0, Lcom/sec/android/app/launcher/AddItemActivity;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object p1, p1, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/common/log/SALogging;

    iput-object p1, p0, Lcom/sec/android/app/launcher/AddItemActivity;->saLogging:Lcom/honeyspace/common/log/SALogging;

    :cond_2
    return-void

    :pswitch_3
    check-cast p0, Lkk/e;

    iget-boolean p1, p0, Lkk/e;->i:Z

    if-nez p1, :cond_3

    iput-boolean v0, p0, Lkk/e;->i:Z

    invoke-virtual {p0}, Lkk/e;->generatedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkk/c;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/app/honeyspace/edge/fromrecent/FromRecentActivity;

    check-cast p1, Lgl/i;

    iget-object p1, p1, Lgl/i;->a:Lgl/t;

    iget-object v0, p1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/FromRecentActivity;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget-object v0, p1, Lgl/t;->X0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lpi/k;

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/FromRecentActivity;->settingUtils:Lpi/k;

    iget-object v0, p1, Lgl/t;->N1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmi/e;

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/FromRecentActivity;->reflectionContainer:Lmi/e;

    iget-object p1, p1, Lgl/t;->P1:Ljavax/inject/Provider;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lli/c;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/fromrecent/FromRecentActivity;->runningTaskStateChecker:Lli/c;

    :cond_3
    return-void

    :pswitch_4
    check-cast p0, Lbi/u;

    iget-boolean p1, p0, Lbi/u;->i:Z

    if-nez p1, :cond_4

    iput-boolean v0, p0, Lbi/u;->i:Z

    invoke-virtual {p0}, Lbi/u;->generatedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lbi/s;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/DeletePairAppActivity;

    check-cast p1, Lgl/i;

    iget-object p1, p1, Lgl/i;->a:Lgl/t;

    iget-object p1, p1, Lgl/t;->U0:Ljavax/inject/Provider;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lti/w;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/DeletePairAppActivity;->dbHelper:Lti/w;

    :cond_4
    return-void

    :pswitch_5
    check-cast p0, Lbi/t;

    iget-boolean p1, p0, Lbi/t;->i:Z

    if-nez p1, :cond_5

    iput-boolean v0, p0, Lbi/t;->i:Z

    invoke-virtual {p0}, Lbi/t;->generatedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lbi/k;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;

    check-cast p1, Lgl/i;

    iget-object p1, p1, Lgl/i;->a:Lgl/t;

    iget-object v0, p1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget-object v0, p1, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v0, p1, Lgl/t;->X0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lpi/k;

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;->settingUtils:Lpi/k;

    iget-object v0, p1, Lgl/t;->W0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwi/a;

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;->preferencesHelper:Lwi/a;

    iget-object v0, p1, Lgl/t;->Q1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgi/a;

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;->appLauncher:Lgi/a;

    iget-object p1, p1, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    :cond_5
    return-void

    :pswitch_6
    check-cast p0, Lca/k;

    iget-boolean p1, p0, Lca/k;->i:Z

    if-nez p1, :cond_6

    iput-boolean v0, p0, Lca/k;->i:Z

    invoke-virtual {p0}, Lca/k;->generatedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lca/w;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/search/ui/setting/SearchMainSettingActivity;

    check-cast p1, Lgl/i;

    iget-object p1, p1, Lgl/i;->a:Lgl/t;

    iget-object v0, p1, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v0, p0, Lcom/honeyspace/search/ui/setting/SearchMainSettingActivity;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v0, p1, Lgl/t;->T1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf9/s;

    iput-object v0, p0, Lcom/honeyspace/search/ui/setting/SearchMainSettingActivity;->foldStateManager:Lf9/s;

    iget-object p1, p1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/BackgroundManager;

    iput-object p1, p0, Lcom/honeyspace/search/ui/setting/SearchMainSettingActivity;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    :cond_6
    return-void

    :pswitch_7
    check-cast p0, Lca/j;

    iget-boolean p1, p0, Lca/j;->i:Z

    if-nez p1, :cond_7

    iput-boolean v0, p0, Lca/j;->i:Z

    invoke-virtual {p0}, Lca/j;->generatedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lca/r;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/search/ui/setting/SearchLocationSettingActivity;

    check-cast p1, Lgl/i;

    iget-object p1, p1, Lgl/i;->a:Lgl/t;

    iget-object v0, p1, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v0, p0, Lcom/honeyspace/search/ui/setting/SearchLocationSettingActivity;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v0, p1, Lgl/t;->T1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf9/s;

    iput-object v0, p0, Lcom/honeyspace/search/ui/setting/SearchLocationSettingActivity;->foldStateManager:Lf9/s;

    iget-object p1, p1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/BackgroundManager;

    iput-object p1, p0, Lcom/honeyspace/search/ui/setting/SearchLocationSettingActivity;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    :cond_7
    return-void

    :pswitch_8
    check-cast p0, Lba/a;

    iget-boolean p1, p0, Lba/a;->i:Z

    if-nez p1, :cond_8

    iput-boolean v0, p0, Lba/a;->i:Z

    invoke-virtual {p0}, Lba/a;->generatedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lba/i;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/search/ui/honeypot/presentation/privacy/SearchPrivacyPermissionActivity;

    check-cast p1, Lgl/i;

    iget-object p1, p1, Lgl/i;->a:Lgl/t;

    iget-object p1, p1, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/privacy/SearchPrivacyPermissionActivity;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    :cond_8
    return-void

    :pswitch_9
    check-cast p0, Lr9/e;

    iget-boolean p1, p0, Lr9/e;->i:Z

    if-nez p1, :cond_9

    iput-boolean v0, p0, Lr9/e;->i:Z

    invoke-virtual {p0}, Lr9/e;->generatedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr9/c;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/search/ui/honeypot/presentation/DexSearchTipCardDialogLaunchActivity;

    check-cast p1, Lgl/i;

    iget-object p1, p1, Lgl/i;->a:Lgl/t;

    iget-object v0, p1, Lgl/t;->u0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf9/p1;

    iput-object v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/DexSearchTipCardDialogLaunchActivity;->searchableManager:Lf9/p1;

    iget-object p1, p1, Lgl/t;->j0:Ljavax/inject/Provider;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lf9/k2;

    iput-object p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/DexSearchTipCardDialogLaunchActivity;->tipCardDataManager:Lf9/k2;

    :cond_9
    return-void

    :pswitch_a
    check-cast p0, Lr9/d;

    iget-boolean p1, p0, Lr9/d;->i:Z

    if-nez p1, :cond_a

    iput-boolean v0, p0, Lr9/d;->i:Z

    invoke-virtual {p0}, Lr9/d;->generatedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lr9/a;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/search/ui/honeypot/presentation/DexSearchPermissionDialogLaunchActivity;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_a
    return-void

    :pswitch_b
    check-cast p0, Lx8/e;

    iget-boolean p1, p0, Lx8/e;->i:Z

    if-nez p1, :cond_b

    iput-boolean v0, p0, Lx8/e;->i:Z

    invoke-virtual {p0}, Lx8/e;->generatedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lx8/i;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/dexservice/SecondaryLauncher;

    check-cast p1, Lgl/i;

    iget-object p1, p1, Lgl/i;->a:Lgl/t;

    iget-object v0, p1, Lgl/t;->P:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh8/y2;

    iput-object v0, p0, Lcom/honeyspace/dexservice/SecondaryLauncher;->honeySpaceManagerContainer:Lh8/y2;

    iget-object v0, p1, Lgl/t;->q:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/utils/DisplayHelper;

    iput-object v0, p0, Lcom/honeyspace/dexservice/SecondaryLauncher;->displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;

    iget-object v0, p1, Lgl/t;->i0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    iput-object v0, p0, Lcom/honeyspace/dexservice/SecondaryLauncher;->dexModeHelper:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    iget-object p1, p1, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {p1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/dexservice/SecondaryLauncher;->mainDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    :cond_b
    return-void

    :pswitch_c
    check-cast p0, Lx4/b;

    iget-boolean p1, p0, Lx4/b;->i:Z

    if-nez p1, :cond_c

    iput-boolean v0, p0, Lx4/b;->i:Z

    invoke-virtual {p0}, Lx4/b;->generatedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lx4/h;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/quickstep/RecentsSettingsActivity;

    check-cast p1, Lgl/i;

    iget-object p1, p1, Lgl/i;->a:Lgl/t;

    iget-object p1, p1, Lgl/t;->h2:Ljavax/inject/Provider;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/recents/OverviewEventHandler;

    iput-object p1, p0, Lcom/android/quickstep/RecentsSettingsActivity;->overviewEventHandler:Lcom/honeyspace/recents/OverviewEventHandler;

    :cond_c
    return-void

    :pswitch_d
    check-cast p0, Lx4/a;

    iget-boolean p1, p0, Lx4/a;->i:Z

    if-nez p1, :cond_d

    iput-boolean v0, p0, Lx4/a;->i:Z

    invoke-virtual {p0}, Lx4/a;->generatedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lx4/g;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/quickstep/RecentsActivity;

    check-cast p1, Lgl/i;

    iget-object p1, p1, Lgl/i;->a:Lgl/t;

    iget-object v0, p1, Lgl/t;->P:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh8/y2;

    iput-object v0, p0, Lcom/android/quickstep/RecentsActivity;->honeySpaceManagerContainer:Lh8/y2;

    iget-object v0, p1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/BackgroundManager;

    iput-object v0, p0, Lcom/android/quickstep/RecentsActivity;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    iget-object v0, p1, Lgl/t;->i0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    iput-object v0, p0, Lcom/android/quickstep/RecentsActivity;->dexModeHelper:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    iget-object v0, p1, Lgl/t;->h2:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/recents/OverviewEventHandler;

    iput-object v0, p0, Lcom/android/quickstep/RecentsActivity;->overviewEventHandler:Lcom/honeyspace/recents/OverviewEventHandler;

    iget-object v0, p1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object v0, p0, Lcom/android/quickstep/RecentsActivity;->componentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget-object v0, p1, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v0, p0, Lcom/android/quickstep/RecentsActivity;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object p1, p1, Lgl/t;->E:Ldagger/internal/DelegateFactory;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p1, p0, Lcom/android/quickstep/RecentsActivity;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    :cond_d
    return-void

    :pswitch_e
    check-cast p0, Lq4/t;

    invoke-virtual {p0}, Lq4/t;->h()V

    return-void

    :pswitch_f
    check-cast p0, Lq4/t;

    invoke-virtual {p0}, Lq4/t;->h()V

    return-void

    :pswitch_10
    check-cast p0, Lq4/t;

    invoke-virtual {p0}, Lq4/t;->h()V

    return-void

    :pswitch_11
    check-cast p0, Lq4/t;

    invoke-virtual {p0}, Lq4/t;->h()V

    return-void

    :pswitch_12
    check-cast p0, Lq4/s;

    iget-boolean p1, p0, Lq4/s;->l:Z

    if-nez p1, :cond_e

    iput-boolean v0, p0, Lq4/s;->l:Z

    invoke-virtual {p0}, Lq4/s;->generatedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lq4/m;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/homescreen/settings/BnrSetupActivity;

    check-cast p1, Lgl/i;

    iget-object p1, p1, Lgl/i;->a:Lgl/t;

    iget-object v0, p1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object v0, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget-object p1, p1, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/common/log/SALogging;

    iput-object p1, p0, Lcom/android/homescreen/settings/BnrSetupActivity;->saLogging:Lcom/honeyspace/common/log/SALogging;

    :cond_e
    return-void

    :pswitch_13
    check-cast p0, Lq4/r;

    invoke-virtual {p0}, Lq4/r;->h()V

    return-void

    :pswitch_14
    check-cast p0, Landroidx/appcompat/app/a;

    invoke-virtual {p0}, Landroidx/appcompat/app/a;->getDelegate()Lf/w;

    move-result-object p1

    invoke-virtual {p1}, Lf/w;->c()V

    invoke-virtual {p0}, Landroidx/activity/i;->getSavedStateRegistry()Lh3/d;

    move-result-object p0

    const-string v0, "androidx:appcompat"

    invoke-virtual {p0, v0}, Lh3/d;->a(Ljava/lang/String;)Landroid/os/Bundle;

    invoke-virtual {p1}, Lf/w;->f()V

    return-void

    :goto_0
    check-cast p0, Lsl/c;

    iget-boolean p1, p0, Lsl/c;->i:Z

    if-nez p1, :cond_f

    iput-boolean v0, p0, Lsl/c;->i:Z

    invoke-virtual {p0}, Lsl/c;->generatedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lsl/e;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sec/android/app/launcher/search/SearchActivity;

    check-cast p1, Lgl/i;

    iget-object p1, p1, Lgl/i;->a:Lgl/t;

    iget-object v0, p1, Lgl/t;->P:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh8/y2;

    iput-object v0, p0, Lcom/sec/android/app/launcher/search/SearchActivity;->honeySpaceManagerContainer:Lh8/y2;

    iget-object v0, p1, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v0, p0, Lcom/sec/android/app/launcher/search/SearchActivity;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v0, p1, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/BackgroundManager;

    iput-object v0, p0, Lcom/sec/android/app/launcher/search/SearchActivity;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    new-instance v0, Ly8/b;

    iget-object v1, p1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-direct {v0, v1}, Ly8/b;-><init>(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iput-object v0, p0, Lcom/sec/android/app/launcher/search/SearchActivity;->oneUiSpaceAccessor:Ly8/b;

    iget-object p1, p1, Lgl/t;->u0:Ljavax/inject/Provider;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lf9/p1;

    iput-object p1, p0, Lcom/sec/android/app/launcher/search/SearchActivity;->searchableManager:Lf9/p1;

    :cond_f
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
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
