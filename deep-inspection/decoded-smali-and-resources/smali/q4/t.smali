.class public abstract Lq4/t;
.super Lq4/i;
.source "SourceFile"


# instance fields
.field public final synthetic k:I

.field public l:Z


# direct methods
.method public constructor <init>(I)V
    .locals 2

    iput p1, p0, Lq4/t;->k:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    invoke-direct {p0}, Lq4/i;-><init>()V

    iput-boolean v1, p0, Lq4/t;->l:Z

    new-instance p1, Lf/r;

    invoke-direct {p1, p0, v0}, Lf/r;-><init>(Landroidx/activity/i;I)V

    invoke-virtual {p0, p1}, Landroidx/activity/i;->addOnContextAvailableListener(Lb/b;)V

    return-void

    :cond_0
    invoke-direct {p0}, Lq4/i;-><init>()V

    iput-boolean v1, p0, Lq4/t;->l:Z

    new-instance p1, Lf/r;

    const/4 v0, 0x6

    invoke-direct {p1, p0, v0}, Lf/r;-><init>(Landroidx/activity/i;I)V

    invoke-virtual {p0, p1}, Landroidx/activity/i;->addOnContextAvailableListener(Lb/b;)V

    return-void

    :cond_1
    invoke-direct {p0}, Lq4/i;-><init>()V

    iput-boolean v1, p0, Lq4/t;->l:Z

    new-instance p1, Lf/r;

    const/4 v0, 0x5

    invoke-direct {p1, p0, v0}, Lf/r;-><init>(Landroidx/activity/i;I)V

    invoke-virtual {p0, p1}, Landroidx/activity/i;->addOnContextAvailableListener(Lb/b;)V

    return-void

    :cond_2
    invoke-direct {p0}, Lq4/i;-><init>()V

    iput-boolean v1, p0, Lq4/t;->l:Z

    new-instance p1, Lf/r;

    const/4 v0, 0x4

    invoke-direct {p1, p0, v0}, Lf/r;-><init>(Landroidx/activity/i;I)V

    invoke-virtual {p0, p1}, Landroidx/activity/i;->addOnContextAvailableListener(Lb/b;)V

    return-void
.end method


# virtual methods
.method public final h()V
    .locals 2

    iget v0, p0, Lq4/t;->k:I

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    iget-boolean v0, p0, Lq4/t;->l:Z

    if-nez v0, :cond_0

    iput-boolean v1, p0, Lq4/t;->l:Z

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldagger/hilt/internal/GeneratedComponentManagerHolder;

    invoke-interface {v0}, Ldagger/hilt/internal/GeneratedComponentManager;->generatedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lq4/y;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;

    check-cast v0, Lgl/i;

    iget-object v0, v0, Lgl/i;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->x:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iput-object v1, p0, Lq4/i;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object v1, v0, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v1, p0, Lq4/i;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v1, v0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object v1, p0, Lq4/i;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget-object v0, v0, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/log/SALogging;

    iput-object v0, p0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->saLogging:Lcom/honeyspace/common/log/SALogging;

    :cond_0
    return-void

    :pswitch_1
    iget-boolean v0, p0, Lq4/t;->l:Z

    if-nez v0, :cond_1

    iput-boolean v1, p0, Lq4/t;->l:Z

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldagger/hilt/internal/GeneratedComponentManagerHolder;

    invoke-interface {v0}, Ldagger/hilt/internal/GeneratedComponentManager;->generatedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lq4/v;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;

    check-cast v0, Lgl/i;

    iget-object v0, v0, Lgl/i;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->x:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iput-object v1, p0, Lq4/i;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object v1, v0, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v1, p0, Lq4/i;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v1, v0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object v1, p0, Lq4/i;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget-object v0, v0, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object v0, p0, Lcom/android/homescreen/settings/HomeModeChangeActivity;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    :cond_1
    return-void

    :pswitch_2
    iget-boolean v0, p0, Lq4/t;->l:Z

    if-nez v0, :cond_2

    iput-boolean v1, p0, Lq4/t;->l:Z

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldagger/hilt/internal/GeneratedComponentManagerHolder;

    invoke-interface {v0}, Ldagger/hilt/internal/GeneratedComponentManager;->generatedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lq4/q;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;

    check-cast v0, Lgl/i;

    iget-object v0, v0, Lgl/i;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->x:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iput-object v1, p0, Lq4/i;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object v1, v0, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v1, p0, Lq4/i;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v1, v0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object v1, p0, Lq4/i;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget-object v1, v0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq8/g;

    iput-object v1, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->honeySpaceComponentManager:Lq8/g;

    iget-object v1, v0, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/log/SALogging;

    iput-object v1, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->saLogging:Lcom/honeyspace/common/log/SALogging;

    iget-object v0, v0, Lgl/t;->w:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object v0, p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    :cond_2
    return-void

    :goto_0
    iget-boolean v0, p0, Lq4/t;->l:Z

    if-nez v0, :cond_3

    iput-boolean v1, p0, Lq4/t;->l:Z

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldagger/hilt/internal/GeneratedComponentManagerHolder;

    invoke-interface {v0}, Ldagger/hilt/internal/GeneratedComponentManager;->generatedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lq4/g0;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;

    check-cast v0, Lgl/i;

    iget-object v0, v0, Lgl/i;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->x:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iput-object v1, p0, Lq4/i;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iget-object v1, v0, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v1, p0, Lq4/i;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object v1, v0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object v1, p0, Lq4/i;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget-object v1, v0, Lgl/t;->N0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    iput-object v1, p0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->minusOnePageUtils:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    iget-object v1, v0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v1}, Lcom/honeyspace/common/di/CoroutineModule_ProvideIoDispatcherFactory;->provideIoDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    iput-object v1, p0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v0, v0, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/log/SALogging;

    iput-object v0, p0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->saLogging:Lcom/honeyspace/common/log/SALogging;

    :cond_3
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
