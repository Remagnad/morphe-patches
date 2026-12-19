.class public final Lq8/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lq8/k;

.field public final h:Ljavax/inject/Provider;

.field public final i:Ljava/util/Map;

.field public final j:Ljava/lang/String;

.field public final k:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final l:Lkotlinx/coroutines/flow/StateFlow;

.field public m:Lq8/l;

.field public final n:Ljava/util/HashMap;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lq8/k;Ljavax/inject/Provider;Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lq8/k;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent$Builder;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/sdk/source/PreferenceDataSource;",
            ">;>;)V"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "applicationScope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spaceSession"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpaceComponentProvider"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferences"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lq8/g;->e:Lq8/k;

    iput-object p3, p0, Lq8/g;->h:Ljavax/inject/Provider;

    iput-object p4, p0, Lq8/g;->i:Ljava/util/Map;

    const-string p3, "HoneySpaceComponentManager"

    iput-object p3, p0, Lq8/g;->j:Ljava/lang/String;

    sget-object p3, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;->Companion:Lcom/honeyspace/common/di/HoneySpaceComponentVersion$Companion;

    invoke-virtual {p3}, Lcom/honeyspace/common/di/HoneySpaceComponentVersion$Companion;->next()Lcom/honeyspace/common/di/HoneySpaceComponentVersion;

    move-result-object p3

    invoke-static {p3}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    iput-object p3, p0, Lq8/g;->k:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p3}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p3

    iput-object p3, p0, Lq8/g;->l:Lkotlinx/coroutines/flow/StateFlow;

    iget-object p2, p2, Lq8/k;->l:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {p2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lq8/l;

    iput-object p2, p0, Lq8/g;->m:Lq8/l;

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lq8/g;->n:Ljava/util/HashMap;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lq8/e;

    const/4 p3, 0x0

    invoke-direct {v3, p0, p3}, Lq8/e;-><init>(Lq8/g;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lq8/g;->a(I)Lcom/honeyspace/common/di/HoneySpaceComponent;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(I)Lcom/honeyspace/common/di/HoneySpaceComponent;
    .locals 2

    iget-object v0, p0, Lq8/g;->e:Lq8/k;

    invoke-virtual {v0, p1}, Lq8/k;->c(I)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lq8/g;->h:Ljavax/inject/Provider;

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneySpaceComponent$Builder;

    new-instance v1, Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-direct {v1, p1}, Lcom/honeyspace/common/di/HoneySpaceInfo;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lcom/honeyspace/common/di/HoneySpaceComponent$Builder;->setSpaceInfo(Lcom/honeyspace/common/di/HoneySpaceInfo;)Lcom/honeyspace/common/di/HoneySpaceComponent$Builder;

    move-result-object v0

    iget-object p0, p0, Lq8/g;->i:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljavax/inject/Provider;

    if-nez p1, :cond_1

    const-string p1, "OneUI"

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    move-object p1, p0

    check-cast p1, Ljavax/inject/Provider;

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Required value was null."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    const-string p1, "preferences[name]\n      \u2026                  ).get()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v0, p0}, Lcom/honeyspace/common/di/HoneySpaceComponent$Builder;->setSpacePreferences(Lcom/honeyspace/sdk/source/PreferenceDataSource;)Lcom/honeyspace/common/di/HoneySpaceComponent$Builder;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/common/di/HoneySpaceComponent$Builder;->build()Lcom/honeyspace/common/di/HoneySpaceComponent;

    move-result-object p0

    return-object p0
.end method

.method public final generatedComponent(I)Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Lq8/g;->n:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-virtual {p0, p1}, Lq8/g;->a(I)Lcom/honeyspace/common/di/HoneySpaceComponent;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    check-cast v2, Lcom/honeyspace/common/di/HoneySpaceComponent;

    return-object v2
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lq8/g;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final getVersionState()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0

    iget-object p0, p0, Lq8/g;->l:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final rebuildComponent(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p2, Lq8/f;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lq8/f;

    iget v1, v0, Lq8/f;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lq8/f;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lq8/f;

    invoke-direct {v0, p0, p2}, Lq8/f;-><init>(Lq8/g;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lq8/f;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lq8/f;->j:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lq8/f;->e:Lq8/g;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object v2, p0, Lq8/g;->n:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Lq8/g;->a(I)Lcom/honeyspace/common/di/HoneySpaceComponent;

    move-result-object p1

    invoke-virtual {v2, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;->Companion:Lcom/honeyspace/common/di/HoneySpaceComponentVersion$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/di/HoneySpaceComponentVersion$Companion;->next()Lcom/honeyspace/common/di/HoneySpaceComponentVersion;

    move-result-object p1

    iput-object p0, v0, Lq8/f;->e:Lq8/g;

    iput v3, v0, Lq8/f;->j:I

    iget-object p2, p0, Lq8/g;->k:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p2, p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    iget-object p1, p0, Lq8/g;->k:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "rebuildComponent "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
