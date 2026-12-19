.class public final Lf9/m1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lkotlinx/coroutines/flow/FlowCollector;

.field public h:J

.field public i:I

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic k:Lf9/p1;


# direct methods
.method public constructor <init>(Lf9/p1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lf9/m1;->k:Lf9/p1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lf9/m1;

    iget-object p0, p0, Lf9/m1;->k:Lf9/p1;

    invoke-direct {v0, p0, p2}, Lf9/m1;-><init>(Lf9/p1;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lf9/m1;->j:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lf9/m1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lf9/m1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lf9/m1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lf9/m1;->i:I

    iget-object v2, p0, Lf9/m1;->k:Lf9/p1;

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    iget-wide v0, p0, Lf9/m1;->h:J

    iget-object p0, p0, Lf9/m1;->j:Ljava/lang/Object;

    check-cast p0, Lkotlinx/coroutines/flow/Flow;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-wide v6, p0, Lf9/m1;->h:J

    iget-object v1, p0, Lf9/m1;->e:Lkotlinx/coroutines/flow/FlowCollector;

    iget-object v4, p0, Lf9/m1;->j:Ljava/lang/Object;

    check-cast v4, Lkotlinx/coroutines/flow/Flow;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lf9/m1;->j:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {}, Len/d;->a()J

    move-result-wide v6

    invoke-virtual {v2}, Lf9/p1;->getTAG()Ljava/lang/String;

    move-result-object p1

    const-string v8, "getActiveSearchableList: start"

    invoke-static {p1, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v2}, Lf9/p1;->getCandidateSearchableList()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->asFlow(Ljava/lang/Iterable;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance v8, Lf9/l1;

    invoke-direct {v8, v2, v5}, Lf9/l1;-><init>(Lf9/p1;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x0

    invoke-static {p1, v9, v8, v4, v5}, Lkotlinx/coroutines/flow/FlowKt;->flatMapMerge$default(Lkotlinx/coroutines/flow/Flow;ILum/e;ILjava/lang/Object;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    iput-object p1, p0, Lf9/m1;->j:Ljava/lang/Object;

    iput-object v1, p0, Lf9/m1;->e:Lkotlinx/coroutines/flow/FlowCollector;

    iput-wide v6, p0, Lf9/m1;->h:J

    iput v4, p0, Lf9/m1;->i:I

    invoke-static {p1, v5, p0, v4, v5}, Lkotlinx/coroutines/flow/FlowKt;->toList$default(Lkotlinx/coroutines/flow/Flow;Ljava/util/List;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_3

    return-object v0

    :cond_3
    move-object v10, v4

    move-object v4, p1

    move-object p1, v10

    :goto_0
    iput-object v4, p0, Lf9/m1;->j:Ljava/lang/Object;

    iput-object v5, p0, Lf9/m1;->e:Lkotlinx/coroutines/flow/FlowCollector;

    iput-wide v6, p0, Lf9/m1;->h:J

    iput v3, p0, Lf9/m1;->i:I

    invoke-interface {v1, p1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    move-wide v0, v6

    :goto_1
    invoke-static {v0, v1}, Len/e;->a(J)J

    move-result-wide p0

    invoke-virtual {v2}, Lf9/p1;->getTAG()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1}, Len/a;->f(J)Ljava/lang/String;

    move-result-object p0

    const-string p1, "getActiveSearchableList: takes "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
