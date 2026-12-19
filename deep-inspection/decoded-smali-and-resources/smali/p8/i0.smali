.class public final Lp8/i0;
.super Lp8/y;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final j:Ljava/lang/String;

.field public final k:Lp8/z;

.field public final l:Lp8/z;

.field public final m:Lp8/z;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "generatedComponentManager"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lp8/y;-><init>(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V

    const-string p1, "HPluginFolderController"

    iput-object p1, p0, Lp8/i0;->j:Ljava/lang/String;

    new-instance p1, Lp8/z;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lp8/z;-><init>(Lp8/i0;I)V

    iput-object p1, p0, Lp8/i0;->k:Lp8/z;

    new-instance p1, Lp8/z;

    const/4 v0, 0x1

    invoke-direct {p1, p0, v0}, Lp8/z;-><init>(Lp8/i0;I)V

    iput-object p1, p0, Lp8/i0;->l:Lp8/z;

    new-instance p1, Lp8/z;

    const/4 v0, 0x2

    invoke-direct {p1, p0, v0}, Lp8/z;-><init>(Lp8/i0;I)V

    iput-object p1, p0, Lp8/i0;->m:Lp8/z;

    return-void
.end method


# virtual methods
.method public final d(Lcom/sec/android/app/launcher/plugins/Plugin;)V
    .locals 6

    const-string v0, "plugin"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lp8/y;->d(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onPluginConnected : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/folder/FolderFlexibleGrid;

    iget-object v1, p0, Lp8/y;->i:Ljava/util/HashMap;

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lp8/x;

    invoke-direct {v4, p1}, Lp8/x;-><init>(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Lcom/sec/android/app/launcher/plugins/folder/FolderFlexibleGrid;

    iget-object v1, p0, Lp8/i0;->k:Lp8/z;

    invoke-interface {p1, v1}, Lcom/sec/android/app/launcher/plugins/folder/FolderFlexibleGrid;->setup(Ljava/util/function/Consumer;)V

    iget-object v1, p0, Lp8/i0;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getCoverMainSync()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_0

    move v0, v2

    :cond_0
    invoke-interface {p1, v0}, Lcom/sec/android/app/launcher/plugins/folder/FolderFlexibleGrid;->setEnabled(Z)V

    iget-object v0, p0, Lp8/y;->h:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lp8/y;->c()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getFolderGrid()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->x:I

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getFolderGrid()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v5

    invoke-interface {v5}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->y:I

    invoke-interface {p1, v4, v5}, Lcom/sec/android/app/launcher/plugins/folder/FolderFlexibleGrid;->setCurrentFolderGrid(II)V

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getFolderGrid()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-static {p1, v2}, Lkotlinx/coroutines/flow/FlowKt;->drop(Lkotlinx/coroutines/flow/Flow;I)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance v1, Lp8/e0;

    invoke-direct {v1, p0, v3}, Lp8/e0;-><init>(Lp8/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {p0, v0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    goto :goto_0

    :cond_1
    const-string p0, "commonSettingsDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_2
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/folder/FolderLayoutInfo;

    if-eqz v0, :cond_3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, Lp8/x;

    invoke-direct {v2, p1}, Lp8/x;-><init>(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Lcom/sec/android/app/launcher/plugins/folder/FolderLayoutInfo;

    new-instance v0, Lp8/f0;

    invoke-direct {v0}, Lp8/f0;-><init>()V

    iget-object p0, p0, Lp8/i0;->l:Lp8/z;

    invoke-interface {p1, p0, v0}, Lcom/sec/android/app/launcher/plugins/folder/FolderLayoutInfo;->setup(Ljava/util/function/Consumer;Lcom/sec/android/app/launcher/plugins/folder/FolderLayoutInfo$ProfileInfo;)V

    goto :goto_0

    :cond_3
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/folder/FolderSettingPlugin;

    if-eqz v0, :cond_4

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, Lp8/x;

    invoke-direct {v2, p1}, Lp8/x;-><init>(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Lcom/sec/android/app/launcher/plugins/folder/FolderSettingPlugin;

    iget-object p0, p0, Lp8/i0;->m:Lp8/z;

    invoke-interface {p1, p0}, Lcom/sec/android/app/launcher/plugins/folder/FolderSettingPlugin;->setup(Ljava/util/function/Consumer;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public final e(Lcom/sec/android/app/launcher/plugins/Plugin;)V
    .locals 2

    const-string v0, "plugin"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lp8/y;->e(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onPluginDisconnected : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/folder/FolderFlexibleGrid;

    iget-object p0, p0, Lp8/y;->i:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/folder/FolderLayoutInfo;

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    instance-of p1, p1, Lcom/sec/android/app/launcher/plugins/folder/FolderSettingPlugin;

    if-eqz p1, :cond_2

    const/4 p1, 0x2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    :goto_0
    return-void
.end method

.method public final f(I)V
    .locals 6

    iget-object v0, p0, Lp8/y;->h:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lp8/c0;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Lp8/c0;-><init>(Lp8/i0;ILkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lp8/i0;->j:Ljava/lang/String;

    return-object p0
.end method
