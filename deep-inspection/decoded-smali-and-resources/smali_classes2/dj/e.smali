.class public final Ldj/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Lkotlinx/coroutines/flow/FlowCollector;

.field public final synthetic h:Ldj/y;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/flow/FlowCollector;Ldj/y;)V
    .locals 0

    iput-object p1, p0, Ldj/e;->e:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object p2, p0, Ldj/e;->h:Ldj/y;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p2, Ldj/d;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Ldj/d;

    iget v1, v0, Ldj/d;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ldj/d;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Ldj/d;

    invoke-direct {v0, p0, p2}, Ldj/d;-><init>(Ldj/e;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Ldj/d;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ldj/d;->k:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Ldj/d;->h:Lcom/honeyspace/ui/common/Outcome$Companion;

    iget-object p1, v0, Ldj/d;->e:Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    sget-object p2, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-static {p1}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    iget-object v2, p0, Ldj/e;->e:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object v2, v0, Ldj/d;->e:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object p2, v0, Ldj/d;->h:Lcom/honeyspace/ui/common/Outcome$Companion;

    iput v4, v0, Ldj/d;->k:I

    iget-object p0, p0, Ldj/e;->h:Ldj/y;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Ldj/t;

    invoke-direct {v4, p0, p1, v5}, Ldj/t;-><init>(Ldj/y;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    iget-object p0, p0, Ldj/y;->t:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {p0, v4, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_4

    return-object v1

    :cond_4
    move-object p1, v2

    move-object v6, p2

    move-object p2, p0

    move-object p0, v6

    :goto_1
    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/common/Outcome$Companion;->success(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object p0

    iput-object v5, v0, Ldj/d;->e:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object v5, v0, Ldj/d;->h:Lcom/honeyspace/ui/common/Outcome$Companion;

    iput v3, v0, Ldj/d;->k:I

    invoke-interface {p1, p0, v0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_5

    return-object v1

    :cond_5
    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1, p2}, Ldj/e;->a(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
