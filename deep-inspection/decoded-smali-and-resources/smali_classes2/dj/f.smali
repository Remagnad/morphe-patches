.class public final Ldj/f;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ldj/y;


# direct methods
.method public constructor <init>(Ldj/y;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ldj/f;->i:Ldj/y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Ldj/f;

    iget-object p0, p0, Ldj/f;->i:Ldj/y;

    invoke-direct {v0, p0, p2}, Ldj/f;-><init>(Ldj/y;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Ldj/f;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ldj/f;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ldj/f;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ldj/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Ldj/f;->e:I

    sget-object v2, Lmm/n;->a:Lmm/n;

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    iget-object v6, p0, Ldj/f;->i:Ldj/y;

    const/4 v7, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v7, :cond_1

    if-ne v1, v4, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-object v1, p0, Ldj/f;->h:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Ldj/f;->h:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Lkotlinx/coroutines/flow/FlowCollector;

    const-string p1, "getFavoriteItems"

    invoke-static {v6, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p1, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    const/4 v8, 0x3

    invoke-static {p1, v5, v5, v8, v3}, Lcom/honeyspace/ui/common/Outcome$Companion;->start$default(Lcom/honeyspace/ui/common/Outcome$Companion;IZILjava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object p1

    iput-object v1, p0, Ldj/f;->h:Ljava/lang/Object;

    iput v7, p0, Ldj/f;->e:I

    invoke-interface {v1, p1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    iget-object p1, v6, Ldj/y;->k:Lui/b;

    check-cast p1, Lui/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v7, "SELECT * FROM item WHERE container_id == -1 ORDER BY position"

    invoke-static {v5, v7}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v7

    const-string v8, "item"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lui/e;

    invoke-direct {v9, p1, v7, v5}, Lui/e;-><init>(Lui/h;Lf3/l0;I)V

    iget-object p1, p1, Lui/h;->a:Lf3/d0;

    invoke-static {p1, v8, v9}, Lgi/k;->s(Lf3/d0;[Ljava/lang/String;Ljava/util/concurrent/Callable;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->distinctUntilChanged(Lkotlinx/coroutines/flow/Flow;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance v5, Ldj/e;

    invoke-direct {v5, v1, v6}, Ldj/e;-><init>(Lkotlinx/coroutines/flow/FlowCollector;Ldj/y;)V

    iput-object v3, p0, Ldj/f;->h:Ljava/lang/Object;

    iput v4, p0, Ldj/f;->e:I

    new-instance v1, Ldj/i;

    invoke-direct {v1, v5, v6}, Ldj/i;-><init>(Lkotlinx/coroutines/flow/FlowCollector;Ldj/y;)V

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_4

    goto :goto_1

    :cond_4
    move-object p0, v2

    :goto_1
    if-ne p0, v0, :cond_5

    return-object v0

    :cond_5
    :goto_2
    return-object v2
.end method
