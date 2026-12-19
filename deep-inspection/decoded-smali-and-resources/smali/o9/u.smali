.class public final Lo9/u;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lo9/k0;


# direct methods
.method public constructor <init>(Lo9/k0;)V
    .locals 0

    iput-object p1, p0, Lo9/u;->a:Lo9/k0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Lo9/t;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lo9/t;

    iget v3, v2, Lo9/t;->l:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lo9/t;->l:I

    goto :goto_0

    :cond_0
    new-instance v2, Lo9/t;

    invoke-direct {v2, p0, v1}, Lo9/t;-><init>(Lo9/u;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Lo9/t;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v2, Lo9/t;->l:I

    sget-object v5, Lmm/n;->a:Lmm/n;

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v4, :cond_3

    if-eq v4, v7, :cond_2

    if-ne v4, v6, :cond_1

    iget-object v0, v2, Lo9/t;->e:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lkotlinx/coroutines/sync/Mutex;

    :try_start_0
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_3

    :catchall_0
    move-exception v0

    goto/16 :goto_6

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v2, Lo9/t;->i:Lo9/k0;

    iget-object v4, v2, Lo9/t;->h:Lkotlinx/coroutines/sync/Mutex;

    iget-object v7, v2, Lo9/t;->e:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v1, v4

    move-object v4, v7

    goto :goto_1

    :cond_3
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    const-string v10, ","

    const/4 v11, 0x0

    const/4 v12, 0x0

    sget-object v13, Lj8/j0;->E:Lj8/j0;

    const/16 v14, 0x1e

    move-object/from16 v9, p1

    invoke-static/range {v9 .. v14}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "onRemoved: "

    invoke-virtual {v4, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lo9/u;->a:Lo9/k0;

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v0, Lo9/k0;->q:Lkotlinx/coroutines/sync/Mutex;

    move-object/from16 v4, p1

    iput-object v4, v2, Lo9/t;->e:Ljava/lang/Object;

    iput-object v1, v2, Lo9/t;->h:Lkotlinx/coroutines/sync/Mutex;

    iput-object v0, v2, Lo9/t;->i:Lo9/k0;

    iput v7, v2, Lo9/t;->l:I

    invoke-interface {v1, v8, v2}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v3, :cond_4

    return-object v3

    :cond_4
    :goto_1
    :try_start_1
    iget-object v0, v0, Lo9/k0;->m:Lo9/p;

    if-eqz v0, :cond_7

    new-instance v7, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v4, v9}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ll9/a;

    iget-object v9, v9, Ll9/a;->a:Lg9/f0;

    invoke-virtual {v9}, Lg9/f0;->e()Ljava/util/List;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :catchall_1
    move-exception v0

    goto :goto_5

    :cond_5
    invoke-static {v7}, Lcn/n;->v0(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v4

    iput-object v1, v2, Lo9/t;->e:Ljava/lang/Object;

    iput-object v8, v2, Lo9/t;->h:Lkotlinx/coroutines/sync/Mutex;

    iput-object v8, v2, Lo9/t;->i:Lo9/k0;

    iput v6, v2, Lo9/t;->l:I

    invoke-virtual {v0, v4}, Lo9/p;->c(Ljava/util/List;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v5, v3, :cond_6

    return-object v3

    :cond_6
    move-object v2, v1

    :goto_3
    move-object v1, v2

    goto :goto_4

    :cond_7
    move-object v5, v8

    :goto_4
    invoke-interface {v1, v8}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object v5

    :goto_5
    move-object v2, v1

    :goto_6
    invoke-interface {v2, v8}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw v0
.end method
