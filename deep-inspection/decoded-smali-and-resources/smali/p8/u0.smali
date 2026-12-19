.class public final Lp8/u0;
.super Lp8/y;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final j:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

.field public final k:Landroid/content/Context;

.field public final l:Ljava/lang/String;

.field public m:Lkotlinx/coroutines/Job;

.field public n:Lkotlinx/coroutines/Job;

.field public o:Lkotlinx/coroutines/Job;

.field public p:Ljava/util/function/Consumer;

.field public final q:Lp8/j0;

.field public final r:Lp8/j0;

.field public final s:Lp8/k0;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;Landroid/content/Context;)V
    .locals 1
    .param p2    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "generatedComponentManager"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lp8/y;-><init>(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    iput-object p1, p0, Lp8/u0;->j:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object p2, p0, Lp8/u0;->k:Landroid/content/Context;

    const-string p1, "HPluginHomeScreenController"

    iput-object p1, p0, Lp8/u0;->l:Ljava/lang/String;

    new-instance p1, Lp8/j0;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lp8/j0;-><init>(Lp8/u0;I)V

    iput-object p1, p0, Lp8/u0;->q:Lp8/j0;

    new-instance p1, Lp8/j0;

    const/4 v0, 0x1

    invoke-direct {p1, p0, v0}, Lp8/j0;-><init>(Lp8/u0;I)V

    iput-object p1, p0, Lp8/u0;->r:Lp8/j0;

    new-instance p1, Lp8/k0;

    invoke-direct {p1, p2, p0}, Lp8/k0;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lp8/u0;->s:Lp8/k0;

    return-void
.end method


# virtual methods
.method public final d(Lcom/sec/android/app/launcher/plugins/Plugin;)V
    .locals 6

    const-string v0, "plugin"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "plugin onPluginConnected = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lp8/y;->d(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;

    iget-object v1, p0, Lp8/y;->i:Ljava/util/HashMap;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Lp8/x;

    invoke-direct {v5, p1}, Lp8/x;-><init>(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    invoke-virtual {v1, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;

    iget-object v1, p0, Lp8/u0;->q:Lp8/j0;

    invoke-interface {p1, v1}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->setup(Ljava/util/function/Consumer;)V

    invoke-virtual {p0}, Lp8/u0;->f()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getCoverMainSync()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-ne v1, v3, :cond_0

    move v0, v3

    :cond_0
    if-eqz v0, :cond_1

    invoke-interface {p1}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;->disablePreference()V

    :cond_1
    iget-object p1, p0, Lp8/y;->h:Lkotlinx/coroutines/CoroutineScope;

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Lp8/y;->c()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlinx/coroutines/flow/FlowKt;->drop(Lkotlinx/coroutines/flow/Flow;I)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    new-instance v4, Lp8/b;

    invoke-direct {v4, p0, v2, v3}, Lp8/b;-><init>(Lcom/honeyspace/common/log/LogTag;Lkotlin/coroutines/Continuation;I)V

    invoke-static {v1, v0, v4}, Lkotlinx/coroutines/flow/FlowKt;->flowCombine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lp8/u0;->m:Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Lp8/u0;->f()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getCoverMainSync()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->drop(Lkotlinx/coroutines/flow/Flow;I)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_2

    new-instance v1, Lp8/s0;

    invoke-direct {v1, p0, v2}, Lp8/s0;-><init>(Lp8/u0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0, p1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    move-result-object v2

    :cond_2
    iput-object v2, p0, Lp8/u0;->n:Lkotlinx/coroutines/Job;

    goto :goto_0

    :cond_3
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/home/ExpandableHotseat;

    if-eqz v0, :cond_4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, Lp8/x;

    invoke-direct {v2, p1}, Lp8/x;-><init>(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Lcom/sec/android/app/launcher/plugins/home/ExpandableHotseat;

    iget-object p0, p0, Lp8/u0;->r:Lp8/j0;

    invoke-interface {p1, p0}, Lcom/sec/android/app/launcher/plugins/home/ExpandableHotseat;->setup(Ljava/util/function/Consumer;)V

    goto :goto_0

    :cond_4
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/finderaccess/FinderAccessPlugin;

    if-eqz v0, :cond_5

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v4, Lp8/x;

    invoke-direct {v4, p1}, Lp8/x;-><init>(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    invoke-virtual {v1, v0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Lcom/sec/android/app/launcher/plugins/finderaccess/FinderAccessPlugin;

    invoke-virtual {p0}, Lp8/u0;->f()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getShowNotificationPanel()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-interface {p1, v0}, Lcom/sec/android/app/launcher/plugins/finderaccess/FinderAccessPlugin;->onExpandPanelSettingChanged(Z)V

    iget-object v0, p0, Lp8/u0;->s:Lp8/k0;

    invoke-interface {p1, v0, v3}, Lcom/sec/android/app/launcher/plugins/finderaccess/FinderAccessPlugin;->setup(Ljava/util/function/BiConsumer;Z)V

    iget-object p1, p0, Lp8/y;->h:Lkotlinx/coroutines/CoroutineScope;

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Lp8/u0;->f()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getShowNotificationPanel()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->drop(Lkotlinx/coroutines/flow/Flow;I)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    new-instance v1, Lp8/t0;

    invoke-direct {v1, p0, v2}, Lp8/t0;-><init>(Lp8/u0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lp8/u0;->o:Lkotlinx/coroutines/Job;

    :cond_5
    :goto_0
    return-void
.end method

.method public final e(Lcom/sec/android/app/launcher/plugins/Plugin;)V
    .locals 4

    const-string v0, "plugin"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "plugin onPluginDisconnected = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;

    iget-object v1, p0, Lp8/y;->i:Ljava/util/HashMap;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lp8/u0;->m:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_0

    invoke-static {v0, v3, v2, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iput-object v3, p0, Lp8/u0;->m:Lkotlinx/coroutines/Job;

    iget-object v0, p0, Lp8/u0;->n:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_1

    invoke-static {v0, v3, v2, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_1
    iput-object v3, p0, Lp8/u0;->n:Lkotlinx/coroutines/Job;

    goto :goto_0

    :cond_2
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/home/ExpandableHotseat;

    if-eqz v0, :cond_3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/finderaccess/FinderAccessPlugin;

    if-eqz v0, :cond_5

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lp8/u0;->o:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_4

    invoke-static {v0, v3, v2, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_4
    iput-object v3, p0, Lp8/u0;->o:Lkotlinx/coroutines/Job;

    :cond_5
    :goto_0
    invoke-super {p0, p1}, Lp8/y;->e(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    return-void
.end method

.method public final f()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lp8/u0;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "commonSettingsDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lp8/u0;->l:Ljava/lang/String;

    return-object p0
.end method
