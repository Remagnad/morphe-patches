.class public final Lg9/d0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Lg9/f0;

.field public final synthetic h:Lg9/v;

.field public final synthetic i:Lkotlinx/coroutines/flow/FlowCollector;


# direct methods
.method public constructor <init>(Lg9/f0;Lg9/v;Lkotlinx/coroutines/flow/FlowCollector;)V
    .locals 0

    iput-object p1, p0, Lg9/d0;->e:Lg9/f0;

    iput-object p2, p0, Lg9/d0;->h:Lg9/v;

    iput-object p3, p0, Lg9/d0;->i:Lkotlinx/coroutines/flow/FlowCollector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    instance-of v0, p2, Lg9/c0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lg9/c0;

    iget v1, v0, Lg9/c0;->o:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lg9/c0;->o:I

    goto :goto_0

    :cond_0
    new-instance v0, Lg9/c0;

    invoke-direct {v0, p0, p2}, Lg9/c0;-><init>(Lg9/d0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lg9/c0;->m:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lg9/c0;->o:I

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v2, :cond_5

    if-eq v2, v6, :cond_4

    if-eq v2, v5, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lg9/c0;->j:Ljava/lang/Object;

    check-cast p0, Ljava/util/Iterator;

    iget-object p1, v0, Lg9/c0;->i:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    iget-object v2, v0, Lg9/c0;->h:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/flow/FlowCollector;

    iget-object v4, v0, Lg9/c0;->e:Ljava/lang/Object;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lg9/c0;->h:Ljava/lang/Object;

    check-cast p0, Lkotlinx/coroutines/flow/FlowCollector;

    iget-object p1, v0, Lg9/c0;->e:Ljava/lang/Object;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v2, p0

    move-object v4, p1

    goto/16 :goto_3

    :cond_3
    iget-object p0, v0, Lg9/c0;->l:Ljava/util/Iterator;

    iget-object p1, v0, Lg9/c0;->k:Ljava/util/List;

    iget-object v2, v0, Lg9/c0;->j:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/flow/FlowCollector;

    iget-object v6, v0, Lg9/c0;->i:Ljava/lang/Object;

    check-cast v6, Lg9/v;

    iget-object v7, v0, Lg9/c0;->h:Ljava/lang/Object;

    check-cast v7, Lg9/f0;

    iget-object v8, v0, Lg9/c0;->e:Ljava/lang/Object;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_4
    iget-object p0, v0, Lg9/c0;->e:Ljava/lang/Object;

    check-cast p0, Lg9/d0;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_5
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lg9/d0;->e:Lg9/f0;

    iget-object v2, p2, Lg9/f0;->i:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "query: reTriggered "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, p2, Lg9/f0;->e:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput-object p0, v0, Lg9/c0;->e:Ljava/lang/Object;

    iput v6, v0, Lg9/c0;->o:I

    iget-object p1, p0, Lg9/d0;->h:Lg9/v;

    invoke-virtual {p2, p1, v0}, Lg9/f0;->g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_6

    return-object v1

    :cond_6
    :goto_1
    iget-object v7, p0, Lg9/d0;->e:Lg9/f0;

    move-object p1, p2

    check-cast p1, Ljava/util/List;

    invoke-interface {v0}, Lkotlin/coroutines/Continuation;->getContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object v2

    invoke-static {v2}, Lkotlinx/coroutines/JobKt;->isActive(Lkotlin/coroutines/CoroutineContext;)Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    iget-object v6, p0, Lg9/d0;->h:Lg9/v;

    iget-object p0, p0, Lg9/d0;->i:Lkotlinx/coroutines/flow/FlowCollector;

    move-object v8, p2

    move-object v9, v2

    move-object v2, p0

    move-object p0, v9

    :cond_7
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lc9/w0;

    iput-object v8, v0, Lg9/c0;->e:Ljava/lang/Object;

    iput-object v7, v0, Lg9/c0;->h:Ljava/lang/Object;

    iput-object v6, v0, Lg9/c0;->i:Ljava/lang/Object;

    iput-object v2, v0, Lg9/c0;->j:Ljava/lang/Object;

    iput-object p1, v0, Lg9/c0;->k:Ljava/util/List;

    iput-object p0, v0, Lg9/c0;->l:Ljava/util/Iterator;

    iput v5, v0, Lg9/c0;->o:I

    invoke-interface {v2, p2, v0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_7

    return-object v1

    :cond_8
    iput-object v8, v0, Lg9/c0;->e:Ljava/lang/Object;

    iput-object v2, v0, Lg9/c0;->h:Ljava/lang/Object;

    const/4 p2, 0x0

    iput-object p2, v0, Lg9/c0;->i:Ljava/lang/Object;

    iput-object p2, v0, Lg9/c0;->j:Ljava/lang/Object;

    iput-object p2, v0, Lg9/c0;->k:Ljava/util/List;

    iput-object p2, v0, Lg9/c0;->l:Ljava/util/Iterator;

    iput v4, v0, Lg9/c0;->o:I

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v1, :cond_9

    return-object v1

    :cond_9
    move-object v4, v8

    :goto_3
    move-object p1, p2

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_b

    invoke-interface {v0}, Lkotlin/coroutines/Continuation;->getContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/JobKt;->isActive(Lkotlin/coroutines/CoroutineContext;)Z

    move-result p0

    if-eqz p0, :cond_b

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_a
    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lc9/w0;

    iput-object v4, v0, Lg9/c0;->e:Ljava/lang/Object;

    iput-object v2, v0, Lg9/c0;->h:Ljava/lang/Object;

    iput-object p1, v0, Lg9/c0;->i:Ljava/lang/Object;

    iput-object p0, v0, Lg9/c0;->j:Ljava/lang/Object;

    iput v3, v0, Lg9/c0;->o:I

    invoke-interface {v2, p2, v0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_a

    return-object v1

    :cond_b
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lg9/d0;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
