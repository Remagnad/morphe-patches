.class public final Lo9/j0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Ll9/a;

.field public final synthetic h:Lo9/k0;


# direct methods
.method public constructor <init>(Ll9/a;Lo9/k0;)V
    .locals 0

    iput-object p1, p0, Lo9/j0;->e:Ll9/a;

    iput-object p2, p0, Lo9/j0;->h:Lo9/k0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    instance-of v0, p2, Lo9/i0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lo9/i0;

    iget v1, v0, Lo9/i0;->m:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lo9/i0;->m:I

    goto :goto_0

    :cond_0
    new-instance v0, Lo9/i0;

    invoke-direct {v0, p0, p2}, Lo9/i0;-><init>(Lo9/j0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v6, v0

    iget-object p2, v6, Lo9/i0;->k:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, v6, Lo9/i0;->m:I

    sget-object v7, Lmm/n;->a:Lmm/n;

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v8, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_3

    if-eq v1, v4, :cond_2

    if-ne v1, v2, :cond_1

    iget-object p0, v6, Lo9/i0;->e:Ljava/lang/Object;

    check-cast p0, Lkotlinx/coroutines/sync/Mutex;

    :try_start_0
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_4

    :catchall_0
    move-exception p1

    goto/16 :goto_7

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget p0, v6, Lo9/i0;->j:I

    iget-object p1, v6, Lo9/i0;->i:Lo9/k0;

    iget-object v1, v6, Lo9/i0;->h:Lkotlinx/coroutines/sync/Mutex;

    iget-object v5, v6, Lo9/i0;->e:Ljava/lang/Object;

    check-cast v5, Lc9/w0;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p2, p1

    move-object p1, v1

    goto :goto_3

    :cond_3
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lo9/j0;->e:Ll9/a;

    iput-boolean v4, p2, Ll9/a;->b:Z

    iget-object p0, p0, Lo9/j0;->h:Lo9/k0;

    iget-object v1, p0, Lo9/k0;->o:Ljava/util/List;

    iget-object v5, p1, Lc9/w0;->a:Ljava/lang/String;

    invoke-interface {v1, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    iget-object p2, p0, Lo9/k0;->n:Ljava/util/List;

    instance-of v1, p2, Ljava/util/Collection;

    if-eqz v1, :cond_4

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_1

    :cond_4
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_5
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ll9/a;

    iget-boolean v1, v1, Ll9/a;->b:Z

    xor-int/2addr v1, v4

    if-eqz v1, :cond_5

    move p2, v4

    goto :goto_2

    :cond_6
    :goto_1
    move p2, v3

    :goto_2
    iput-object p1, v6, Lo9/i0;->e:Ljava/lang/Object;

    iget-object v1, p0, Lo9/k0;->q:Lkotlinx/coroutines/sync/Mutex;

    iput-object v1, v6, Lo9/i0;->h:Lkotlinx/coroutines/sync/Mutex;

    iput-object p0, v6, Lo9/i0;->i:Lo9/k0;

    iput p2, v6, Lo9/i0;->j:I

    iput v4, v6, Lo9/i0;->m:I

    invoke-interface {v1, v8, v6}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v0, :cond_7

    return-object v0

    :cond_7
    move-object v5, p1

    move-object p1, v1

    move v9, p2

    move-object p2, p0

    move p0, v9

    :goto_3
    :try_start_1
    iget-object v1, p2, Lo9/k0;->m:Lo9/p;

    if-eqz v1, :cond_a

    if-eqz p0, :cond_8

    move v3, v4

    :cond_8
    iget-object v4, p2, Lo9/k0;->o:Ljava/util/List;

    iget p0, p2, Lo9/k0;->r:I

    iput-object p1, v6, Lo9/i0;->e:Ljava/lang/Object;

    iput-object v8, v6, Lo9/i0;->h:Lkotlinx/coroutines/sync/Mutex;

    iput-object v8, v6, Lo9/i0;->i:Lo9/k0;

    iput v2, v6, Lo9/i0;->m:I

    move-object v2, v5

    move v5, p0

    invoke-virtual/range {v1 .. v6}, Lo9/p;->b(Lc9/w0;ZLjava/util/List;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne p0, v0, :cond_9

    return-object v0

    :cond_9
    move-object p0, p1

    :goto_4
    move-object p1, p0

    goto :goto_5

    :catchall_1
    move-exception p0

    goto :goto_6

    :cond_a
    move-object v7, v8

    :goto_5
    invoke-interface {p1, v8}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object v7

    :goto_6
    move-object v9, p1

    move-object p1, p0

    move-object p0, v9

    :goto_7
    invoke-interface {p0, v8}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p1

    :cond_b
    iget-object p1, p2, Ll9/a;->a:Lg9/f0;

    iget-object p1, p1, Lg9/f0;->e:Ljava/lang/String;

    iget-object p2, p0, Lo9/k0;->o:Ljava/util/List;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "dispatchWorker: skipped watch="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v7
.end method

.method public final bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lc9/w0;

    invoke-virtual {p0, p1, p2}, Lo9/j0;->a(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
