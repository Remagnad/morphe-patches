.class public final Lo9/k0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;
.implements Lo9/r;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Ll9/b;

.field public final i:Lo9/q;

.field public j:Lg9/a;

.field public k:Landroid/os/CancellationSignal;

.field public l:Lkotlinx/coroutines/CoroutineScope;

.field public m:Lo9/p;

.field public n:Ljava/util/List;

.field public o:Ljava/util/List;

.field public p:Lg9/v;

.field public final q:Lkotlinx/coroutines/sync/Mutex;

.field public r:I

.field public final s:Lo9/u;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ll9/b;Lo9/q;)V
    .locals 4
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "searchWorkerProvider"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "resultRankManager"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo9/k0;->e:Landroid/content/Context;

    iput-object p2, p0, Lo9/k0;->h:Ll9/b;

    iput-object p3, p0, Lo9/k0;->i:Lo9/q;

    new-instance p2, Landroid/os/CancellationSignal;

    invoke-direct {p2}, Landroid/os/CancellationSignal;-><init>()V

    iput-object p2, p0, Lo9/k0;->k:Landroid/os/CancellationSignal;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lo9/k0;->n:Ljava/util/List;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lo9/k0;->o:Ljava/util/List;

    new-instance p2, Lg9/v;

    iget-object p3, p0, Lo9/k0;->k:Landroid/os/CancellationSignal;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {v0, v1, v0}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v2

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    invoke-interface {v2, v3}, Lkotlin/coroutines/CoroutineContext;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v2

    invoke-static {v2}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    iget-object v3, p0, Lo9/k0;->j:Lg9/a;

    invoke-direct {p2, p1, p3, v2, v3}, Lg9/v;-><init>(Landroid/content/Context;Landroid/os/CancellationSignal;Lkotlinx/coroutines/CoroutineScope;Lg9/a;)V

    iput-object p2, p0, Lo9/k0;->p:Lg9/v;

    const/4 p1, 0x0

    invoke-static {p1, v1, v0}, Lkotlinx/coroutines/sync/MutexKt;->Mutex$default(ZILjava/lang/Object;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object p1

    iput-object p1, p0, Lo9/k0;->q:Lkotlinx/coroutines/sync/Mutex;

    new-instance p1, Lo9/u;

    invoke-direct {p1, p0}, Lo9/u;-><init>(Lo9/k0;)V

    iput-object p1, p0, Lo9/k0;->s:Lo9/u;

    return-void
.end method

.method public static final a(Lo9/k0;Ljava/util/List;Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v3, v2, Lo9/w;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lo9/w;

    iget v4, v3, Lo9/w;->n:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Lo9/w;->n:I

    goto :goto_0

    :cond_0
    new-instance v3, Lo9/w;

    invoke-direct {v3, v0, v2}, Lo9/w;-><init>(Lo9/k0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v9, v3

    iget-object v2, v9, Lo9/w;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v9, Lo9/w;->n:I

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v7, 0x1

    if-eqz v4, :cond_4

    if-eq v4, v7, :cond_3

    if-eq v4, v6, :cond_2

    if-ne v4, v5, :cond_1

    iget-object v1, v9, Lo9/w;->j:Lkotlinx/coroutines/sync/Mutex;

    iget-object v0, v9, Lo9/w;->i:Ljava/util/Map;

    iget-object v3, v9, Lo9/w;->h:Lg9/v;

    iget-object v4, v9, Lo9/w;->e:Lo9/k0;

    :try_start_0
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_b

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v0, v9, Lo9/w;->k:I

    iget-object v1, v9, Lo9/w;->j:Lkotlinx/coroutines/sync/Mutex;

    iget-object v4, v9, Lo9/w;->i:Ljava/util/Map;

    iget-object v6, v9, Lo9/w;->h:Lg9/v;

    iget-object v8, v9, Lo9/w;->e:Lo9/k0;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v2, v4

    move-object v12, v6

    move-object v13, v8

    goto/16 :goto_9

    :cond_3
    iget-object v0, v9, Lo9/w;->i:Ljava/util/Map;

    iget-object v1, v9, Lo9/w;->h:Lg9/v;

    iget-object v4, v9, Lo9/w;->e:Lo9/k0;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v2, v0

    move-object v0, v4

    goto/16 :goto_5

    :cond_4
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v2

    iget v4, v0, Lo9/k0;->r:I

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v12, "dispatchWorker: worker="

    invoke-direct {v8, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " stat="

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v12, v8

    check-cast v12, Ll9/a;

    iget-object v12, v12, Ll9/a;->a:Lg9/f0;

    iget-object v12, v12, Lg9/f0;->e:Ljava/lang/String;

    iget-object v13, v0, Lo9/k0;->i:Lo9/q;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v14, "informantKey"

    invoke-static {v12, v14}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "SUGGESTED_APPS"

    invoke-static {v12, v14}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_5

    goto :goto_2

    :cond_5
    iget-object v14, v13, Lo9/q;->e:Ljava/util/Map;

    invoke-interface {v14, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    if-nez v12, :cond_6

    goto :goto_3

    :cond_6
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    iget v13, v13, Lo9/q;->c:I

    if-ne v12, v13, :cond_7

    :goto_2
    move v12, v7

    goto :goto_4

    :cond_7
    :goto_3
    move v12, v10

    :goto_4
    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v12

    invoke-virtual {v2, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    if-nez v13, :cond_8

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    check-cast v13, Ljava/util/List;

    invoke-interface {v13, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_9
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    new-instance v8, Lo9/x;

    invoke-direct {v8, v2, v0, v1, v11}, Lo9/x;-><init>(Ljava/util/Map;Lo9/k0;Lg9/v;Lkotlin/coroutines/Continuation;)V

    iput-object v0, v9, Lo9/w;->e:Lo9/k0;

    iput-object v1, v9, Lo9/w;->h:Lg9/v;

    iput-object v2, v9, Lo9/w;->i:Ljava/util/Map;

    iput v7, v9, Lo9/w;->n:I

    invoke-static {v4, v8, v9}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v3, :cond_a

    goto/16 :goto_d

    :cond_a
    :goto_5
    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    if-eqz v4, :cond_c

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_b
    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ll9/a;

    iget-object v12, v0, Lo9/k0;->l:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v12, :cond_b

    const/4 v13, 0x0

    const/4 v14, 0x0

    new-instance v15, Lo9/y;

    invoke-direct {v15, v0, v8, v1, v11}, Lo9/y;-><init>(Lo9/k0;Ll9/a;Lg9/v;Lkotlin/coroutines/Continuation;)V

    const/16 v16, 0x3

    const/16 v17, 0x0

    invoke-static/range {v12 .. v17}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_6

    :cond_c
    iget-object v4, v0, Lo9/k0;->n:Ljava/util/List;

    instance-of v8, v4, Ljava/util/Collection;

    if-eqz v8, :cond_d

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_d

    goto :goto_7

    :cond_d
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ll9/a;

    iget-boolean v8, v8, Ll9/a;->b:Z

    xor-int/2addr v8, v7

    if-eqz v8, :cond_e

    move v4, v7

    goto :goto_8

    :cond_f
    :goto_7
    move v4, v10

    :goto_8
    iput-object v0, v9, Lo9/w;->e:Lo9/k0;

    iput-object v1, v9, Lo9/w;->h:Lg9/v;

    iput-object v2, v9, Lo9/w;->i:Ljava/util/Map;

    iget-object v8, v0, Lo9/k0;->q:Lkotlinx/coroutines/sync/Mutex;

    iput-object v8, v9, Lo9/w;->j:Lkotlinx/coroutines/sync/Mutex;

    iput v4, v9, Lo9/w;->k:I

    iput v6, v9, Lo9/w;->n:I

    invoke-interface {v8, v11, v9}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v3, :cond_10

    goto/16 :goto_d

    :cond_10
    move-object v13, v0

    move-object v12, v1

    move v0, v4

    move-object v1, v8

    :goto_9
    :try_start_1
    iget-object v4, v13, Lo9/k0;->m:Lo9/p;

    if-eqz v4, :cond_13

    const/4 v6, 0x0

    if-eqz v0, :cond_11

    goto :goto_a

    :cond_11
    move v7, v10

    :goto_a
    iget-object v0, v13, Lo9/k0;->o:Ljava/util/List;

    iget v8, v13, Lo9/k0;->r:I

    iput-object v13, v9, Lo9/w;->e:Lo9/k0;

    iput-object v12, v9, Lo9/w;->h:Lg9/v;

    iput-object v2, v9, Lo9/w;->i:Ljava/util/Map;

    iput-object v1, v9, Lo9/w;->j:Lkotlinx/coroutines/sync/Mutex;

    iput v5, v9, Lo9/w;->n:I

    move-object v5, v6

    move v6, v7

    move-object v7, v0

    invoke-virtual/range {v4 .. v9}, Lo9/p;->b(Lc9/w0;ZLjava/util/List;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v0, v3, :cond_12

    goto :goto_d

    :cond_12
    move-object v0, v2

    move-object v3, v12

    move-object v4, v13

    :goto_b
    move-object v2, v0

    move-object v12, v3

    move-object v13, v4

    :cond_13
    invoke-interface {v1, v11}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_15

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_14
    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ll9/a;

    iget-object v2, v13, Lo9/k0;->l:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v2, :cond_14

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lo9/z;

    invoke-direct {v5, v13, v1, v12, v11}, Lo9/z;-><init>(Lo9/k0;Ll9/a;Lg9/v;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_c

    :cond_15
    sget-object v3, Lmm/n;->a:Lmm/n;

    :goto_d
    return-object v3

    :catchall_0
    move-exception v0

    invoke-interface {v1, v11}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw v0
.end method

.method public static final b(Lo9/k0;)Lg9/w;
    .locals 1

    iget-object p0, p0, Lo9/k0;->e:Landroid/content/Context;

    const-class v0, Lg9/w;

    invoke-static {p0, v0}, Ldagger/hilt/android/EntryPointAccessors;->fromApplication(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lg9/w;

    return-object p0
.end method

.method public static final c(Lo9/k0;Ll9/a;Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p3, Lo9/e0;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lo9/e0;

    iget v1, v0, Lo9/e0;->l:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lo9/e0;->l:I

    goto :goto_0

    :cond_0
    new-instance v0, Lo9/e0;

    invoke-direct {v0, p0, p3}, Lo9/e0;-><init>(Lo9/k0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lo9/e0;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lo9/e0;->l:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lo9/e0;->i:Lkotlin/jvm/internal/y;

    iget-object p1, v0, Lo9/e0;->h:Ll9/a;

    iget-object p2, v0, Lo9/e0;->e:Lo9/k0;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v7, p3

    move-object p3, p0

    move-object p0, p2

    move-object p2, v7

    goto :goto_1

    :cond_3
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p3, Lkotlin/jvm/internal/y;

    invoke-direct {p3}, Lkotlin/jvm/internal/y;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, p3, Lkotlin/jvm/internal/y;->e:J

    iget-object v2, p1, Ll9/a;->a:Lg9/f0;

    iget-object v2, v2, Lg9/f0;->e:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "dispatchWorker: [S] work="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p0, v0, Lo9/e0;->e:Lo9/k0;

    iput-object p1, v0, Lo9/e0;->h:Ll9/a;

    iput-object p3, v0, Lo9/e0;->i:Lkotlin/jvm/internal/y;

    iput v4, v0, Lo9/e0;->l:I

    iget-object v2, p1, Ll9/a;->a:Lg9/f0;

    invoke-virtual {v2, p2}, Lg9/f0;->f(Lg9/v;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p2

    if-ne p2, v1, :cond_4

    goto :goto_3

    :cond_4
    :goto_1
    check-cast p2, Lkotlinx/coroutines/flow/Flow;

    new-instance v2, Lo9/g0;

    invoke-direct {v2, p1, p0, p3}, Lo9/g0;-><init>(Ll9/a;Lo9/k0;Lkotlin/jvm/internal/y;)V

    const/4 p0, 0x0

    iput-object p0, v0, Lo9/e0;->e:Lo9/k0;

    iput-object p0, v0, Lo9/e0;->h:Ll9/a;

    iput-object p0, v0, Lo9/e0;->i:Lkotlin/jvm/internal/y;

    iput v3, v0, Lo9/e0;->l:I

    invoke-interface {p2, v2, v0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_5

    goto :goto_3

    :cond_5
    :goto_2
    sget-object v1, Lmm/n;->a:Lmm/n;

    :goto_3
    return-object v1
.end method

.method public static final d(Lo9/k0;Ll9/a;Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p3, Lo9/h0;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lo9/h0;

    iget v1, v0, Lo9/h0;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lo9/h0;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lo9/h0;

    invoke-direct {v0, p0, p3}, Lo9/h0;-><init>(Lo9/k0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lo9/h0;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lo9/h0;->k:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p1, v0, Lo9/h0;->h:Ll9/a;

    iget-object p0, v0, Lo9/h0;->e:Lo9/k0;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p3, p1, Ll9/a;->a:Lg9/f0;

    iget-object p3, p3, Lg9/f0;->e:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "dispatchWorker: watch="

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p0, v0, Lo9/h0;->e:Lo9/k0;

    iput-object p1, v0, Lo9/h0;->h:Ll9/a;

    iput v5, v0, Lo9/h0;->k:I

    iget-object p3, p1, Ll9/a;->a:Lg9/f0;

    invoke-virtual {p3, p2, v0}, Lg9/f0;->i(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_4

    goto :goto_3

    :cond_4
    :goto_1
    check-cast p3, Lkotlinx/coroutines/flow/Flow;

    if-eqz p3, :cond_5

    new-instance p2, Lo9/j0;

    invoke-direct {p2, p1, p0}, Lo9/j0;-><init>(Ll9/a;Lo9/k0;)V

    const/4 p0, 0x0

    iput-object p0, v0, Lo9/h0;->e:Lo9/k0;

    iput-object p0, v0, Lo9/h0;->h:Ll9/a;

    iput v4, v0, Lo9/h0;->k:I

    invoke-interface {p3, p2, v0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_5

    goto :goto_3

    :cond_5
    :goto_2
    move-object v1, v3

    :goto_3
    return-object v1
.end method


# virtual methods
.method public final e()V
    .locals 1

    iget-object v0, p0, Lo9/k0;->k:Landroid/os/CancellationSignal;

    invoke-virtual {v0}, Landroid/os/CancellationSignal;->cancel()V

    new-instance v0, Landroid/os/CancellationSignal;

    invoke-direct {v0}, Landroid/os/CancellationSignal;-><init>()V

    iput-object v0, p0, Lo9/k0;->k:Landroid/os/CancellationSignal;

    iget-object p0, p0, Lo9/k0;->l:Lkotlinx/coroutines/CoroutineScope;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;)V

    :cond_0
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "SearchDataManager"

    return-object p0
.end method
