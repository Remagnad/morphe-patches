.class public abstract Lhc/e;
.super Lcom/honeyspace/ui/common/entity/HoneyPot;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/sdk/HoneySharedData;

.field public final h:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

.field public i:Lic/a;

.field public j:Lkotlinx/coroutines/Job;

.field public final k:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "combinedDexInfo"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-direct {p0, p1, v0, v1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;ILkotlin/jvm/internal/f;)V

    iput-object p2, p0, Lhc/e;->e:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p3, p0, Lhc/e;->h:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    new-instance p1, Lhc/c;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p0}, Lhc/c;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lhc/e;->k:Lmm/j;

    return-void
.end method


# virtual methods
.method public abstract a(Z)V
.end method

.method public final b()V
    .locals 1

    iget-object v0, p0, Lhc/e;->h:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lhc/e;->k:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Lhc/e;->a(Z)V

    :cond_1
    return-void
.end method

.method public onCreate()V
    .locals 0

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onCreate()V

    return-void
.end method

.method public onViewCreated()V
    .locals 4

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onViewCreated()V

    iget-object v0, p0, Lhc/e;->k:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0, v1}, Lhc/e;->a(Z)V

    iget-object v1, p0, Lhc/e;->j:Lkotlinx/coroutines/Job;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-interface {v1}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lhc/e;->j:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_1

    const/4 v3, 0x1

    invoke-static {v1, v2, v3, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    goto :goto_1

    :cond_1
    const-string p0, "monitoringJob"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    :goto_1
    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz v0, :cond_3

    new-instance v1, Lhc/d;

    invoke-direct {v1, p0, v2}, Lhc/d;-><init>(Lhc/e;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lhc/e;->j:Lkotlinx/coroutines/Job;

    return-void

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "launcherShowing not valid"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
