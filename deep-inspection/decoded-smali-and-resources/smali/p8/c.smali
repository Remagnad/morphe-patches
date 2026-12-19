.class public final Lp8/c;
.super Lp8/y;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final j:Ljava/lang/String;

.field public final k:Lcom/android/systemui/shared/condition/d;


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

    const-string p1, "HPluginAppScreenController"

    iput-object p1, p0, Lp8/c;->j:Ljava/lang/String;

    new-instance p1, Lcom/android/systemui/shared/condition/d;

    const/4 v0, 0x3

    invoke-direct {p1, v0, p0}, Lcom/android/systemui/shared/condition/d;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lp8/c;->k:Lcom/android/systemui/shared/condition/d;

    return-void
.end method


# virtual methods
.method public final d(Lcom/sec/android/app/launcher/plugins/Plugin;)V
    .locals 5

    const-string v0, "plugin"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lp8/y;->d(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lp8/y;->i:Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lp8/x;

    invoke-direct {v3, p1}, Lp8/x;-><init>(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;

    iget-object v0, p0, Lp8/c;->k:Lcom/android/systemui/shared/condition/d;

    invoke-interface {p1, v0}, Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;->setup(Ljava/util/function/Consumer;)V

    iget-object p1, p0, Lp8/y;->h:Lkotlinx/coroutines/CoroutineScope;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lp8/y;->c()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-static {v2, v1}, Lkotlinx/coroutines/flow/FlowKt;->drop(Lkotlinx/coroutines/flow/Flow;I)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    new-instance v2, Lp8/b;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v2, p0, v3, v4}, Lp8/b;-><init>(Lcom/honeyspace/common/log/LogTag;Lkotlin/coroutines/Continuation;I)V

    invoke-static {v1, v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->flowCombine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {p0, p1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public final e(Lcom/sec/android/app/launcher/plugins/Plugin;)V
    .locals 2

    const-string v0, "plugin"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lp8/y;->i:Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-super {p0, p1}, Lp8/y;->e(Lcom/sec/android/app/launcher/plugins/Plugin;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lp8/c;->j:Ljava/lang/String;

    return-object p0
.end method
