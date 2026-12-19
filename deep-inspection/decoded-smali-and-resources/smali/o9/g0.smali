.class public final Lo9/g0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Ll9/a;

.field public final synthetic h:Lo9/k0;

.field public final synthetic i:Lkotlin/jvm/internal/y;


# direct methods
.method public constructor <init>(Ll9/a;Lo9/k0;Lkotlin/jvm/internal/y;)V
    .locals 0

    iput-object p1, p0, Lo9/g0;->e:Ll9/a;

    iput-object p2, p0, Lo9/g0;->h:Lo9/k0;

    iput-object p3, p0, Lo9/g0;->i:Lkotlin/jvm/internal/y;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 13

    instance-of v0, p2, Lo9/f0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lo9/f0;

    iget v1, v0, Lo9/f0;->n:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lo9/f0;->n:I

    goto :goto_0

    :cond_0
    new-instance v0, Lo9/f0;

    invoke-direct {v0, p0, p2}, Lo9/f0;-><init>(Lo9/g0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v6, v0

    iget-object p2, v6, Lo9/f0;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, v6, Lo9/f0;->n:I

    const-string v7, " work="

    const/4 v2, 0x2

    const/4 v8, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_3

    if-eq v1, v3, :cond_2

    if-ne v1, v2, :cond_1

    iget-object p0, v6, Lo9/f0;->i:Lkotlinx/coroutines/sync/Mutex;

    iget-object p1, v6, Lo9/f0;->h:Lc9/w0;

    iget-object v0, v6, Lo9/f0;->e:Lo9/g0;

    :try_start_0
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_5

    :catchall_0
    move-exception p1

    goto/16 :goto_6

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget p0, v6, Lo9/f0;->k:I

    iget-object p1, v6, Lo9/f0;->j:Lo9/k0;

    iget-object v1, v6, Lo9/f0;->i:Lkotlinx/coroutines/sync/Mutex;

    iget-object v4, v6, Lo9/f0;->h:Lc9/w0;

    iget-object v5, v6, Lo9/f0;->e:Lo9/g0;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v9, p1

    move-object p2, v1

    move-object v10, v4

    move-object p1, v5

    goto/16 :goto_3

    :cond_3
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lo9/g0;->e:Ll9/a;

    iput-boolean v3, p2, Ll9/a;->b:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-object v1, p0, Lo9/g0;->i:Lkotlin/jvm/internal/y;

    iget-wide v9, v1, Lkotlin/jvm/internal/y;->e:J

    sub-long/2addr v4, v9

    iget-object p2, p2, Ll9/a;->a:Lg9/f0;

    iget-object v1, p2, Lg9/f0;->e:Ljava/lang/String;

    iget-object v9, p0, Lo9/g0;->h:Lo9/k0;

    iget v10, v9, Lo9/k0;->r:I

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "dispatchWorker: [E] "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " state="

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v9, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v9, Lo9/k0;->o:Ljava/util/List;

    iget-object v4, p1, Lc9/w0;->a:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    iget-object p2, v9, Lo9/k0;->n:Ljava/util/List;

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

    xor-int/2addr v1, v3

    if-eqz v1, :cond_5

    move p2, v3

    goto :goto_2

    :cond_6
    :goto_1
    const/4 p2, 0x0

    :goto_2
    iput-object p0, v6, Lo9/f0;->e:Lo9/g0;

    iput-object p1, v6, Lo9/f0;->h:Lc9/w0;

    iget-object v1, v9, Lo9/k0;->q:Lkotlinx/coroutines/sync/Mutex;

    iput-object v1, v6, Lo9/f0;->i:Lkotlinx/coroutines/sync/Mutex;

    iput-object v9, v6, Lo9/f0;->j:Lo9/k0;

    iput p2, v6, Lo9/f0;->k:I

    iput v3, v6, Lo9/f0;->n:I

    invoke-interface {v1, v8, v6}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_7

    return-object v0

    :cond_7
    move-object v10, p1

    move-object p1, p0

    move p0, p2

    move-object p2, v1

    :goto_3
    :try_start_1
    iget-object v1, v9, Lo9/k0;->m:Lo9/p;

    if-eqz v1, :cond_a

    if-eqz p0, :cond_8

    goto :goto_4

    :cond_8
    const/4 p0, 0x0

    move v3, p0

    :goto_4
    iget-object v4, v9, Lo9/k0;->o:Ljava/util/List;

    iget v5, v9, Lo9/k0;->r:I

    iput-object p1, v6, Lo9/f0;->e:Lo9/g0;

    iput-object v10, v6, Lo9/f0;->h:Lc9/w0;

    iput-object p2, v6, Lo9/f0;->i:Lkotlinx/coroutines/sync/Mutex;

    iput-object v8, v6, Lo9/f0;->j:Lo9/k0;

    iput v2, v6, Lo9/f0;->n:I

    move-object v2, v10

    invoke-virtual/range {v1 .. v6}, Lo9/p;->b(Lc9/w0;ZLjava/util/List;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne p0, v0, :cond_9

    return-object v0

    :cond_9
    move-object v0, p1

    move-object p0, p2

    move-object p1, v10

    :goto_5
    move-object p2, p0

    move-object v10, p1

    move-object p1, v0

    :cond_a
    invoke-interface {p2, v8}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    iget-object p0, p1, Lo9/g0;->h:Lo9/k0;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object p2, p1, Lo9/g0;->i:Lkotlin/jvm/internal/y;

    iget-wide v2, p2, Lkotlin/jvm/internal/y;->e:J

    sub-long/2addr v0, v2

    iget-object p1, p1, Lo9/g0;->e:Ll9/a;

    iget-object p1, p1, Ll9/a;->a:Lg9/f0;

    iget-object p1, p1, Lg9/f0;->e:Ljava/lang/String;

    iget-object p2, v10, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "dispatchWorker: [emit] "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " contents="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_7

    :catchall_1
    move-exception p0

    move-object p1, p0

    move-object p0, p2

    :goto_6
    invoke-interface {p0, v8}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p1

    :cond_b
    iget-object p0, p2, Lg9/f0;->e:Ljava/lang/String;

    iget-object p1, p1, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    iget-object p2, v9, Lo9/k0;->o:Ljava/util/List;

    const-string v0, "dispatchWorker: [skip] work="

    const-string v1, "  contents="

    const-string v2, " "

    invoke-static {v0, p0, v1, p1, v2}, Landroid/support/v4/media/e;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v9, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_7
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lc9/w0;

    invoke-virtual {p0, p1, p2}, Lo9/g0;->a(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
