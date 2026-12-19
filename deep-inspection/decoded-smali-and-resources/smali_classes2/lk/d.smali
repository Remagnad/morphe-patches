.class public final Llk/d;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Llk/t;

.field public h:I

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Llk/t;


# direct methods
.method public constructor <init>(Llk/t;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Llk/d;->j:Llk/t;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Llk/d;

    iget-object p0, p0, Llk/d;->j:Llk/t;

    invoke-direct {v0, p0, p2}, Llk/d;-><init>(Llk/t;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Llk/d;->i:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Llk/d;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Llk/d;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Llk/d;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Llk/d;->h:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    iget-object v4, p0, Llk/d;->j:Llk/t;

    const/4 v5, 0x3

    const/4 v6, 0x0

    if-eqz v1, :cond_3

    if-eq v1, v3, :cond_2

    if-eq v1, v2, :cond_1

    if-ne v1, v5, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-object v1, p0, Llk/d;->e:Llk/t;

    iget-object v2, p0, Llk/d;->i:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    iget-object v1, p0, Llk/d;->i:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p1, v1

    goto :goto_0

    :cond_3
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Llk/d;->i:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    sget-object v1, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    const/4 v7, 0x0

    invoke-static {v1, v7, v7, v5, v6}, Lcom/honeyspace/ui/common/Outcome$Companion;->start$default(Lcom/honeyspace/ui/common/Outcome$Companion;IZILjava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v1

    iput-object p1, p0, Llk/d;->i:Ljava/lang/Object;

    iput v3, p0, Llk/d;->h:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_0
    iput-object p1, p0, Llk/d;->i:Ljava/lang/Object;

    iput-object v4, p0, Llk/d;->e:Llk/t;

    iput v2, p0, Llk/d;->h:I

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Llk/n;

    invoke-direct {v1, v4, v6}, Llk/n;-><init>(Llk/t;Lkotlin/coroutines/Continuation;)V

    iget-object v2, v4, Llk/t;->p:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v2, v1, p0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_5

    return-object v0

    :cond_5
    move-object v2, p1

    move-object p1, v1

    move-object v1, v4

    :goto_1
    check-cast p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    iput-object p1, v1, Llk/t;->r:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object p1, v4, Llk/t;->r:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v1, v4, Llk/t;->u:Lpi/a;

    invoke-static {p1, v1}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    sget-object p1, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    iget-object v1, v4, Llk/t;->r:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/honeyspace/ui/common/Outcome$Companion;->success(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object p1

    iput-object v6, p0, Llk/d;->i:Ljava/lang/Object;

    iput-object v6, p0, Llk/d;->e:Llk/t;

    iput v5, p0, Llk/d;->h:I

    invoke-interface {v2, p1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_6

    return-object v0

    :cond_6
    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
