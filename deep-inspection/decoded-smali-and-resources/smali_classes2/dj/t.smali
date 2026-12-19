.class public final Ldj/t;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/List;

.field public h:Ldj/y;

.field public i:Ljava/util/Iterator;

.field public j:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

.field public k:Ljava/util/Map;

.field public l:Ljava/util/Iterator;

.field public m:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

.field public n:I

.field public o:I

.field public p:I

.field public final synthetic q:Ldj/y;

.field public final synthetic r:Ljava/util/List;


# direct methods
.method public constructor <init>(Ldj/y;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ldj/t;->q:Ldj/y;

    iput-object p2, p0, Ldj/t;->r:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Ldj/t;

    iget-object v0, p0, Ldj/t;->q:Ldj/y;

    iget-object p0, p0, Ldj/t;->r:Ljava/util/List;

    invoke-direct {p1, v0, p0, p2}, Ldj/t;-><init>(Ldj/y;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ldj/t;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ldj/t;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ldj/t;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 35

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ldj/t;->p:I

    const/4 v4, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v7, :cond_2

    if-eq v2, v6, :cond_1

    if-ne v2, v5, :cond_0

    iget-object v0, v0, Ldj/t;->e:Ljava/util/List;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v8, v0

    move-object/from16 v0, p1

    goto/16 :goto_11

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget v2, v0, Ldj/t;->o:I

    iget v8, v0, Ldj/t;->n:I

    iget-object v9, v0, Ldj/t;->m:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    iget-object v10, v0, Ldj/t;->l:Ljava/util/Iterator;

    iget-object v11, v0, Ldj/t;->k:Ljava/util/Map;

    iget-object v12, v0, Ldj/t;->j:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    iget-object v13, v0, Ldj/t;->i:Ljava/util/Iterator;

    iget-object v14, v0, Ldj/t;->h:Ldj/y;

    iget-object v15, v0, Ldj/t;->e:Ljava/util/List;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v7, v12

    move-object/from16 v12, p1

    goto/16 :goto_6

    :cond_2
    iget v2, v0, Ldj/t;->o:I

    iget v8, v0, Ldj/t;->n:I

    iget-object v9, v0, Ldj/t;->j:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    iget-object v10, v0, Ldj/t;->i:Ljava/util/Iterator;

    iget-object v11, v0, Ldj/t;->h:Ldj/y;

    iget-object v12, v0, Ldj/t;->e:Ljava/util/List;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move v13, v2

    move-object v2, v10

    move-object v5, v11

    move-object v7, v12

    move-object/from16 v10, p1

    goto/16 :goto_1

    :cond_3
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Ldj/t;->q:Ldj/y;

    const-string v8, "loadItems"

    invoke-static {v2, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iget-object v9, v0, Ldj/t;->r:Ljava/util/List;

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    move-object v15, v2

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1b

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v14, v2, 0x1

    if-ltz v2, :cond_1a

    move-object v13, v10

    check-cast v13, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    instance-of v10, v13, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/ComponentItem;

    if-eqz v10, :cond_8

    iget-object v10, v15, Ldj/y;->p:Lcom/honeyspace/ui/common/model/AppItemCreator;

    invoke-virtual {v13}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v11

    iget v11, v11, Lui/i;->a:I

    const/4 v12, 0x0

    invoke-virtual {v13}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x18

    const/16 v20, 0x0

    iput-object v8, v0, Ldj/t;->e:Ljava/util/List;

    iput-object v15, v0, Ldj/t;->h:Ldj/y;

    iput-object v9, v0, Ldj/t;->i:Ljava/util/Iterator;

    iput-object v13, v0, Ldj/t;->j:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    iput-object v4, v0, Ldj/t;->k:Ljava/util/Map;

    iput-object v4, v0, Ldj/t;->l:Ljava/util/Iterator;

    iput-object v4, v0, Ldj/t;->m:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    iput v14, v0, Ldj/t;->n:I

    iput v2, v0, Ldj/t;->o:I

    iput v7, v0, Ldj/t;->p:I

    move-object v7, v13

    move-object/from16 v13, v16

    move/from16 v21, v14

    move/from16 v14, v17

    move-object v5, v15

    move/from16 v15, v18

    move-object/from16 v16, v0

    move/from16 v17, v19

    move-object/from16 v18, v20

    invoke-static/range {v10 .. v18}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v1, :cond_4

    return-object v1

    :cond_4
    move v13, v2

    move-object v2, v9

    move-object v9, v7

    move-object v7, v8

    move/from16 v8, v21

    :goto_1
    move-object v12, v10

    check-cast v12, Lcom/honeyspace/sdk/source/entity/IconItem;

    const/16 v16, 0x0

    const/16 v17, 0x1c

    const/16 v18, 0x0

    new-instance v10, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object v11, v10

    invoke-direct/range {v11 .. v18}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;IZZLjava/lang/String;ILkotlin/jvm/internal/f;)V

    invoke-virtual {v10}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v11

    invoke-interface {v11}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v11

    invoke-virtual {v11}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    if-eqz v11, :cond_6

    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-nez v11, :cond_5

    goto :goto_2

    :cond_5
    const/4 v11, 0x0

    goto :goto_3

    :cond_6
    :goto_2
    const/4 v11, 0x1

    :goto_3
    if-eqz v11, :cond_7

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "delete component item "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v10}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v11, v5, Ldj/y;->r:Lkotlinx/coroutines/CoroutineScope;

    iget-object v12, v5, Ldj/y;->s:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v13, 0x0

    new-instance v14, Ldj/p;

    invoke-direct {v14, v5, v9, v4}, Ldj/p;-><init>(Ldj/y;Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;Lkotlin/coroutines/Continuation;)V

    const/4 v15, 0x2

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_4

    :cond_7
    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_4
    move-object v9, v2

    move-object v15, v5

    move v2, v8

    move-object v8, v7

    goto/16 :goto_10

    :cond_8
    move-object v7, v13

    move/from16 v21, v14

    move-object v5, v15

    instance-of v10, v7, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/FolderItem;

    if-eqz v10, :cond_12

    new-instance v10, Ljava/util/LinkedHashMap;

    invoke-direct {v10}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v13, v7

    check-cast v13, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/FolderItem;

    invoke-virtual {v13}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/FolderItem;->getItemList()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    move-object v15, v8

    move-object v8, v5

    move-object v5, v10

    move-object v10, v11

    move-object v11, v9

    move v9, v2

    move/from16 v2, v21

    :goto_5
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_11

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v14, v12

    check-cast v14, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    instance-of v12, v14, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/ComponentItem;

    if-eqz v12, :cond_d

    iget-object v12, v8, Ldj/y;->h:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    invoke-virtual {v14}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v13

    iget v13, v13, Lui/i;->a:I

    invoke-virtual {v14}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0xc

    const/16 v20, 0x0

    iput-object v15, v0, Ldj/t;->e:Ljava/util/List;

    iput-object v8, v0, Ldj/t;->h:Ldj/y;

    iput-object v11, v0, Ldj/t;->i:Ljava/util/Iterator;

    iput-object v7, v0, Ldj/t;->j:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    iput-object v5, v0, Ldj/t;->k:Ljava/util/Map;

    iput-object v10, v0, Ldj/t;->l:Ljava/util/Iterator;

    iput-object v14, v0, Ldj/t;->m:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    iput v2, v0, Ldj/t;->n:I

    iput v9, v0, Ldj/t;->o:I

    iput v6, v0, Ldj/t;->p:I

    move-object v6, v14

    move-object/from16 v14, v16

    move-object v3, v15

    move-object/from16 v15, v17

    move/from16 v16, v18

    move-object/from16 v17, v0

    move/from16 v18, v19

    move-object/from16 v19, v20

    invoke-static/range {v12 .. v19}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createAppItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;ILcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/source/entity/IconStyle;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v1, :cond_9

    return-object v1

    :cond_9
    move-object v15, v3

    move-object v14, v8

    move-object v13, v11

    move v8, v2

    move-object v11, v5

    move v2, v9

    move-object v9, v6

    :goto_6
    check-cast v12, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/AppItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_b

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_a

    goto :goto_7

    :cond_a
    const/4 v3, 0x0

    goto :goto_8

    :cond_b
    :goto_7
    const/4 v3, 0x1

    :goto_8
    if-eqz v3, :cond_c

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "delete folder component item "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, v14, Ldj/y;->r:Lkotlinx/coroutines/CoroutineScope;

    iget-object v5, v14, Ldj/y;->s:Lkotlinx/coroutines/CoroutineDispatcher;

    const/16 v24, 0x0

    new-instance v6, Ldj/q;

    invoke-direct {v6, v14, v9, v4}, Ldj/q;-><init>(Ldj/y;Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;Lkotlin/coroutines/Continuation;)V

    const/16 v26, 0x2

    const/16 v27, 0x0

    move-object/from16 v22, v3

    move-object/from16 v23, v5

    move-object/from16 v25, v6

    invoke-static/range {v22 .. v27}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_9

    :cond_c
    invoke-virtual {v9}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v3

    iget v3, v3, Lui/i;->d:I

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v11, v12, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_9
    move v9, v2

    move v2, v8

    move-object v5, v11

    move-object v11, v13

    move-object v8, v14

    goto/16 :goto_c

    :cond_d
    move-object v6, v14

    move-object v3, v15

    instance-of v12, v6, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/PairItem;

    if-eqz v12, :cond_10

    invoke-virtual {v6}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v12

    iget-object v12, v12, Lui/i;->j:Ljava/lang/String;

    if-eqz v12, :cond_10

    iget-object v13, v8, Ldj/y;->h:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    invoke-virtual {v6}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v14

    iget v14, v14, Lui/i;->a:I

    invoke-virtual {v13, v14, v12}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createPairItem(ILjava/lang/String;)Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object v12

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_a
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_f

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    sget-object v15, Lcom/honeyspace/common/utils/MultiWindowUtils;->INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

    invoke-virtual {v14}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v14

    iget-object v4, v8, Ldj/y;->e:Landroid/content/Context;

    invoke-virtual {v15, v4, v14}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isSupportMultiWindow(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v4

    if-nez v4, :cond_e

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v12, "delete folder pair item "

    invoke-direct {v4, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v4, v8, Ldj/y;->r:Lkotlinx/coroutines/CoroutineScope;

    iget-object v12, v8, Ldj/y;->s:Lkotlinx/coroutines/CoroutineDispatcher;

    const/16 v24, 0x0

    new-instance v13, Ldj/r;

    const/4 v14, 0x0

    invoke-direct {v13, v8, v6, v14}, Ldj/r;-><init>(Ldj/y;Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;Lkotlin/coroutines/Continuation;)V

    const/16 v26, 0x2

    const/16 v27, 0x0

    move-object/from16 v22, v4

    move-object/from16 v23, v12

    move-object/from16 v25, v13

    invoke-static/range {v22 .. v27}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_b

    :cond_e
    const/4 v4, 0x0

    goto :goto_a

    :cond_f
    invoke-virtual {v6}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v4

    iget v4, v4, Lui/i;->d:I

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v12, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10
    :goto_b
    move-object v15, v3

    :goto_c
    const/4 v4, 0x0

    const/4 v6, 0x2

    goto/16 :goto_5

    :cond_11
    move-object v3, v15

    new-instance v4, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;

    iget-object v6, v8, Ldj/y;->h:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    invoke-virtual {v7}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v10

    iget v10, v10, Lui/i;->a:I

    invoke-virtual {v7}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v12

    iget v12, v12, Lui/i;->h:I

    invoke-virtual {v7}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v13

    iget v13, v13, Lui/i;->i:I

    invoke-virtual {v7}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v7

    iget-object v7, v7, Lui/i;->g:Ljava/lang/String;

    const/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x394

    const/16 v34, 0x0

    move-object/from16 v22, v6

    move/from16 v23, v10

    move/from16 v24, v12

    move-object/from16 v26, v7

    move/from16 v28, v13

    move-object/from16 v29, v5

    invoke-static/range {v22 .. v34}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createFolderItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;IILandroid/graphics/drawable/Drawable;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/IconStyle;ILjava/util/Map;ILum/c;Lum/e;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-result-object v5

    const/4 v10, 0x0

    const/4 v6, 0x4

    const/4 v12, 0x0

    move-object v7, v4

    move-object v13, v8

    move-object v8, v5

    move-object v5, v11

    move v11, v6

    invoke-direct/range {v7 .. v12}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Folder;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;IZILkotlin/jvm/internal/f;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v8, v3

    move-object v9, v5

    move-object v15, v13

    goto/16 :goto_10

    :cond_12
    instance-of v3, v7, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/PairItem;

    if-eqz v3, :cond_19

    invoke-virtual {v7}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v3

    iget-object v3, v3, Lui/i;->j:Ljava/lang/String;

    if-eqz v3, :cond_19

    iget-object v4, v5, Ldj/y;->h:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    invoke-virtual {v7}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v6

    iget v6, v6, Lui/i;->a:I

    invoke-virtual {v4, v6, v3}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createPairItem(ILjava/lang/String;)Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    move-result-object v3

    new-instance v4, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Pair;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0xc

    const/4 v15, 0x0

    move-object v6, v9

    move-object v9, v4

    move-object v10, v3

    move v11, v2

    invoke-direct/range {v9 .. v15}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Pair;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;IZLcom/honeyspace/ui/common/util/SplitBounds;ILkotlin/jvm/internal/f;)V

    iget-object v2, v5, Ldj/y;->n:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PackageSource;->getActivityList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_13
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_15

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v12

    invoke-virtual {v3, v11, v12}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->hasPackageAndUser(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v11

    if-eqz v11, :cond_14

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->isSuspended()Z

    move-result v10

    if-eqz v10, :cond_14

    const/4 v10, 0x1

    goto :goto_d

    :cond_14
    const/4 v10, 0x0

    :goto_d
    if-eqz v10, :cond_13

    goto :goto_e

    :cond_15
    const/4 v9, 0x0

    :goto_e
    check-cast v9, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    if-eqz v9, :cond_16

    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    sget-object v9, Lcom/honeyspace/sdk/source/entity/IconState;->APP_SUSPENDED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-direct {v2, v9}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v3, v2}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->setIconState(Landroidx/lifecycle/MutableLiveData;)V

    :cond_16
    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_17
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_18

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    sget-object v9, Lcom/honeyspace/common/utils/MultiWindowUtils;->INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    iget-object v10, v5, Ldj/y;->e:Landroid/content/Context;

    invoke-virtual {v9, v10, v3}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isSupportMultiWindow(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v3

    if-nez v3, :cond_17

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "delete pair item "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v9, v5, Ldj/y;->r:Lkotlinx/coroutines/CoroutineScope;

    iget-object v10, v5, Ldj/y;->s:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v11, 0x0

    new-instance v12, Ldj/s;

    const/4 v2, 0x0

    invoke-direct {v12, v5, v7, v2}, Ldj/s;-><init>(Ldj/y;Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;Lkotlin/coroutines/Continuation;)V

    const/4 v13, 0x2

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_f

    :cond_18
    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_19
    move-object v6, v9

    :goto_f
    move-object v15, v5

    move-object v9, v6

    move/from16 v2, v21

    :goto_10
    const/4 v4, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    goto/16 :goto_0

    :cond_1a
    invoke-static {}, Luh/a;->k0()V

    const/4 v0, 0x0

    throw v0

    :cond_1b
    iget-object v2, v0, Ldj/t;->r:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1c

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x16

    if-ge v2, v3, :cond_1e

    :cond_1c
    iget-object v2, v0, Ldj/t;->q:Ldj/y;

    iget-object v10, v2, Ldj/y;->h:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    const/4 v11, -0x1

    new-instance v12, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    const-string v2, ""

    const/4 v3, 0x0

    invoke-direct {v12, v2, v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v2, 0xc

    const/16 v17, 0x0

    iput-object v8, v0, Ldj/t;->e:Ljava/util/List;

    const/4 v3, 0x0

    iput-object v3, v0, Ldj/t;->h:Ldj/y;

    iput-object v3, v0, Ldj/t;->i:Ljava/util/Iterator;

    iput-object v3, v0, Ldj/t;->j:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    iput-object v3, v0, Ldj/t;->k:Ljava/util/Map;

    iput-object v3, v0, Ldj/t;->l:Ljava/util/Iterator;

    iput-object v3, v0, Ldj/t;->m:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    const/4 v3, 0x3

    iput v3, v0, Ldj/t;->p:I

    move-object v15, v0

    move/from16 v16, v2

    invoke-static/range {v10 .. v17}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createAppItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;ILcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/source/entity/IconStyle;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_1d

    return-object v1

    :cond_1d
    :goto_11
    move-object v10, v0

    check-cast v10, Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 v11, 0x0

    const/4 v14, 0x0

    const/16 v15, 0x1c

    const/16 v16, 0x0

    new-instance v0, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v9, v0

    invoke-direct/range {v9 .. v16}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;IZZLjava/lang/String;ILkotlin/jvm/internal/f;)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->setPosition(I)V

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->setStartPos(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->setEmpty(Z)V

    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1e
    return-object v8
.end method
