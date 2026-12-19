.class public final Lg9/u1;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public final k:Lf9/t0;

.field public final l:Lg9/c;

.field public final m:Lf9/f;

.field public final n:Lf9/r1;

.field public final o:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final p:Ljava/lang/String;

.field public q:Ljava/lang/String;

.field public r:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Lf9/t0;Lg9/c;Lf9/f;Lf9/r1;Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 1

    const-string v0, "preferenceManager"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "predictEngineFactory"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appGridManager"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "searchedApplicationManager"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "PREDICT_CONTENTS"

    invoke-direct {p0, v0, p1}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p2, p0, Lg9/u1;->k:Lf9/t0;

    iput-object p3, p0, Lg9/u1;->l:Lg9/c;

    iput-object p4, p0, Lg9/u1;->m:Lf9/f;

    iput-object p5, p0, Lg9/u1;->n:Lf9/r1;

    iput-object p6, p0, Lg9/u1;->o:Lcom/honeyspace/sdk/HoneySystemSource;

    const-string p1, "SearchEngineApplicationContent"

    iput-object p1, p0, Lg9/u1;->p:Ljava/lang/String;

    const-string p1, ""

    iput-object p1, p0, Lg9/u1;->q:Ljava/lang/String;

    return-void
.end method

.method public static final j(Lg9/u1;Lg9/v;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v3, v2, Lg9/p1;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lg9/p1;

    iget v4, v3, Lg9/p1;->l:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Lg9/p1;->l:I

    goto :goto_0

    :cond_0
    new-instance v3, Lg9/p1;

    invoke-direct {v3, v0, v2}, Lg9/p1;-><init>(Lg9/u1;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Lg9/p1;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    iget v5, v3, Lg9/p1;->l:I

    const/4 v6, 0x2

    const-string v7, "null cannot be cast to non-null type com.honeyspace.search.data.Content.AppContent"

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    if-eqz v5, :cond_3

    if-eq v5, v8, :cond_2

    if-ne v5, v6, :cond_1

    iget-object v0, v3, Lg9/p1;->h:Ljava/lang/Object;

    check-cast v0, Lc9/w0;

    iget-object v1, v3, Lg9/p1;->e:Lg9/u1;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v3, Lg9/p1;->i:Lc9/w0;

    iget-object v1, v3, Lg9/p1;->h:Ljava/lang/Object;

    check-cast v1, Lg9/v;

    iget-object v5, v3, Lg9/p1;->e:Lg9/u1;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v18, v2

    move-object v2, v0

    move-object v0, v5

    move-object/from16 v5, v18

    goto/16 :goto_5

    :cond_3
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-interface/range {p2 .. p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v11, v5

    check-cast v11, Lc9/w0;

    iget-object v11, v11, Lc9/w0;->a:Ljava/lang/String;

    const-string v12, "AppTask"

    invoke-static {v11, v12}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    goto :goto_1

    :cond_5
    move-object v5, v9

    :goto_1
    move-object v2, v5

    check-cast v2, Lc9/w0;

    const-string v5, "PREDICT_CONTENTS"

    iget-object v11, v0, Lg9/u1;->p:Ljava/lang/String;

    if-eqz v2, :cond_11

    iget-object v12, v2, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_6

    goto/16 :goto_8

    :cond_6
    iget-object v13, v0, Lg9/u1;->k:Lf9/t0;

    invoke-virtual {v13}, Lf9/t0;->d()Z

    move-result v13

    if-nez v13, :cond_7

    const-string v1, "queryAppContent: suggestion off"

    invoke-static {v11, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Lc9/v0;

    iget-object v0, v0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {v1, v5, v0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    goto/16 :goto_9

    :cond_7
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v5

    iget-object v11, v0, Lg9/u1;->m:Lf9/f;

    iget v11, v11, Lf9/f;->q:I

    invoke-static {v5, v11}, Ljava/lang/Integer;->min(II)I

    move-result v5

    invoke-virtual {v12, v10, v5}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v5

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_8
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_9

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    instance-of v13, v12, Lc9/b;

    if-eqz v13, :cond_8

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_9
    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    iget-object v12, v0, Lg9/u1;->l:Lg9/c;

    if-eqz v11, :cond_c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v13, v11

    check-cast v13, Lc9/b;

    iget-object v13, v13, Lc9/b;->m:Ljava/lang/String;

    iget-object v14, v0, Lg9/f0;->h:Ljava/lang/String;

    invoke-virtual {v12, v13, v14}, Lg9/c;->a(Ljava/lang/String;Ljava/lang/String;)Lg9/f0;

    move-result-object v13

    if-eqz v13, :cond_b

    move v13, v8

    goto :goto_3

    :cond_b
    move v13, v10

    :goto_3
    if-eqz v13, :cond_a

    goto :goto_4

    :cond_c
    move-object v11, v9

    :goto_4
    check-cast v11, Lc9/b;

    if-eqz v11, :cond_f

    iget-object v5, v11, Lc9/b;->m:Ljava/lang/String;

    iput-object v5, v0, Lg9/u1;->q:Ljava/lang/String;

    iget-object v11, v0, Lg9/f0;->h:Ljava/lang/String;

    invoke-virtual {v12, v5, v11}, Lg9/c;->a(Ljava/lang/String;Ljava/lang/String;)Lg9/f0;

    move-result-object v5

    if-eqz v5, :cond_e

    iput-object v0, v3, Lg9/p1;->e:Lg9/u1;

    iput-object v1, v3, Lg9/p1;->h:Ljava/lang/Object;

    iput-object v2, v3, Lg9/p1;->i:Lc9/w0;

    iput v8, v3, Lg9/p1;->l:I

    invoke-virtual {v5, v1, v3}, Lg9/f0;->g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v4, :cond_d

    goto/16 :goto_9

    :cond_d
    :goto_5
    check-cast v5, Ljava/util/List;

    goto :goto_6

    :cond_e
    move-object v5, v9

    :goto_6
    if-eqz v5, :cond_f

    move-object v4, v5

    goto/16 :goto_9

    :cond_f
    iget-object v5, v0, Lg9/u1;->l:Lg9/c;

    iget-object v8, v2, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Lc9/b;

    iget-object v13, v8, Lc9/b;->m:Ljava/lang/String;

    iget-object v8, v2, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lc9/i0;

    invoke-virtual {v11}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v14

    iget-object v12, v0, Lg9/f0;->h:Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Lc9/b;

    iget-object v8, v8, Lc9/b;->n:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v11, "firstPackageName"

    invoke-static {v13, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "firstAppName"

    invoke-static {v14, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "keyword"

    invoke-static {v12, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "preferenceManager"

    iget-object v15, v0, Lg9/u1;->k:Lf9/t0;

    invoke-static {v15, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "className"

    invoke-static {v8, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v11, Lg9/p;

    iget-object v5, v5, Lg9/c;->d:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    move-object/from16 p0, v11

    move-object/from16 v16, v5

    move-object/from16 v17, v8

    invoke-direct/range {v11 .. v17}, Lg9/p;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lf9/t0;Lcom/honeyspace/sdk/source/ShortcutDataSource;Ljava/lang/String;)V

    iput-object v0, v3, Lg9/p1;->e:Lg9/u1;

    iput-object v2, v3, Lg9/p1;->h:Ljava/lang/Object;

    iput-object v9, v3, Lg9/p1;->i:Lc9/w0;

    iput v6, v3, Lg9/p1;->l:I

    move-object/from16 v5, p0

    invoke-virtual {v5, v1, v3}, Lg9/p;->g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_10

    goto :goto_9

    :cond_10
    move-object/from16 v18, v1

    move-object v1, v0

    move-object v0, v2

    move-object/from16 v2, v18

    :goto_7
    move-object v4, v2

    check-cast v4, Ljava/util/List;

    iget-object v0, v0, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lc9/b;

    iget-object v0, v0, Lc9/b;->m:Ljava/lang/String;

    iput-object v0, v1, Lg9/u1;->q:Ljava/lang/String;

    goto :goto_9

    :cond_11
    :goto_8
    const-string v1, "queryAppContent: empty app list"

    invoke-static {v11, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Lc9/v0;

    iget-object v0, v0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {v1, v5, v0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    :goto_9
    return-object v4
.end method


# virtual methods
.method public final d(Lg9/v;)Ljava/lang/Object;
    .locals 6

    iget-object v0, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lg9/o1;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lg9/o1;-><init>(Lg9/u1;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object p0, p0, Lg9/f0;->j:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    new-instance p2, Lkotlin/jvm/internal/z;

    invoke-direct {p2}, Lkotlin/jvm/internal/z;-><init>()V

    sget-object v0, Lnm/o;->e:Lnm/o;

    iput-object v0, p2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    new-instance v0, Lg9/t1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p2, p1, v1}, Lg9/t1;-><init>(Lg9/u1;Lkotlin/jvm/internal/z;Lg9/v;Lkotlin/coroutines/Continuation;)V

    const/4 p0, 0x1

    invoke-static {v1, v0, p0, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    iget-object p0, p2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    return-object p0
.end method
