.class public final Ls9/n0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:Ld9/w;

.field public final synthetic b:Ls9/p0;

.field public final synthetic c:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;


# direct methods
.method public constructor <init>(Ld9/w;Ls9/p0;Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;)V
    .locals 0

    iput-object p1, p0, Ls9/n0;->a:Ld9/w;

    iput-object p2, p0, Ls9/n0;->b:Ls9/p0;

    iput-object p3, p0, Ls9/n0;->c:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;Z)V
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Ls9/n0;->b:Ls9/p0;

    iget-boolean v3, v2, Ls9/p0;->i:Z

    if-nez v3, :cond_0

    move-object v3, v1

    goto :goto_0

    :cond_0
    invoke-static/range {p1 .. p1}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v3

    new-instance v15, Lt9/a;

    move-object v4, v15

    const-string v5, "DUMMY"

    const-string v6, ""

    const/4 v7, 0x0

    new-instance v9, Ljava/util/ArrayList;

    move-object v8, v9

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    move-object/from16 v25, v15

    move-object/from16 v15, v16

    const/16 v17, 0x6

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-string v23, "DUMMY"

    const v24, 0x3eff4

    invoke-direct/range {v4 .. v24}, Lt9/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/graphics/Bitmap;IIILjava/lang/String;Lum/c;Ljava/lang/String;Ls9/r;IIIILs9/k;Ls9/k;Ljava/lang/String;I)V

    move-object/from16 v4, v25

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v3}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    :goto_0
    iput-object v3, v2, Ls9/p0;->e:Ljava/util/List;

    const/4 v3, 0x1

    if-eqz p2, :cond_1

    move v4, v3

    goto :goto_1

    :cond_1
    iget-boolean v4, v2, Ls9/p0;->f:Z

    :goto_1
    iput-boolean v4, v2, Ls9/p0;->f:Z

    const/4 v4, 0x0

    invoke-static {v4, v1}, Lnm/m;->J0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lt9/a;

    const-string v6, ""

    if-eqz v5, :cond_2

    iget-object v5, v5, Lt9/a;->a:Ljava/lang/String;

    if-nez v5, :cond_3

    :cond_2
    move-object v5, v6

    :cond_3
    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v7

    const v8, -0x5207191c

    if-eq v7, v8, :cond_7

    if-eqz v7, :cond_6

    const v6, 0x8bbf75d

    if-eq v7, v6, :cond_5

    const v6, 0x61ef5b8c

    if-eq v7, v6, :cond_4

    goto :goto_2

    :cond_4
    const-string v6, "SEARCH_MORE"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    goto :goto_2

    :cond_5
    const-string v6, "com.samsung.android.app.galaxyfinder/moreoptions"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    goto :goto_2

    :cond_6
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    goto :goto_2

    :cond_7
    const-string v6, "SEARCH_PROGRESS"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    :cond_8
    move v5, v3

    goto :goto_3

    :cond_9
    :goto_2
    move v5, v4

    :goto_3
    invoke-static {v4, v1}, Lnm/m;->J0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lt9/a;

    const/4 v7, 0x0

    if-eqz v6, :cond_a

    iget-object v6, v6, Lt9/a;->b:Ljava/lang/String;

    goto :goto_4

    :cond_a
    move-object v6, v7

    :goto_4
    invoke-interface/range {p1 .. p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_b

    move v9, v4

    goto :goto_6

    :cond_b
    invoke-interface/range {p1 .. p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v9, v4

    :cond_c
    :goto_5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_e

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lt9/a;

    iget-object v10, v10, Lt9/a;->b:Ljava/lang/String;

    invoke-static {v10, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_c

    add-int/lit8 v9, v9, 0x1

    if-ltz v9, :cond_d

    goto :goto_5

    :cond_d
    invoke-static {}, Luh/a;->j0()V

    throw v7

    :cond_e
    :goto_6
    const/4 v6, 0x3

    if-nez p2, :cond_f

    if-gt v9, v6, :cond_10

    :cond_f
    if-nez v5, :cond_10

    move v5, v3

    goto :goto_7

    :cond_10
    move v5, v4

    :goto_7
    if-eqz v5, :cond_11

    const-wide/16 v8, 0xa

    goto :goto_8

    :cond_11
    const-wide/16 v8, 0x96

    :goto_8
    iget-object v5, v2, Ls9/p0;->a:Ljava/lang/String;

    if-eqz p2, :cond_12

    iget-object v10, v2, Ls9/p0;->k:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v10, v7, v3, v7}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    invoke-static {v7, v3, v7}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v7

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v10

    invoke-interface {v7, v10}, Lkotlin/coroutines/CoroutineContext;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v7

    invoke-static {v7}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    iput-object v7, v2, Ls9/p0;->k:Lkotlinx/coroutines/CoroutineScope;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "onUpdate: new card scope "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_12
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v10, "onUpdate: "

    invoke-direct {v7, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget v1, v2, Ls9/p0;->j:I

    invoke-static {v1}, Li4/e;->C(I)Ljava/lang/String;

    move-result-object v1

    const-string v7, "before Latch : "

    invoke-virtual {v7, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, v2, Ls9/p0;->l:Ljava/util/concurrent/CountDownLatch;

    const-wide/16 v10, 0x64

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v10, v11, v7}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    iget v1, v2, Ls9/p0;->j:I

    if-ne v1, v3, :cond_13

    const/4 v1, 0x2

    invoke-virtual {v2, v1}, Ls9/p0;->a(I)V

    :cond_13
    iget-object v0, v0, Ls9/n0;->c:Lcom/honeyspace/search/ui/honeypot/presentation/content/animatable/EnterAnimateRecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.search.ui.honeypot.presentation.content.card.CardAdapter"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lt9/b;

    iget-object v1, v2, Ls9/p0;->d:Ls9/m0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v0, v1, Ls9/m0;->e:Lt9/b;

    iget v7, v2, Ls9/p0;->j:I

    if-ne v7, v6, :cond_14

    goto :goto_9

    :cond_14
    move v3, v4

    :goto_9
    iput-boolean v3, v0, Lt9/b;->j:Z

    const-string v0, "request post"

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, v2, Ls9/p0;->c:Landroid/os/Handler;

    invoke-virtual {v0, v1, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
