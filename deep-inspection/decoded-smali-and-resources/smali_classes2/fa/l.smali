.class public final Lfa/l;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/List;

.field public h:Lfa/q;

.field public i:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

.field public j:Lcom/honeyspace/sdk/database/field/DisplayType;

.field public k:Ljava/util/Iterator;

.field public l:Z

.field public m:I

.field public final synthetic n:Lfa/q;

.field public final synthetic o:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

.field public final synthetic p:Lkotlin/coroutines/CoroutineContext;

.field public final synthetic q:Lcom/honeyspace/sdk/database/field/DisplayType;


# direct methods
.method public constructor <init>(Lfa/q;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Lkotlin/coroutines/CoroutineContext;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lfa/l;->n:Lfa/q;

    iput-object p2, p0, Lfa/l;->o:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput-object p3, p0, Lfa/l;->p:Lkotlin/coroutines/CoroutineContext;

    iput-object p4, p0, Lfa/l;->q:Lcom/honeyspace/sdk/database/field/DisplayType;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lfa/l;

    iget-object v1, p0, Lfa/l;->n:Lfa/q;

    iget-object v2, p0, Lfa/l;->o:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v3, p0, Lfa/l;->p:Lkotlin/coroutines/CoroutineContext;

    iget-object v4, p0, Lfa/l;->q:Lcom/honeyspace/sdk/database/field/DisplayType;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lfa/l;-><init>(Lfa/q;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Lkotlin/coroutines/CoroutineContext;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lfa/l;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lfa/l;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lfa/l;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lfa/l;->m:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v4, :cond_1

    if-ne v2, v3, :cond_0

    iget-boolean v2, v0, Lfa/l;->l:Z

    iget-object v5, v0, Lfa/l;->k:Ljava/util/Iterator;

    iget-object v6, v0, Lfa/l;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v7, v0, Lfa/l;->i:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v8, v0, Lfa/l;->h:Lfa/q;

    iget-object v9, v0, Lfa/l;->e:Ljava/util/List;

    :try_start_0
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_2

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-boolean v2, v0, Lfa/l;->l:Z

    iget-object v5, v0, Lfa/l;->k:Ljava/util/Iterator;

    iget-object v6, v0, Lfa/l;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v7, v0, Lfa/l;->i:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v8, v0, Lfa/l;->h:Lfa/q;

    iget-object v9, v0, Lfa/l;->e:Ljava/util/List;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v5, v0, Lfa/l;->n:Lfa/q;

    iget-object v6, v5, Lfa/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v7, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    iget-object v8, v0, Lfa/l;->o:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v9

    invoke-interface {v6, v7, v9}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v6

    iget-object v7, v5, Lfa/q;->n:Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v9, v0, Lfa/l;->p:Lkotlin/coroutines/CoroutineContext;

    invoke-static {v9, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    invoke-virtual {v8}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v9

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v10

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "LOAD BY PAGE["

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "] : "

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v9}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    iget-object v9, v0, Lfa/l;->q:Lcom/honeyspace/sdk/database/field/DisplayType;

    move-object/from16 v17, v9

    move-object v9, v2

    move v2, v7

    move-object v7, v8

    move-object v8, v5

    move-object v5, v6

    move-object/from16 v6, v17

    :cond_3
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v10

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "loadByPage["

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "] item : "

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v8, v10}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v10

    sget-object v12, Lfa/k;->a:[I

    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    move-result v10

    aget v10, v12, v10

    if-eq v10, v4, :cond_7

    if-eq v10, v3, :cond_4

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

    invoke-virtual {v8, v11, v10}, Lfa/q;->d(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    :try_start_1
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "loadFolderItems page:"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v12, ".rank"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v13

    if-eqz v2, :cond_5

    move v15, v4

    goto :goto_1

    :cond_5
    const/4 v10, 0x0

    move v15, v10

    :goto_1
    iput-object v9, v0, Lfa/l;->e:Ljava/util/List;

    iput-object v8, v0, Lfa/l;->h:Lfa/q;

    iput-object v7, v0, Lfa/l;->i:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput-object v6, v0, Lfa/l;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object v5, v0, Lfa/l;->k:Ljava/util/Iterator;

    iput-boolean v2, v0, Lfa/l;->l:Z

    iput v3, v0, Lfa/l;->m:I

    move-object v10, v8

    move-object v12, v9

    move-object v14, v6

    move-object/from16 v16, v0

    invoke-virtual/range {v10 .. v16}, Lfa/q;->q(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;ILcom/honeyspace/sdk/database/field/DisplayType;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v10, v1, :cond_6

    return-object v1

    :cond_6
    :goto_2
    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_7
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v13

    iput-object v9, v0, Lfa/l;->e:Ljava/util/List;

    iput-object v8, v0, Lfa/l;->h:Lfa/q;

    iput-object v7, v0, Lfa/l;->i:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput-object v6, v0, Lfa/l;->j:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object v5, v0, Lfa/l;->k:Ljava/util/Iterator;

    iput-boolean v2, v0, Lfa/l;->l:Z

    iput v4, v0, Lfa/l;->m:I

    move-object v10, v8

    move-object v12, v9

    move-object v14, v6

    move v15, v2

    move-object/from16 v16, v0

    invoke-virtual/range {v10 .. v16}, Lfa/q;->p(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;ILcom/honeyspace/sdk/database/field/DisplayType;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v1, :cond_3

    return-object v1

    :cond_8
    return-object v9
.end method
