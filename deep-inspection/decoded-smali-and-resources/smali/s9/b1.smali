.class public final Ls9/b1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/util/List;

.field public final b:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;)V
    .locals 1

    const-string v0, "prevResults"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "nextResults"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls9/b1;->a:Ljava/util/List;

    iput-object p2, p0, Ls9/b1;->b:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final a(Ls9/y0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Ls9/a1;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Ls9/a1;

    iget v4, v3, Ls9/a1;->l:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Ls9/a1;->l:I

    goto :goto_0

    :cond_0
    new-instance v3, Ls9/a1;

    invoke-direct {v3, v0, v2}, Ls9/a1;-><init>(Ls9/b1;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Ls9/a1;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    iget v5, v3, Ls9/a1;->l:I

    sget-object v6, Lmm/n;->a:Lmm/n;

    const/4 v7, 0x2

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eqz v5, :cond_4

    if-eq v5, v10, :cond_3

    if-eq v5, v7, :cond_2

    if-ne v5, v8, :cond_1

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_e

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v3, Ls9/a1;->h:Ljava/util/List;

    iget-object v1, v3, Ls9/a1;->e:Ls9/y0;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_d

    :cond_3
    iget-object v0, v3, Ls9/a1;->i:Ljava/util/ArrayList;

    iget-object v1, v3, Ls9/a1;->h:Ljava/util/List;

    iget-object v5, v3, Ls9/a1;->e:Ls9/y0;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v2, v1

    move-object v1, v5

    goto/16 :goto_c

    :cond_4
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v5, v0, Ls9/b1;->b:Ljava/util/List;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    iget-object v14, v0, Ls9/b1;->a:Ljava/util/List;

    if-eqz v12, :cond_a

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v15, v12

    check-cast v15, Lc9/w0;

    instance-of v13, v14, Ljava/util/Collection;

    if-eqz v13, :cond_5

    invoke-interface {v14}, Ljava/util/Collection;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_5

    goto :goto_4

    :cond_5
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_8

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lc9/w0;

    invoke-virtual {v14}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v15}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-static {v14, v15}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    move v7, v10

    goto :goto_3

    :cond_6
    const/4 v7, 0x0

    :goto_3
    if-eqz v7, :cond_7

    move v13, v10

    goto :goto_5

    :cond_7
    const/4 v7, 0x2

    const/4 v8, 0x3

    goto :goto_2

    :cond_8
    :goto_4
    const/4 v13, 0x0

    :goto_5
    if-eqz v13, :cond_9

    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9
    const/4 v7, 0x2

    const/4 v8, 0x3

    goto :goto_1

    :cond_a
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_b
    :goto_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_f

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v11, v8

    check-cast v11, Lc9/w0;

    instance-of v12, v14, Ljava/util/Collection;

    if-eqz v12, :cond_c

    invoke-interface {v14}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_c

    goto :goto_7

    :cond_c
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_d
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_e

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lc9/w0;

    invoke-virtual {v13}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v15}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_d

    move v11, v10

    goto :goto_8

    :cond_e
    :goto_7
    const/4 v11, 0x0

    :goto_8
    if-nez v11, :cond_b

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_f
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_10
    :goto_9
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_14

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Lc9/w0;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_11

    goto :goto_a

    :cond_11
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_12
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_13

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lc9/w0;

    invoke-virtual {v14}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_12

    move v12, v10

    goto :goto_b

    :cond_13
    :goto_a
    const/4 v12, 0x0

    :goto_b
    if-nez v12, :cond_10

    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_14
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    xor-int/2addr v5, v10

    if-eqz v5, :cond_15

    iput-object v1, v3, Ls9/a1;->e:Ls9/y0;

    iput-object v2, v3, Ls9/a1;->h:Ljava/util/List;

    iput-object v0, v3, Ls9/a1;->i:Ljava/util/ArrayList;

    iput v10, v3, Ls9/a1;->l:I

    invoke-virtual {v1, v7}, Ls9/y0;->b(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v5

    if-ne v5, v4, :cond_15

    return-object v4

    :cond_15
    :goto_c
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    xor-int/2addr v5, v10

    if-eqz v5, :cond_16

    iput-object v1, v3, Ls9/a1;->e:Ls9/y0;

    iput-object v0, v3, Ls9/a1;->h:Ljava/util/List;

    iput-object v9, v3, Ls9/a1;->i:Ljava/util/ArrayList;

    const/4 v5, 0x2

    iput v5, v3, Ls9/a1;->l:I

    invoke-virtual {v1, v2, v3}, Ls9/y0;->c(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_16

    return-object v4

    :cond_16
    :goto_d
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v10

    if-eqz v2, :cond_17

    iput-object v9, v3, Ls9/a1;->e:Ls9/y0;

    iput-object v9, v3, Ls9/a1;->h:Ljava/util/List;

    iput-object v9, v3, Ls9/a1;->i:Ljava/util/ArrayList;

    const/4 v2, 0x3

    iput v2, v3, Ls9/a1;->l:I

    invoke-virtual {v1, v0}, Ls9/y0;->a(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v0

    if-ne v0, v4, :cond_17

    return-object v4

    :cond_17
    :goto_e
    return-object v6
.end method
