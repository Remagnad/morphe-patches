.class public final Ldi/i;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/List;

.field public h:Ldi/j;

.field public i:Ljava/util/Map;

.field public j:Ljava/util/Iterator;

.field public k:I

.field public final synthetic l:Ldi/j;

.field public final synthetic m:Ljava/util/Map;

.field public final synthetic n:Ljava/util/List;


# direct methods
.method public constructor <init>(Ldi/j;Ljava/util/Map;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ldi/i;->l:Ldi/j;

    iput-object p2, p0, Ldi/i;->m:Ljava/util/Map;

    iput-object p3, p0, Ldi/i;->n:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Ldi/i;

    iget-object v0, p0, Ldi/i;->m:Ljava/util/Map;

    iget-object v1, p0, Ldi/i;->n:Ljava/util/List;

    iget-object p0, p0, Ldi/i;->l:Ldi/j;

    invoke-direct {p1, p0, v0, v1, p2}, Ldi/i;-><init>(Ldi/j;Ljava/util/Map;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ldi/i;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ldi/i;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ldi/i;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 25

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ldi/i;->k:I

    iget-object v3, v0, Ldi/i;->l:Ldi/j;

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v6, :cond_2

    if-eq v2, v5, :cond_1

    if-ne v2, v4, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v2, v0, Ldi/i;->j:Ljava/util/Iterator;

    iget-object v3, v0, Ldi/i;->i:Ljava/util/Map;

    iget-object v7, v0, Ldi/i;->h:Ldi/j;

    iget-object v8, v0, Ldi/i;->e:Ljava/util/List;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v3, Ldi/j;->e:Lti/w;

    iput v6, v0, Ldi/i;->k:I

    invoke-virtual {v2, v0}, Lti/w;->g(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_4

    return-object v1

    :cond_4
    :goto_0
    iget-object v2, v0, Ldi/i;->m:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    iget-object v8, v0, Ldi/i;->n:Ljava/util/List;

    move-object/from16 v24, v7

    move-object v7, v2

    move-object/from16 v2, v24

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_5

    goto/16 :goto_5

    :cond_5
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v11

    const/4 v12, 0x0

    if-ne v11, v6, :cond_6

    invoke-interface {v10, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lui/i;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ldi/h;

    iget v9, v9, Ldi/h;->d:I

    iput v9, v11, Lui/i;->d:I

    const/4 v9, -0x1

    iput v9, v11, Lui/i;->b:I

    invoke-interface {v8, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_6
    iget-object v11, v3, Ldi/j;->e:Lti/w;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ldi/h;

    new-instance v15, Lui/i;

    const/4 v14, 0x0

    const/16 v16, 0x2

    iget v13, v9, Ldi/h;->d:I

    const/16 v17, 0x0

    const/16 v18, 0x0

    iget-object v6, v9, Ldi/h;->b:Ljava/lang/String;

    iget v12, v9, Ldi/h;->j:I

    const/4 v4, 0x5

    if-ne v12, v4, :cond_7

    iget v9, v9, Ldi/h;->k:I

    move/from16 v20, v9

    goto :goto_2

    :cond_7
    move/from16 v20, v12

    :goto_2
    if-ne v12, v4, :cond_8

    const/16 v12, 0x8

    move/from16 v21, v12

    goto :goto_3

    :cond_8
    const/16 v21, 0x0

    :goto_3
    const/16 v22, 0x0

    const/16 v23, 0x233

    move v4, v13

    move-object v13, v15

    move-object v9, v15

    move/from16 v15, v16

    move/from16 v16, v4

    move-object/from16 v19, v6

    invoke-direct/range {v13 .. v23}, Lui/i;-><init>(IIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;I)V

    iput-object v8, v0, Ldi/i;->e:Ljava/util/List;

    iput-object v3, v0, Ldi/i;->h:Ldi/j;

    iput-object v7, v0, Ldi/i;->i:Ljava/util/Map;

    iput-object v2, v0, Ldi/i;->j:Ljava/util/Iterator;

    iput v5, v0, Ldi/i;->k:I

    invoke-virtual {v11, v9, v10, v0}, Lti/w;->p(Lui/i;Ljava/util/List;Lkotlin/coroutines/jvm/internal/SuspendLambda;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_9

    return-object v1

    :cond_9
    move-object/from16 v24, v7

    move-object v7, v3

    move-object/from16 v3, v24

    :goto_4
    move-object/from16 v24, v7

    move-object v7, v3

    move-object/from16 v3, v24

    :goto_5
    const/4 v4, 0x3

    const/4 v6, 0x1

    goto/16 :goto_1

    :cond_a
    iget-object v2, v0, Ldi/i;->l:Ldi/j;

    iget-object v2, v2, Ldi/j;->e:Lti/w;

    const/4 v3, 0x0

    iput-object v3, v0, Ldi/i;->e:Ljava/util/List;

    iput-object v3, v0, Ldi/i;->h:Ldi/j;

    iput-object v3, v0, Ldi/i;->i:Ljava/util/Map;

    iput-object v3, v0, Ldi/i;->j:Ljava/util/Iterator;

    const/4 v3, 0x3

    iput v3, v0, Ldi/i;->k:I

    iget-object v3, v0, Ldi/i;->n:Ljava/util/List;

    invoke-virtual {v2, v3, v0}, Lti/w;->o(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_b

    return-object v1

    :cond_b
    :goto_6
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
