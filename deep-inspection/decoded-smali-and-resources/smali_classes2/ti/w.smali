.class public final Lti/w;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lui/b;

.field public final h:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

.field public final i:Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase;

.field public final j:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lui/b;Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "itemDao"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemFactory"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "database"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lti/w;->e:Lui/b;

    iput-object p2, p0, Lti/w;->h:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

    iput-object p3, p0, Lti/w;->i:Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase;

    const-string p1, "AppsEdge.DBHelper"

    iput-object p1, p0, Lti/w;->j:Ljava/lang/String;

    return-void
.end method

.method public static final a(Lti/w;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lti/q;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lti/q;

    iget v1, v0, Lti/q;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lti/q;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lti/q;

    invoke-direct {v0, p0, p1}, Lti/q;-><init>(Lti/w;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lti/q;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lti/q;->j:I

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eqz v2, :cond_3

    if-eq v2, v3, :cond_2

    if-ne v2, v4, :cond_1

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lti/q;->e:Lti/w;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const-string p1, "rearrangePosition"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p0, v0, Lti/q;->e:Lti/w;

    iput v3, v0, Lti/q;->j:I

    iget-object p1, p0, Lti/w;->e:Lui/b;

    check-cast p1, Lui/h;

    invoke-virtual {p1, v0}, Lui/h;->d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    goto :goto_4

    :cond_4
    :goto_1
    check-cast p1, Ljava/util/List;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v3, 0x0

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v7, v3, 0x1

    if-ltz v3, :cond_6

    check-cast v5, Lui/i;

    iget v6, v5, Lui/i;->d:I

    if-eq v6, v3, :cond_5

    iput v3, v5, Lui/i;->d:I

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    move v3, v7

    goto :goto_2

    :cond_6
    invoke-static {}, Luh/a;->k0()V

    throw v6

    :cond_7
    iget-object p0, p0, Lti/w;->e:Lui/b;

    iput-object v6, v0, Lti/q;->e:Lti/w;

    iput v4, v0, Lti/q;->j:I

    check-cast p0, Lui/h;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Lui/c;

    invoke-direct {p1, p0, v2}, Lui/c;-><init>(Lui/h;Ljava/util/ArrayList;)V

    iget-object p0, p0, Lui/h;->a:Lf3/d0;

    invoke-static {p0, p1, v0}, Ltm/a;->w0(Lf3/d0;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_8

    goto :goto_4

    :cond_8
    :goto_3
    sget-object v1, Lmm/n;->a:Lmm/n;

    :goto_4
    return-object v1
.end method

.method public static final b(Lti/w;Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v3, v2, Lti/r;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lti/r;

    iget v4, v3, Lti/r;->m:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Lti/r;->m:I

    goto :goto_0

    :cond_0
    new-instance v3, Lti/r;

    invoke-direct {v3, v0, v2}, Lti/r;-><init>(Lti/w;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Lti/r;->k:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    iget v5, v3, Lti/r;->m:I

    sget-object v6, Lmm/n;->a:Lmm/n;

    const/4 v7, 0x0

    const/4 v8, 0x5

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, -0x1

    const/4 v13, 0x3

    const/4 v14, 0x2

    if-eqz v5, :cond_6

    if-eq v5, v11, :cond_5

    if-eq v5, v14, :cond_4

    if-eq v5, v13, :cond_3

    if-eq v5, v9, :cond_2

    if-ne v5, v8, :cond_1

    iget v7, v3, Lti/r;->j:I

    iget-object v0, v3, Lti/r;->h:Ljava/lang/Object;

    check-cast v0, Ljava/util/Iterator;

    iget-object v1, v3, Lti/r;->e:Lti/w;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_8

    :cond_3
    iget-object v0, v3, Lti/r;->h:Ljava/lang/Object;

    check-cast v0, Lui/i;

    iget-object v1, v3, Lti/r;->e:Lti/w;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_4
    iget-object v0, v3, Lti/r;->i:Ljava/util/ArrayList;

    iget-object v1, v3, Lti/r;->h:Ljava/lang/Object;

    check-cast v1, Lui/i;

    iget-object v5, v3, Lti/r;->e:Lti/w;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_5
    iget-object v0, v3, Lti/r;->h:Ljava/lang/Object;

    check-cast v0, Lui/i;

    iget-object v1, v3, Lti/r;->e:Lti/w;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v17, v1

    move-object v1, v0

    move-object/from16 v0, v17

    goto :goto_1

    :cond_6
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget v2, v1, Lui/i;->a:I

    if-gtz v2, :cond_7

    goto/16 :goto_8

    :cond_7
    iget v2, v1, Lui/i;->b:I

    if-ne v2, v12, :cond_8

    goto/16 :goto_8

    :cond_8
    iput-object v0, v3, Lti/r;->e:Lti/w;

    iput-object v1, v3, Lti/r;->h:Ljava/lang/Object;

    iput v11, v3, Lti/r;->m:I

    iget-object v5, v0, Lti/w;->e:Lui/b;

    check-cast v5, Lui/h;

    invoke-virtual {v5, v2, v3}, Lui/h;->b(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_9

    goto/16 :goto_9

    :cond_9
    :goto_1
    check-cast v2, Ljava/util/Collection;

    invoke-static {v2}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-static {v2}, Luh/a;->C(Ljava/util/Collection;)Lan/c;

    move-result-object v5

    invoke-virtual {v5}, Lan/a;->u()Lan/b;

    move-result-object v5

    :goto_2
    iget-boolean v15, v5, Lan/b;->i:Z

    if-eqz v15, :cond_c

    invoke-virtual {v5}, Lnm/t;->next()Ljava/lang/Object;

    move-result-object v15

    move-object/from16 v16, v15

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->intValue()I

    move-result v8

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lui/i;

    iget v8, v8, Lui/i;->a:I

    iget v9, v1, Lui/i;->a:I

    if-ne v8, v9, :cond_a

    move v8, v11

    goto :goto_3

    :cond_a
    move v8, v7

    :goto_3
    if-eqz v8, :cond_b

    goto :goto_4

    :cond_b
    const/4 v8, 0x5

    const/4 v9, 0x4

    goto :goto_2

    :cond_c
    move-object v15, v10

    :goto_4
    check-cast v15, Ljava/lang/Integer;

    if-eqz v15, :cond_d

    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lui/i;

    :cond_d
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ne v5, v11, :cond_10

    iget-object v5, v0, Lti/w;->e:Lui/b;

    iget v8, v1, Lui/i;->b:I

    iput-object v0, v3, Lti/r;->e:Lti/w;

    iput-object v1, v3, Lti/r;->h:Ljava/lang/Object;

    iput-object v2, v3, Lti/r;->i:Ljava/util/ArrayList;

    iput v14, v3, Lti/r;->m:I

    check-cast v5, Lui/h;

    invoke-virtual {v5, v8, v3}, Lui/h;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v4, :cond_e

    goto/16 :goto_9

    :cond_e
    move-object/from16 v17, v5

    move-object v5, v0

    move-object v0, v2

    move-object/from16 v2, v17

    :goto_5
    check-cast v2, Lui/i;

    if-eqz v2, :cond_13

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lui/i;

    iput v12, v8, Lui/i;->b:I

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lui/i;

    iget v2, v2, Lui/i;->d:I

    iput v2, v8, Lui/i;->d:I

    iget-object v2, v5, Lti/w;->e:Lui/b;

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lui/i;

    iput-object v5, v3, Lti/r;->e:Lti/w;

    iput-object v1, v3, Lti/r;->h:Ljava/lang/Object;

    iput-object v10, v3, Lti/r;->i:Ljava/util/ArrayList;

    iput v13, v3, Lti/r;->m:I

    check-cast v2, Lui/h;

    invoke-virtual {v2, v0, v3}, Lui/h;->h(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_f

    goto :goto_9

    :cond_f
    move-object v0, v1

    move-object v1, v5

    :goto_6
    iget-object v1, v1, Lti/w;->e:Lui/b;

    iget v0, v0, Lui/i;->b:I

    iput-object v10, v3, Lti/r;->e:Lti/w;

    iput-object v10, v3, Lti/r;->h:Ljava/lang/Object;

    const/4 v2, 0x4

    iput v2, v3, Lti/r;->m:I

    check-cast v1, Lui/h;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lui/d;

    invoke-direct {v2, v0, v7, v1}, Lui/d;-><init>(IILjava/lang/Object;)V

    iget-object v0, v1, Lui/h;->a:Lf3/d0;

    invoke-static {v0, v2, v3}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_13

    goto :goto_9

    :cond_10
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object/from16 v17, v1

    move-object v1, v0

    move-object/from16 v0, v17

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v5, v7, 0x1

    if-ltz v7, :cond_12

    check-cast v2, Lui/i;

    iput v7, v2, Lui/i;->d:I

    iget-object v7, v1, Lti/w;->e:Lui/b;

    iput-object v1, v3, Lti/r;->e:Lti/w;

    iput-object v0, v3, Lti/r;->h:Ljava/lang/Object;

    iput v5, v3, Lti/r;->j:I

    const/4 v8, 0x5

    iput v8, v3, Lti/r;->m:I

    check-cast v7, Lui/h;

    invoke-virtual {v7, v2, v3}, Lui/h;->h(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_11

    goto :goto_9

    :cond_11
    move v7, v5

    goto :goto_7

    :cond_12
    invoke-static {}, Luh/a;->k0()V

    throw v10

    :cond_13
    :goto_8
    move-object v4, v6

    :goto_9
    return-object v4
.end method


# virtual methods
.method public final c(ILcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11

    instance-of v0, p3, Lti/d;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lti/d;

    iget v1, v0, Lti/d;->m:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lti/d;->m:I

    goto :goto_0

    :cond_0
    new-instance v0, Lti/d;

    invoke-direct {v0, p0, p3}, Lti/d;-><init>(Lti/w;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lti/d;->k:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lti/d;->m:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x1

    const/4 v5, 0x4

    const/4 v6, 0x3

    const/4 v7, 0x2

    if-eqz v2, :cond_5

    if-eq v2, v4, :cond_4

    if-eq v2, v7, :cond_3

    if-eq v2, v6, :cond_2

    if-ne v2, v5, :cond_1

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget p0, v0, Lti/d;->j:I

    iget-wide p1, v0, Lti/d;->i:J

    iget-object v2, v0, Lti/d;->h:Ljava/lang/Object;

    check-cast v2, Ljava/util/Iterator;

    iget-object v4, v0, Lti/d;->e:Lti/w;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_3
    iget-object p0, v0, Lti/d;->h:Ljava/lang/Object;

    move-object p2, p0

    check-cast p2, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    iget-object p0, v0, Lti/d;->e:Lti/w;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_3

    :cond_4
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_5
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v2, "addItem : pos="

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " item="

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of p3, p2, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/ComponentItem;

    if-eqz p3, :cond_6

    move p3, v4

    goto :goto_1

    :cond_6
    instance-of p3, p2, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/RestoreItem;

    :goto_1
    iget-object v2, p0, Lti/w;->e:Lui/b;

    if-eqz p3, :cond_8

    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object p0

    iput p1, p0, Lui/i;->d:I

    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object p0

    iput v4, v0, Lti/d;->m:I

    check-cast v2, Lui/h;

    invoke-virtual {v2, p0, v0}, Lui/h;->g(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_7

    return-object v1

    :cond_7
    :goto_2
    return-object v3

    :cond_8
    instance-of p3, p2, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/FolderItem;

    if-eqz p3, :cond_b

    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object p3

    iput p1, p3, Lui/i;->d:I

    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object p1

    iput-object p0, v0, Lti/d;->e:Lti/w;

    iput-object p2, v0, Lti/d;->h:Ljava/lang/Object;

    iput v7, v0, Lti/d;->m:I

    check-cast v2, Lui/h;

    invoke-virtual {v2, p1, v0}, Lui/h;->g(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_9

    return-object v1

    :cond_9
    :goto_3
    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    check-cast p2, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/FolderItem;

    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/FolderItem;->getItemList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 p1, 0x0

    move-wide v9, v4

    move-object v4, p0

    move p0, p1

    move-wide p1, v9

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_d

    add-int/lit8 p3, p0, 0x1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    invoke-virtual {v5}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v7

    long-to-int v8, p1

    iput v8, v7, Lui/i;->b:I

    invoke-virtual {v5}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v7

    iput p0, v7, Lui/i;->d:I

    iget-object p0, v4, Lti/w;->e:Lui/b;

    invoke-virtual {v5}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v5

    iput-object v4, v0, Lti/d;->e:Lti/w;

    iput-object v2, v0, Lti/d;->h:Ljava/lang/Object;

    iput-wide p1, v0, Lti/d;->i:J

    iput p3, v0, Lti/d;->j:I

    iput v6, v0, Lti/d;->m:I

    check-cast p0, Lui/h;

    invoke-virtual {p0, v5, v0}, Lui/h;->g(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_a

    return-object v1

    :cond_a
    move p0, p3

    goto :goto_4

    :cond_b
    instance-of p0, p2, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/PairItem;

    if-eqz p0, :cond_d

    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getKey()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_c

    return-object v3

    :cond_c
    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object p0

    iput p1, p0, Lui/i;->d:I

    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object p0

    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getKey()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lui/i;->j:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object p0

    iput v5, v0, Lti/d;->m:I

    check-cast v2, Lui/h;

    invoke-virtual {v2, p0, v0}, Lui/h;->g(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_d

    return-object v1

    :cond_d
    :goto_5
    return-object v3
.end method

.method public final d(Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p2, Lti/c;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lti/c;

    iget v1, v0, Lti/c;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lti/c;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lti/c;

    invoke-direct {v0, p0, p2}, Lti/c;-><init>(Lti/w;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lti/c;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lti/c;->k:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lti/c;->h:Lti/w;

    iget-object p1, v0, Lti/c;->e:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iput-object p1, v0, Lti/c;->e:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    iput-object p0, v0, Lti/c;->h:Lti/w;

    iput v4, v0, Lti/c;->k:I

    iget-object p2, p0, Lti/w;->e:Lui/b;

    check-cast p2, Lui/h;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    const-string v4, "SELECT COUNT(position) FROM item WHERE container_id == -1"

    invoke-static {v2, v4}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v2

    new-instance v4, Landroid/os/CancellationSignal;

    invoke-direct {v4}, Landroid/os/CancellationSignal;-><init>()V

    new-instance v5, Lui/e;

    const/4 v6, 0x7

    invoke-direct {v5, p2, v2, v6}, Lui/e;-><init>(Lui/h;Lf3/l0;I)V

    iget-object p2, p2, Lui/h;->a:Lf3/d0;

    invoke-static {p2, v4, v5, v0}, Lgi/k;->v(Lf3/d0;Landroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    const/4 v2, 0x0

    iput-object v2, v0, Lti/c;->e:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    iput-object v2, v0, Lti/c;->h:Lti/w;

    iput v3, v0, Lti/c;->k:I

    invoke-virtual {p0, p2, p1, v0}, Lti/w;->c(ILcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_5

    return-object v1

    :cond_5
    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final e(Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9

    instance-of v0, p2, Lti/e;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lti/e;

    iget v1, v0, Lti/e;->i:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lti/e;->i:I

    goto :goto_0

    :cond_0
    new-instance v0, Lti/e;

    invoke-direct {v0, p0, p2}, Lti/e;-><init>(Lti/w;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lti/e;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lti/e;->i:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "addItemAfterCheck : item="

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object p2

    iget-object p2, p2, Lui/i;->e:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v2

    iget v2, v2, Lui/i;->f:I

    iget-object v4, p0, Lti/w;->e:Lui/b;

    check-cast v4, Lui/h;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v5, 0x2

    const-string v6, "SELECT EXISTS(SELECT * FROM item WHERE component_name = ? AND user_id = ?)"

    invoke-static {v5, v6}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v6

    if-nez p2, :cond_3

    invoke-virtual {v6, v3}, Lf3/l0;->L(I)V

    goto :goto_1

    :cond_3
    invoke-virtual {v6, v3, p2}, Lf3/l0;->i(ILjava/lang/String;)V

    :goto_1
    int-to-long v7, v2

    invoke-virtual {v6, v5, v7, v8}, Lf3/l0;->x(IJ)V

    iget-object p2, v4, Lui/h;->a:Lf3/d0;

    invoke-virtual {p2}, Lf3/d0;->b()V

    invoke-static {p2, v6}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object p2

    :try_start_0
    invoke-interface {p2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    const/4 v4, 0x0

    if-eqz v2, :cond_4

    invoke-interface {p2, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_4

    move v2, v3

    goto :goto_2

    :cond_4
    move v2, v4

    :goto_2
    invoke-interface {p2}, Landroid/database/Cursor;->close()V

    invoke-virtual {v6}, Lf3/l0;->Z()V

    if-eqz v2, :cond_5

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "already exist : item="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_5
    iput v3, v0, Lti/e;->i:I

    invoke-virtual {p0, p1, v0}, Lti/w;->d(Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_6

    return-object v1

    :cond_6
    :goto_3
    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    invoke-interface {p2}, Landroid/database/Cursor;->close()V

    invoke-virtual {v6}, Lf3/l0;->Z()V

    throw p0
.end method

.method public final f(IILui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11

    instance-of v0, p4, Lti/g;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lti/g;

    iget v1, v0, Lti/g;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lti/g;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lti/g;

    invoke-direct {v0, p0, p4}, Lti/g;-><init>(Lti/w;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Lti/g;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lti/g;->j:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lti/g;->e:Lkotlin/jvm/internal/x;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v2, "createFolder : "

    invoke-direct {p4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " -> "

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " item="

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p0, p4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p4, -0x1

    if-ne p1, p2, :cond_3

    invoke-static {p4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_3
    new-instance v2, Lkotlin/jvm/internal/x;

    invoke-direct {v2}, Lkotlin/jvm/internal/x;-><init>()V

    iput p4, v2, Lkotlin/jvm/internal/x;->e:I

    new-instance p4, Lti/h;

    const/4 v10, 0x0

    move-object v4, p4

    move v5, p1

    move v6, p2

    move-object v7, v2

    move-object v8, p0

    move-object v9, p3

    invoke-direct/range {v4 .. v10}, Lti/h;-><init>(IILkotlin/jvm/internal/x;Lti/w;Lui/i;Lkotlin/coroutines/Continuation;)V

    iput-object v2, v0, Lti/g;->e:Lkotlin/jvm/internal/x;

    iput v3, v0, Lti/g;->j:I

    iget-object p0, p0, Lti/w;->i:Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase;

    invoke-static {p0, p4, v0}, Ltm/a;->w0(Lf3/d0;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_4

    return-object v1

    :cond_4
    move-object p0, v2

    :goto_1
    iget p0, p0, Lkotlin/jvm/internal/x;->e:I

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public final g(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    const-string v0, "deleteAllItems"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lti/w;->e:Lui/b;

    check-cast p0, Lui/h;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lw8/k;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Lw8/k;-><init>(ILjava/lang/Object;)V

    iget-object p0, p0, Lui/h;->a:Lf3/d0;

    invoke-static {p0, v0, p1}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lti/w;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final h(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "deleteItem : id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Lti/i;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lti/i;-><init>(Lti/w;ILkotlin/coroutines/Continuation;)V

    iget-object p0, p0, Lti/w;->i:Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase;

    invoke-static {p0, v0, p2}, Ltm/a;->w0(Lf3/d0;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final i(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "deleteItemInFolder : id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Lti/j;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lti/j;-><init>(Lti/w;ILkotlin/coroutines/Continuation;)V

    iget-object p0, p0, Lti/w;->i:Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase;

    invoke-static {p0, v0, p2}, Ltm/a;->w0(Lf3/d0;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final j()Ljava/util/ArrayList;
    .locals 25

    move-object/from16 v0, p0

    const-string v1, "getAllItems"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v0, Lti/w;->e:Lui/b;

    check-cast v0, Lui/h;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "SELECT * FROM item ORDER BY position"

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    iget-object v0, v0, Lui/h;->a:Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->b()V

    invoke-static {v0, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v2

    :try_start_0
    const-string v0, "id"

    invoke-static {v2, v0}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    const-string v3, "container_id"

    invoke-static {v2, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    const-string v4, "type"

    invoke-static {v2, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    const-string v5, "position"

    invoke-static {v2, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "component_name"

    invoke-static {v2, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "user_id"

    invoke-static {v2, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "label"

    invoke-static {v2, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "color_index"

    invoke-static {v2, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "options"

    invoke-static {v2, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "intent"

    invoke-static {v2, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    new-instance v12, Ljava/util/ArrayList;

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v13

    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(I)V

    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v13

    if-eqz v13, :cond_3

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v15

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v18

    invoke-interface {v2, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v13

    const/4 v14, 0x0

    if-eqz v13, :cond_0

    move-object/from16 v19, v14

    goto :goto_1

    :cond_0
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v19, v13

    :goto_1
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v20

    invoke-interface {v2, v8}, Landroid/database/Cursor;->isNull(I)Z

    move-result v13

    if-eqz v13, :cond_1

    move-object/from16 v21, v14

    goto :goto_2

    :cond_1
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v21, v13

    :goto_2
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v22

    invoke-interface {v2, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v23

    invoke-interface {v2, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v13

    if-eqz v13, :cond_2

    move-object/from16 v24, v14

    goto :goto_3

    :cond_2
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v24, v13

    :goto_3
    new-instance v13, Lui/i;

    move-object v14, v13

    invoke-direct/range {v14 .. v24}, Lui/i;-><init>(IIIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;)V

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    return-object v12

    :catchall_0
    move-exception v0

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    throw v0
.end method

.method public final k(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    const-string v0, "getAllItemsFlow"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lti/w;->e:Lui/b;

    check-cast p0, Lui/h;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "SELECT * FROM item ORDER BY position"

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v0

    new-instance v1, Landroid/os/CancellationSignal;

    invoke-direct {v1}, Landroid/os/CancellationSignal;-><init>()V

    new-instance v2, Lui/e;

    const/4 v3, 0x5

    invoke-direct {v2, p0, v0, v3}, Lui/e;-><init>(Lui/h;Lf3/l0;I)V

    iget-object p0, p0, Lui/h;->a:Lf3/d0;

    invoke-static {p0, v1, v2, p1}, Lgi/k;->v(Lf3/d0;Landroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final l(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p1, Lti/k;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lti/k;

    iget v1, v0, Lti/k;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lti/k;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lti/k;

    invoke-direct {v0, p0, p1}, Lti/k;-><init>(Lti/w;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lti/k;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lti/k;->j:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lti/k;->e:Lti/w;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const-string p1, "getComponentItems"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p0, v0, Lti/k;->e:Lti/w;

    iput v3, v0, Lti/k;->j:I

    iget-object p1, p0, Lti/w;->e:Lui/b;

    check-cast p1, Lui/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "SELECT * FROM item WHERE type == 0"

    const/4 v3, 0x0

    invoke-static {v3, v2}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v2

    new-instance v3, Landroid/os/CancellationSignal;

    invoke-direct {v3}, Landroid/os/CancellationSignal;-><init>()V

    new-instance v4, Lui/e;

    const/4 v5, 0x2

    invoke-direct {v4, p1, v2, v5}, Lui/e;-><init>(Lui/h;Lf3/l0;I)V

    iget-object p1, p1, Lui/h;->a:Lf3/d0;

    invoke-static {p1, v3, v4, v0}, Lgi/k;->v(Lf3/d0;Landroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    check-cast p1, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lui/i;

    iget-object v2, p0, Lti/w;->h:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

    invoke-virtual {v2, v1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    return-object v0
.end method

.method public final m(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p2, Lti/l;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lti/l;

    iget v1, v0, Lti/l;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lti/l;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lti/l;

    invoke-direct {v0, p0, p2}, Lti/l;-><init>(Lti/w;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lti/l;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lti/l;->k:I

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eqz v2, :cond_3

    if-eq v2, v3, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, Lti/l;->h:Ljava/util/List;

    iget-object p1, v0, Lti/l;->e:Lti/w;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lti/l;->h:Ljava/util/List;

    iget-object p1, v0, Lti/l;->e:Lti/w;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v5, p2

    move-object p2, p0

    move-object p0, p1

    move-object p1, v5

    goto :goto_1

    :cond_3
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p0, v0, Lti/l;->e:Lti/w;

    iput-object p2, v0, Lti/l;->h:Ljava/util/List;

    iput v3, v0, Lti/l;->k:I

    iget-object v2, p0, Lti/w;->e:Lui/b;

    check-cast v2, Lui/h;

    invoke-virtual {v2, p1, v0}, Lui/h;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    check-cast p1, Lui/i;

    if-eqz p1, :cond_9

    iget v2, p1, Lui/i;->c:I

    if-ne v2, v4, :cond_8

    iget-object v2, p0, Lti/w;->e:Lui/b;

    iget p1, p1, Lui/i;->a:I

    iput-object p0, v0, Lti/l;->e:Lti/w;

    iput-object p2, v0, Lti/l;->h:Ljava/util/List;

    iput v4, v0, Lti/l;->k:I

    check-cast v2, Lui/h;

    invoke-virtual {v2, p1, v0}, Lui/h;->b(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_5

    return-object v1

    :cond_5
    move-object v5, p1

    move-object p1, p0

    move-object p0, p2

    move-object p2, v5

    :goto_2
    check-cast p2, Ljava/lang/Iterable;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_6
    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lui/i;

    iget v1, v0, Lui/i;->c:I

    if-nez v1, :cond_6

    iget-object v1, p1, Lti/w;->h:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

    invoke-virtual {v1, v0}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_7
    move-object p2, p0

    goto :goto_4

    :cond_8
    if-nez v2, :cond_9

    iget-object p0, p0, Lti/w;->h:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    :goto_4
    return-object p2
.end method

.method public final n(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p1, Lti/m;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lti/m;

    iget v1, v0, Lti/m;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lti/m;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lti/m;

    invoke-direct {v0, p0, p1}, Lti/m;-><init>(Lti/w;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lti/m;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lti/m;->j:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lti/m;->e:Lti/w;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iput-object p0, v0, Lti/m;->e:Lti/w;

    iput v3, v0, Lti/m;->j:I

    iget-object p1, p0, Lti/w;->e:Lui/b;

    check-cast p1, Lui/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "SELECT * FROM item WHERE type == 4"

    const/4 v3, 0x0

    invoke-static {v3, v2}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v2

    new-instance v3, Landroid/os/CancellationSignal;

    invoke-direct {v3}, Landroid/os/CancellationSignal;-><init>()V

    new-instance v4, Lui/e;

    const/4 v5, 0x3

    invoke-direct {v4, p1, v2, v5}, Lui/e;-><init>(Lui/h;Lf3/l0;I)V

    iget-object p1, p1, Lui/h;->a:Lf3/d0;

    invoke-static {p1, v3, v4, v0}, Lgi/k;->v(Lf3/d0;Landroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    check-cast p1, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lui/i;

    iget-object v2, p0, Lti/w;->h:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

    invoke-virtual {v2, v1}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    return-object v0
.end method

.method public final o(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    const-string v0, "insertAllItems"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lti/w;->e:Lui/b;

    check-cast p0, Lui/h;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lw8/g;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0, p1}, Lw8/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object p0, p0, Lui/h;->a:Lf3/d0;

    invoke-static {p0, v0, p2}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final p(Lui/i;Ljava/util/List;Lkotlin/coroutines/jvm/internal/SuspendLambda;)Ljava/lang/Object;
    .locals 3

    if-eqz p2, :cond_1

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    sget-object v1, Lmm/n;->a:Lmm/n;

    if-eqz v0, :cond_2

    return-object v1

    :cond_2
    new-instance v0, Lti/n;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, p2, v2}, Lti/n;-><init>(Lti/w;Lui/i;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    iget-object p0, p0, Lti/w;->i:Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase;

    invoke-static {p0, v0, p3}, Ltm/a;->w0(Lf3/d0;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_3

    return-object p0

    :cond_3
    return-object v1
.end method

.method public final q(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "insertItem : item="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Lti/o;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lti/o;-><init>(Lti/w;Lui/i;Lkotlin/coroutines/Continuation;)V

    iget-object p0, p0, Lti/w;->i:Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase;

    invoke-static {p0, v0, p2}, Ltm/a;->w0(Lf3/d0;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final r(IILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p3, Lti/p;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lti/p;

    iget v1, v0, Lti/p;->l:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lti/p;->l:I

    goto :goto_0

    :cond_0
    new-instance v0, Lti/p;

    invoke-direct {v0, p0, p3}, Lti/p;-><init>(Lti/w;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lti/p;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lti/p;->l:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v5, :cond_1

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget p2, v0, Lti/p;->i:I

    iget p1, v0, Lti/p;->h:I

    iget-object p0, v0, Lti/p;->e:Lti/w;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v2, "moveItem : "

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " -> "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-ne p1, p2, :cond_4

    return-object v3

    :cond_4
    iput-object p0, v0, Lti/p;->e:Lti/w;

    iput p1, v0, Lti/p;->h:I

    iput p2, v0, Lti/p;->i:I

    iput v4, v0, Lti/p;->l:I

    iget-object p3, p0, Lti/w;->e:Lui/b;

    check-cast p3, Lui/h;

    invoke-virtual {p3, v0}, Lui/h;->d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_5

    return-object v1

    :cond_5
    :goto_1
    check-cast p3, Ljava/util/Collection;

    invoke-static {p3}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge p1, v2, :cond_a

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt p2, v2, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lui/i;

    if-le p1, p2, :cond_7

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-virtual {p3, p2, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_2

    :cond_7
    add-int/2addr p2, v4

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-static {p2, v4}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-virtual {p3, p2, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :goto_2
    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x0

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v4, 0x0

    if-eqz v2, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v6, p2, 0x1

    if-ltz p2, :cond_8

    check-cast v2, Lui/i;

    iput p2, v2, Lui/i;->d:I

    move p2, v6

    goto :goto_3

    :cond_8
    invoke-static {}, Luh/a;->k0()V

    throw v4

    :cond_9
    iget-object p0, p0, Lti/w;->e:Lui/b;

    iput-object v4, v0, Lti/p;->e:Lti/w;

    iput v5, v0, Lti/p;->l:I

    check-cast p0, Lui/h;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Lui/c;

    invoke-direct {p1, p0, p3}, Lui/c;-><init>(Lui/h;Ljava/util/ArrayList;)V

    iget-object p0, p0, Lui/h;->a:Lf3/d0;

    invoke-static {p0, p1, v0}, Ltm/a;->w0(Lf3/d0;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_a

    return-object v1

    :cond_a
    :goto_4
    return-object v3
.end method

.method public final s(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lti/w;->e:Lui/b;

    check-cast p0, Lui/h;

    invoke-virtual {p0, p1, p2}, Lui/h;->h(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final t(IIILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p4, Lti/s;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lti/s;

    iget v1, v0, Lti/s;->l:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lti/s;->l:I

    goto :goto_0

    :cond_0
    new-instance v0, Lti/s;

    invoke-direct {v0, p0, p4}, Lti/s;-><init>(Lti/w;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Lti/s;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lti/s;->l:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget p3, v0, Lti/s;->i:I

    iget p2, v0, Lti/s;->h:I

    iget-object p0, v0, Lti/s;->e:Lti/w;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v2, "updateFolderColor : color="

    invoke-direct {p4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p0, p4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p0, v0, Lti/s;->e:Lti/w;

    iput p2, v0, Lti/s;->h:I

    iput p3, v0, Lti/s;->i:I

    iput v4, v0, Lti/s;->l:I

    iget-object p4, p0, Lti/w;->e:Lui/b;

    check-cast p4, Lui/h;

    invoke-virtual {p4, p1, v0}, Lui/h;->e(ILkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p4

    if-ne p4, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    check-cast p4, Lui/i;

    if-eqz p4, :cond_5

    iput p2, p4, Lui/i;->h:I

    iput p3, p4, Lui/i;->i:I

    iget-object p0, p0, Lti/w;->e:Lui/b;

    const/4 p1, 0x0

    iput-object p1, v0, Lti/s;->e:Lti/w;

    iput v3, v0, Lti/s;->l:I

    check-cast p0, Lui/h;

    invoke-virtual {p0, p4, v0}, Lui/h;->h(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_5

    return-object v1

    :cond_5
    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final u(IIILandroid/content/ComponentName;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p5, Lti/t;

    if-eqz v0, :cond_0

    move-object v0, p5

    check-cast v0, Lti/t;

    iget v1, v0, Lti/t;->m:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lti/t;->m:I

    goto :goto_0

    :cond_0
    new-instance v0, Lti/t;

    invoke-direct {v0, p0, p5}, Lti/t;-><init>(Lti/w;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p5, v0, Lti/t;->k:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lti/t;->m:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    invoke-static {p5}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget p3, v0, Lti/t;->j:I

    iget p2, v0, Lti/t;->i:I

    iget-object p4, v0, Lti/t;->h:Landroid/content/ComponentName;

    iget-object p0, v0, Lti/t;->e:Lti/w;

    invoke-static {p5}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p5}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p5, Ljava/lang/StringBuilder;

    const-string v2, "updateFolderItem: id="

    invoke-direct {p5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " folderId="

    invoke-virtual {p5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " pos="

    invoke-virtual {p5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " component="

    invoke-virtual {p5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-static {p0, p5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p0, v0, Lti/t;->e:Lti/w;

    iput-object p4, v0, Lti/t;->h:Landroid/content/ComponentName;

    iput p2, v0, Lti/t;->i:I

    iput p3, v0, Lti/t;->j:I

    iput v5, v0, Lti/t;->m:I

    iget-object p5, p0, Lti/w;->e:Lui/b;

    check-cast p5, Lui/h;

    invoke-virtual {p5, p1, p2, v0}, Lui/h;->f(IILkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p5

    if-ne p5, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    check-cast p5, Lui/i;

    if-nez p5, :cond_5

    return-object v3

    :cond_5
    iput p3, p5, Lui/i;->d:I

    iput p2, p5, Lui/i;->b:I

    iget p1, p5, Lui/i;->c:I

    if-nez p1, :cond_6

    invoke-virtual {p4}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "component.flattenToShortString()"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p5, Lui/i;->e:Ljava/lang/String;

    :cond_6
    iget-object p0, p0, Lti/w;->e:Lui/b;

    const/4 p1, 0x0

    iput-object p1, v0, Lti/t;->e:Lti/w;

    iput-object p1, v0, Lti/t;->h:Landroid/content/ComponentName;

    iput v4, v0, Lti/t;->m:I

    check-cast p0, Lui/h;

    invoke-virtual {p0, p5, v0}, Lui/h;->h(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_7

    return-object v1

    :cond_7
    :goto_2
    return-object v3
.end method

.method public final v(ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p3, Lti/v;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lti/v;

    iget v1, v0, Lti/v;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lti/v;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lti/v;

    invoke-direct {v0, p0, p3}, Lti/v;-><init>(Lti/w;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lti/v;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lti/v;->k:I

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
    iget-object p2, v0, Lti/v;->h:Ljava/lang/String;

    iget-object p0, v0, Lti/v;->e:Lti/w;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v2, "updateFolderTitle : name="

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p0, v0, Lti/v;->e:Lti/w;

    iput-object p2, v0, Lti/v;->h:Ljava/lang/String;

    iput v4, v0, Lti/v;->k:I

    iget-object p3, p0, Lti/w;->e:Lui/b;

    check-cast p3, Lui/h;

    invoke-virtual {p3, p1, v0}, Lui/h;->e(ILkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    check-cast p3, Lui/i;

    if-eqz p3, :cond_5

    const-string p1, "<set-?>"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p3, Lui/i;->g:Ljava/lang/String;

    iget-object p0, p0, Lti/w;->e:Lui/b;

    const/4 p1, 0x0

    iput-object p1, v0, Lti/v;->e:Lti/w;

    iput-object p1, v0, Lti/v;->h:Ljava/lang/String;

    iput v3, v0, Lti/v;->k:I

    check-cast p0, Lui/h;

    invoke-virtual {p0, p3, v0}, Lui/h;->h(Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_5

    return-object v1

    :cond_5
    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
