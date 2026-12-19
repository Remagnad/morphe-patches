.class public final Lo9/d0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lkotlinx/coroutines/sync/Mutex;

.field public h:Lo9/k0;

.field public i:I

.field public final synthetic j:Lo9/k0;


# direct methods
.method public constructor <init>(Lo9/k0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lo9/d0;->j:Lo9/k0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lo9/d0;

    iget-object p0, p0, Lo9/d0;->j:Lo9/k0;

    invoke-direct {p1, p0, p2}, Lo9/d0;-><init>(Lo9/k0;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lo9/d0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lo9/d0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lo9/d0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lo9/d0;->i:I

    const/4 v3, 0x1

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-eqz v2, :cond_2

    if-eq v2, v3, :cond_1

    if-ne v2, v4, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v2, v0, Lo9/d0;->h:Lo9/k0;

    iget-object v3, v0, Lo9/d0;->e:Lkotlinx/coroutines/sync/Mutex;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Lo9/d0;->j:Lo9/k0;

    iget-object v6, v2, Lo9/k0;->q:Lkotlinx/coroutines/sync/Mutex;

    iput-object v6, v0, Lo9/d0;->e:Lkotlinx/coroutines/sync/Mutex;

    iput-object v2, v0, Lo9/d0;->h:Lo9/k0;

    iput v3, v0, Lo9/d0;->i:I

    invoke-interface {v6, v5, v0}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_3

    return-object v1

    :cond_3
    move-object v3, v6

    :goto_0
    :try_start_0
    iget-object v2, v2, Lo9/k0;->m:Lo9/p;

    if-eqz v2, :cond_4

    iget-object v6, v2, Lo9/p;->f:Ljava/util/List;

    const-string v7, "_searchResults"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    monitor-enter v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v2, v2, Lo9/p;->f:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v6

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit v6

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_4
    :goto_1
    invoke-interface {v3, v5}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    iget-object v2, v0, Lo9/d0;->j:Lo9/k0;

    iget-object v3, v2, Lo9/k0;->h:Ll9/b;

    invoke-static {v2}, Lo9/k0;->b(Lo9/k0;)Lg9/w;

    move-result-object v6

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v7, "dataModelDependencies"

    invoke-static {v6, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ll9/a;

    new-instance v9, Lg9/g3;

    check-cast v6, Lgl/t;

    iget-object v10, v6, Lgl/t;->j0:Ljavax/inject/Provider;

    invoke-interface {v10}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lf9/k2;

    const-string v11, ""

    invoke-direct {v9, v10, v11}, Lg9/g3;-><init>(Lf9/k2;Ljava/lang/String;)V

    invoke-direct {v8, v9}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v8, Ll9/a;

    new-instance v15, Lg9/c1;

    iget-object v9, v6, Lgl/t;->n0:Ljavax/inject/Provider;

    invoke-interface {v9}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lf9/e2;

    invoke-virtual {v6}, Lgl/t;->m0()Lf9/t0;

    move-result-object v11

    iget-object v12, v3, Ll9/b;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    iget-object v9, v6, Lgl/t;->m0:Ljavax/inject/Provider;

    invoke-interface {v9}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v9

    move-object v13, v9

    check-cast v13, Lf9/j;

    iget-object v14, v3, Ll9/b;->j:Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v9, v3, Ll9/b;->k:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object v5, v3, Ll9/b;->l:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object v4, v3, Ll9/b;->m:Lf9/f;

    move-object/from16 v16, v9

    move-object v9, v15

    move-object/from16 v18, v1

    move-object v1, v15

    move-object/from16 v15, v16

    move-object/from16 v16, v5

    move-object/from16 v17, v4

    invoke-direct/range {v9 .. v17}, Lg9/c1;-><init>(Lf9/e2;Lf9/t0;Lcom/honeyspace/sdk/HoneySystemSource;Lf9/j;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lf9/f;)V

    invoke-direct {v8, v1}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Ll9/a;

    new-instance v4, Lg9/g2;

    iget-object v5, v6, Lgl/t;->q0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lf9/v0;

    invoke-virtual {v6}, Lgl/t;->m0()Lf9/t0;

    move-result-object v8

    invoke-direct {v4, v5, v8}, Lg9/g2;-><init>(Lf9/v0;Lf9/t0;)V

    invoke-direct {v1, v4}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Ll9/a;

    new-instance v4, Lg9/d3;

    iget-object v5, v6, Lgl/t;->p0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lf9/u1;

    invoke-virtual {v6}, Lgl/t;->m0()Lf9/t0;

    move-result-object v8

    iget-object v9, v6, Lgl/t;->y0:Ljavax/inject/Provider;

    invoke-interface {v9}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lf9/f0;

    invoke-direct {v4, v5, v8, v9}, Lg9/d3;-><init>(Lf9/u1;Lf9/t0;Lf9/f0;)V

    invoke-direct {v1, v4}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Ll9/a;

    new-instance v4, Lg9/b2;

    invoke-virtual {v6}, Lgl/t;->m0()Lf9/t0;

    move-result-object v5

    iget-object v8, v6, Lgl/t;->x0:Ljavax/inject/Provider;

    invoke-interface {v8}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lf9/m0;

    iget-object v3, v3, Ll9/b;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-direct {v4, v5, v8, v3}, Lg9/b2;-><init>(Lf9/t0;Lf9/m0;Lcom/honeyspace/sdk/HoneySystemSource;)V

    invoke-direct {v1, v4}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Ll9/a;

    new-instance v3, Lg9/g2;

    iget-object v4, v6, Lgl/t;->l0:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lf9/y;

    invoke-virtual {v6}, Lgl/t;->m0()Lf9/t0;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lg9/g2;-><init>(Lf9/y;Lf9/t0;)V

    invoke-direct {v1, v3}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object v7, v2, Lo9/k0;->n:Ljava/util/List;

    iget-object v1, v0, Lo9/d0;->j:Lo9/k0;

    iget-object v2, v1, Lo9/k0;->n:Ljava/util/List;

    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v2, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ll9/a;

    iget-object v4, v4, Ll9/a;->a:Lg9/f0;

    invoke-virtual {v4}, Lg9/f0;->e()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    invoke-static {v3}, Lcn/n;->v0(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v2

    iget-object v3, v0, Lo9/d0;->j:Lo9/k0;

    new-instance v4, Lo9/s;

    const/4 v5, 0x2

    invoke-direct {v4, v3, v5}, Lo9/s;-><init>(Lo9/k0;I)V

    invoke-static {v2, v4}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Lo9/k0;->o:Ljava/util/List;

    iget-object v1, v0, Lo9/d0;->j:Lo9/k0;

    new-instance v2, Lg9/v;

    iget-object v3, v1, Lo9/k0;->e:Landroid/content/Context;

    iget-object v4, v1, Lo9/k0;->k:Landroid/os/CancellationSignal;

    iget-object v5, v1, Lo9/k0;->l:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object v6, v0, Lo9/d0;->j:Lo9/k0;

    iget-object v6, v6, Lo9/k0;->j:Lg9/a;

    invoke-direct {v2, v3, v4, v5, v6}, Lg9/v;-><init>(Landroid/content/Context;Landroid/os/CancellationSignal;Lkotlinx/coroutines/CoroutineScope;Lg9/a;)V

    iput-object v2, v1, Lo9/k0;->p:Lg9/v;

    iget-object v1, v0, Lo9/d0;->j:Lo9/k0;

    iget-object v2, v1, Lo9/k0;->n:Ljava/util/List;

    iget-object v3, v1, Lo9/k0;->p:Lg9/v;

    const/4 v4, 0x0

    iput-object v4, v0, Lo9/d0;->e:Lkotlinx/coroutines/sync/Mutex;

    iput-object v4, v0, Lo9/d0;->h:Lo9/k0;

    const/4 v4, 0x2

    iput v4, v0, Lo9/d0;->i:I

    invoke-static {v1, v2, v3, v0}, Lo9/k0;->a(Lo9/k0;Ljava/util/List;Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, v18

    if-ne v0, v1, :cond_6

    return-object v1

    :cond_6
    :goto_3
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0

    :catchall_1
    move-exception v0

    const/4 v1, 0x0

    invoke-interface {v3, v1}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw v0
.end method
