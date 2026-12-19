.class public final Lfa/i;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/List;

.field public h:Ljava/util/Map;

.field public i:Lfa/q;

.field public j:Lcom/honeyspace/sdk/database/field/DisplayType;

.field public k:Ljava/util/Iterator;

.field public l:I

.field public final synthetic m:Lfa/q;

.field public final synthetic n:Ljava/util/List;

.field public final synthetic o:Lcom/honeyspace/sdk/database/field/DisplayType;


# direct methods
.method public constructor <init>(Lfa/q;Ljava/util/List;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lfa/i;->m:Lfa/q;

    iput-object p2, p0, Lfa/i;->n:Ljava/util/List;

    iput-object p3, p0, Lfa/i;->o:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lfa/i;

    iget-object v0, p0, Lfa/i;->n:Ljava/util/List;

    iget-object v1, p0, Lfa/i;->o:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object p0, p0, Lfa/i;->m:Lfa/q;

    invoke-direct {p1, p0, v0, v1, p2}, Lfa/i;-><init>(Lfa/q;Ljava/util/List;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lfa/i;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lfa/i;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lfa/i;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lfa/i;->l:I

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v5, :cond_1

    if-ne v2, v4, :cond_0

    iget-object v2, v0, Lfa/i;->k:Ljava/util/Iterator;

    iget-object v6, v0, Lfa/i;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v7, v0, Lfa/i;->i:Lfa/q;

    iget-object v8, v0, Lfa/i;->h:Ljava/util/Map;

    iget-object v9, v0, Lfa/i;->e:Ljava/util/List;

    :try_start_0
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v2, v0, Lfa/i;->k:Ljava/util/Iterator;

    iget-object v6, v0, Lfa/i;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v7, v0, Lfa/i;->i:Lfa/q;

    iget-object v8, v0, Lfa/i;->h:Ljava/util/Map;

    iget-object v9, v0, Lfa/i;->e:Ljava/util/List;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v6, v0, Lfa/i;->m:Lfa/q;

    iget-object v7, v0, Lfa/i;->n:Ljava/util/List;

    invoke-virtual {v6, v7, v3, v5}, Lfa/q;->h(Ljava/util/List;ZZ)Ljava/util/ArrayList;

    move-result-object v8

    new-instance v9, Ljava/util/LinkedHashMap;

    invoke-direct {v9}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v11

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v10

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_3
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    iget-object v8, v0, Lfa/i;->o:Lcom/honeyspace/sdk/database/field/DisplayType;

    move-object/from16 v17, v9

    move-object v9, v2

    move-object v2, v7

    move-object v7, v6

    move-object v6, v8

    move-object/from16 v8, v17

    :cond_4
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v10

    sget-object v12, Lfa/h;->a:[I

    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    move-result v10

    aget v10, v12, v10

    if-eq v10, v5, :cond_8

    if-eq v10, v4, :cond_5

    invoke-virtual {v7}, Lfa/q;->o()Z

    move-result v10

    if-nez v10, :cond_4

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v10

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "invalid applist item, id : "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " / type : "

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v11, v10}, Lfa/q;->d(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    :try_start_1
    const-string v10, "loadFolderItems all"

    invoke-static {v10}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    invoke-static {v7, v11, v6}, Lfa/q;->a(Lfa/q;Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v10

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v8, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    if-eqz v10, :cond_6

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    move v13, v10

    goto :goto_2

    :cond_6
    move v13, v3

    :goto_2
    iput-object v9, v0, Lfa/i;->e:Ljava/util/List;

    iput-object v8, v0, Lfa/i;->h:Ljava/util/Map;

    iput-object v7, v0, Lfa/i;->i:Lfa/q;

    iput-object v6, v0, Lfa/i;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object v2, v0, Lfa/i;->k:Ljava/util/Iterator;

    iput v4, v0, Lfa/i;->l:I

    const/4 v15, 0x0

    move-object v10, v7

    move-object v12, v9

    move-object v14, v6

    move-object/from16 v16, v0

    invoke-virtual/range {v10 .. v16}, Lfa/q;->q(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;ILcom/honeyspace/sdk/database/field/DisplayType;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v10, v1, :cond_7

    return-object v1

    :cond_7
    :goto_3
    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_8
    invoke-static {v7, v11, v6}, Lfa/q;->a(Lfa/q;Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v10

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v8, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    if-eqz v10, :cond_9

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    move v13, v10

    goto :goto_4

    :cond_9
    move v13, v3

    :goto_4
    iput-object v9, v0, Lfa/i;->e:Ljava/util/List;

    iput-object v8, v0, Lfa/i;->h:Ljava/util/Map;

    iput-object v7, v0, Lfa/i;->i:Lfa/q;

    iput-object v6, v0, Lfa/i;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object v2, v0, Lfa/i;->k:Ljava/util/Iterator;

    iput v5, v0, Lfa/i;->l:I

    const/4 v15, 0x0

    move-object v10, v7

    move-object v12, v9

    move-object v14, v6

    move-object/from16 v16, v0

    invoke-virtual/range {v10 .. v16}, Lfa/q;->p(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;ILcom/honeyspace/sdk/database/field/DisplayType;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v1, :cond_4

    return-object v1

    :cond_a
    return-object v9
.end method
