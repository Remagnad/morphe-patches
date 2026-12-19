.class public final Lg9/z;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/lang/Object;

.field public h:Ljava/lang/Object;

.field public i:Ljava/util/Iterator;

.field public j:Ljava/util/List;

.field public k:J

.field public l:I

.field public synthetic m:Ljava/lang/Object;

.field public final synthetic n:Lg9/f0;

.field public final synthetic o:Lg9/v;


# direct methods
.method public constructor <init>(Lg9/v;Lg9/f0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p2, p0, Lg9/z;->n:Lg9/f0;

    iput-object p1, p0, Lg9/z;->o:Lg9/v;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lg9/z;

    iget-object v1, p0, Lg9/z;->n:Lg9/f0;

    iget-object p0, p0, Lg9/z;->o:Lg9/v;

    invoke-direct {v0, p0, v1, p2}, Lg9/z;-><init>(Lg9/v;Lg9/f0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lg9/z;->m:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lg9/z;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lg9/z;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lg9/z;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lg9/z;->l:I

    iget-object v2, p0, Lg9/z;->n:Lg9/f0;

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v1, :cond_4

    if-eq v1, v6, :cond_3

    if-eq v1, v5, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    iget-wide v4, p0, Lg9/z;->k:J

    iget-object v1, p0, Lg9/z;->h:Ljava/lang/Object;

    check-cast v1, Ljava/util/Iterator;

    iget-object v6, p0, Lg9/z;->e:Ljava/lang/Object;

    check-cast v6, Ljava/util/List;

    iget-object v7, p0, Lg9/z;->m:Ljava/lang/Object;

    check-cast v7, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-wide v4, p0, Lg9/z;->k:J

    iget-object v1, p0, Lg9/z;->m:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v7, v1

    goto/16 :goto_2

    :cond_2
    iget-wide v8, p0, Lg9/z;->k:J

    iget-object v1, p0, Lg9/z;->j:Ljava/util/List;

    iget-object v6, p0, Lg9/z;->i:Ljava/util/Iterator;

    iget-object v10, p0, Lg9/z;->h:Ljava/lang/Object;

    check-cast v10, Lg9/v;

    iget-object v11, p0, Lg9/z;->e:Ljava/lang/Object;

    check-cast v11, Lg9/f0;

    iget-object v12, p0, Lg9/z;->m:Ljava/lang/Object;

    check-cast v12, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_3
    iget-wide v8, p0, Lg9/z;->k:J

    iget-object v1, p0, Lg9/z;->h:Ljava/lang/Object;

    check-cast v1, Lg9/v;

    iget-object v6, p0, Lg9/z;->e:Ljava/lang/Object;

    check-cast v6, Lg9/f0;

    iget-object v10, p0, Lg9/z;->m:Ljava/lang/Object;

    check-cast v10, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v11, v6

    move-object v12, v10

    move-object v10, v1

    goto :goto_0

    :cond_4
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lg9/z;->m:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {}, Len/d;->a()J

    move-result-wide v8

    new-instance v1, Lg9/y;

    iget-object v10, p0, Lg9/z;->o:Lg9/v;

    invoke-direct {v1, v10, v2, v7}, Lg9/y;-><init>(Lg9/v;Lg9/f0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, p0, Lg9/z;->m:Ljava/lang/Object;

    iput-object v2, p0, Lg9/z;->e:Ljava/lang/Object;

    iput-object v10, p0, Lg9/z;->h:Ljava/lang/Object;

    iput-wide v8, p0, Lg9/z;->k:J

    iput v6, p0, Lg9/z;->l:I

    const-wide/16 v11, 0x1f40

    invoke-static {v11, v12, v1, p0}, Lkotlinx/coroutines/TimeoutKt;->withTimeoutOrNull(JLum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_5

    return-object v0

    :cond_5
    move-object v12, p1

    move-object p1, v1

    move-object v11, v2

    :goto_0
    check-cast p1, Ljava/util/List;

    if-nez p1, :cond_6

    new-instance p1, Lc9/v0;

    iget-object v1, v11, Lg9/f0;->e:Ljava/lang/String;

    invoke-virtual {v11}, Lg9/f0;->b()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p1, v1, v6}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "queryImpl timeout "

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v11, Lg9/f0;->e:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v6, v11, Lg9/f0;->i:Ljava/lang/String;

    invoke-static {v6, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    move-object v1, p1

    invoke-interface {p0}, Lkotlin/coroutines/Continuation;->getContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/JobKt;->isActive(Lkotlin/coroutines/CoroutineContext;)Z

    move-result p1

    if-eqz p1, :cond_c

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_7
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lc9/w0;

    iput-object v12, p0, Lg9/z;->m:Ljava/lang/Object;

    iput-object v11, p0, Lg9/z;->e:Ljava/lang/Object;

    iput-object v10, p0, Lg9/z;->h:Ljava/lang/Object;

    iput-object v6, p0, Lg9/z;->i:Ljava/util/Iterator;

    iput-object v1, p0, Lg9/z;->j:Ljava/util/List;

    iput-wide v8, p0, Lg9/z;->k:J

    iput v5, p0, Lg9/z;->l:I

    invoke-interface {v12, p1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_7

    return-object v0

    :cond_8
    iput-object v12, p0, Lg9/z;->m:Ljava/lang/Object;

    iput-object v7, p0, Lg9/z;->e:Ljava/lang/Object;

    iput-object v7, p0, Lg9/z;->h:Ljava/lang/Object;

    iput-object v7, p0, Lg9/z;->i:Ljava/util/Iterator;

    iput-object v7, p0, Lg9/z;->j:Ljava/util/List;

    iput-wide v8, p0, Lg9/z;->k:J

    iput v4, p0, Lg9/z;->l:I

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v0, :cond_9

    return-object v0

    :cond_9
    move-object p1, v7

    move-wide v4, v8

    move-object v7, v12

    :goto_2
    move-object v6, p1

    check-cast v6, Ljava/util/List;

    if-eqz v6, :cond_b

    invoke-interface {p0}, Lkotlin/coroutines/Continuation;->getContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/JobKt;->isActive(Lkotlin/coroutines/CoroutineContext;)Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lc9/w0;

    iput-object v7, p0, Lg9/z;->m:Ljava/lang/Object;

    iput-object v6, p0, Lg9/z;->e:Ljava/lang/Object;

    iput-object v1, p0, Lg9/z;->h:Ljava/lang/Object;

    iput-wide v4, p0, Lg9/z;->k:J

    iput v3, p0, Lg9/z;->l:I

    invoke-interface {v7, p1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_a

    return-object v0

    :cond_b
    move-wide v8, v4

    :cond_c
    invoke-static {v8, v9}, Len/e;->a(J)J

    move-result-wide p0

    invoke-static {p0, p1}, Len/a;->c(J)J

    move-result-wide p0

    iget-object v0, v2, Lg9/f0;->i:Ljava/lang/String;

    invoke-virtual {v2}, Lg9/f0;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "query: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v2, Lg9/f0;->e:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " takes "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " ql="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, 0xbb8

    cmp-long v0, p0, v0

    if-lez v0, :cond_d

    sget-object v0, Li9/c;->e:Li9/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "701"

    invoke-static {v0, v2, p0, p1}, Li9/c;->g(Ljava/lang/String;Ljava/lang/String;J)V

    :cond_d
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
