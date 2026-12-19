.class public final Ljf/h;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/List;

.field public h:Ljf/q;

.field public i:Lcom/honeyspace/sdk/database/field/DisplayType;

.field public j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

.field public k:Lcom/honeyspace/sdk/HoneyState;

.field public l:Ljava/util/Iterator;

.field public m:Z

.field public n:Z

.field public o:I

.field public final synthetic p:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

.field public final synthetic q:Ljf/q;

.field public final synthetic r:Lkotlin/coroutines/CoroutineContext;

.field public final synthetic s:Lcom/honeyspace/sdk/database/field/DisplayType;

.field public final synthetic t:Z

.field public final synthetic u:Lcom/honeyspace/sdk/HoneyState;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Lcom/honeyspace/sdk/database/field/DisplayType;Ljf/q;Lkotlin/coroutines/Continuation;Lkotlin/coroutines/CoroutineContext;Z)V
    .locals 0

    iput-object p2, p0, Ljf/h;->p:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput-object p4, p0, Ljf/h;->q:Ljf/q;

    iput-object p6, p0, Ljf/h;->r:Lkotlin/coroutines/CoroutineContext;

    iput-object p3, p0, Ljf/h;->s:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-boolean p7, p0, Ljf/h;->t:Z

    iput-object p1, p0, Ljf/h;->u:Lcom/honeyspace/sdk/HoneyState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8

    new-instance p1, Ljf/h;

    iget-object v2, p0, Ljf/h;->p:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v4, p0, Ljf/h;->q:Ljf/q;

    iget-object v6, p0, Ljf/h;->r:Lkotlin/coroutines/CoroutineContext;

    iget-object v3, p0, Ljf/h;->s:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-boolean v7, p0, Ljf/h;->t:Z

    iget-object v1, p0, Ljf/h;->u:Lcom/honeyspace/sdk/HoneyState;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v7}, Ljf/h;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Lcom/honeyspace/sdk/database/field/DisplayType;Ljf/q;Lkotlin/coroutines/Continuation;Lkotlin/coroutines/CoroutineContext;Z)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ljf/h;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ljf/h;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ljf/h;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v0, p0

    iget-object v1, v0, Ljf/h;->q:Ljf/q;

    iget-object v2, v0, Ljf/h;->p:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    const-string v3, "loadByPage["

    const-string v4, "workspace loadByPage "

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    iget v6, v0, Ljf/h;->o:I

    const/4 v7, 0x2

    const/4 v8, 0x3

    const/4 v9, 0x1

    if-eqz v6, :cond_3

    if-eq v6, v9, :cond_2

    if-eq v6, v7, :cond_1

    if-ne v6, v8, :cond_0

    iget-boolean v1, v0, Ljf/h;->n:Z

    iget-boolean v2, v0, Ljf/h;->m:Z

    iget-object v3, v0, Ljf/h;->l:Ljava/util/Iterator;

    iget-object v4, v0, Ljf/h;->k:Lcom/honeyspace/sdk/HoneyState;

    iget-object v6, v0, Ljf/h;->j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v10, v0, Ljf/h;->i:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v11, v0, Ljf/h;->h:Ljf/q;

    iget-object v12, v0, Ljf/h;->e:Ljava/util/List;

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
    iget-boolean v1, v0, Ljf/h;->n:Z

    iget-boolean v2, v0, Ljf/h;->m:Z

    iget-object v3, v0, Ljf/h;->l:Ljava/util/Iterator;

    iget-object v4, v0, Ljf/h;->k:Lcom/honeyspace/sdk/HoneyState;

    iget-object v6, v0, Ljf/h;->j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v10, v0, Ljf/h;->i:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v11, v0, Ljf/h;->h:Ljf/q;

    iget-object v12, v0, Ljf/h;->e:Ljava/util/List;

    :try_start_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object/from16 v21, v6

    move-object v6, v3

    move v3, v7

    move-object/from16 v7, v21

    goto/16 :goto_5

    :cond_2
    iget-boolean v1, v0, Ljf/h;->n:Z

    iget-boolean v2, v0, Ljf/h;->m:Z

    iget-object v3, v0, Ljf/h;->l:Ljava/util/Iterator;

    iget-object v4, v0, Ljf/h;->k:Lcom/honeyspace/sdk/HoneyState;

    iget-object v6, v0, Ljf/h;->j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v10, v0, Ljf/h;->i:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v11, v0, Ljf/h;->h:Ljf/q;

    iget-object v12, v0, Ljf/h;->e:Ljava/util/List;

    :try_start_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move/from16 v20, v7

    move-object v7, v6

    move-object v6, v3

    move v3, v9

    goto/16 :goto_8

    :cond_3
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    :try_start_3
    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v6

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iget-object v6, v1, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v10, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v11

    invoke-interface {v6, v10, v11}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v6

    iget-object v10, v0, Ljf/h;->r:Lkotlin/coroutines/CoroutineContext;

    iget-object v11, v1, Ljf/q;->o:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v10, v11}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v11

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] : "

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, v0, Ljf/h;->s:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-boolean v11, v0, Ljf/h;->t:Z

    iget-object v12, v0, Ljf/h;->u:Lcom/honeyspace/sdk/HoneyState;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-object v15, v2

    move-object v14, v6

    move-object v13, v12

    move-object v6, v5

    move v12, v10

    move-object v10, v1

    move-object v5, v3

    :goto_0
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v1

    sget-object v3, Lcom/honeyspace/sdk/database/field/HiddenType;->UNHIDDEN:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-eq v1, v3, :cond_4

    iget-object v1, v10, Ljf/q;->x:Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    iget-boolean v3, v10, Ljf/q;->G:Z

    invoke-virtual {v1, v2, v3}, Lcom/honeyspace/ui/common/model/HiddenEventOperator;->updateHiddenItemContainer(Lcom/honeyspace/sdk/database/entity/ItemData;Z)V

    move-object v9, v4

    move-object v1, v5

    move/from16 v20, v7

    move-object v4, v13

    move-object v5, v15

    move-object v7, v6

    move-object v6, v14

    goto/16 :goto_b

    :cond_4
    invoke-static {v10, v2, v5}, Ljf/q;->a(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)V

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v1

    sget-object v3, Ljf/g;->a:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v1, v3, v1

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_0

    move-object v1, v5

    move/from16 v20, v7

    move v3, v9

    move-object v5, v15

    move-object v9, v4

    move-object v7, v6

    move-object v4, v13

    move-object v6, v14

    goto/16 :goto_a

    :pswitch_0
    invoke-static {v10, v2, v4, v15, v13}, Ljf/q;->h(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Lcom/honeyspace/sdk/HoneyState;)V

    move-object v9, v4

    move-object v1, v5

    move v3, v7

    move-object v4, v13

    move-object v5, v15

    move-object v7, v6

    move-object v6, v14

    goto/16 :goto_6

    :pswitch_1
    if-eqz v11, :cond_5

    move/from16 v16, v9

    goto :goto_1

    :cond_5
    move/from16 v16, v3

    :goto_1
    move-object v1, v10

    move-object v3, v4

    move-object v9, v4

    move-object v4, v15

    move-object/from16 p0, v5

    move/from16 v5, v16

    move-object v7, v6

    move-object/from16 v6, p0

    invoke-static/range {v1 .. v6}, Ljf/q;->g(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;Lcom/honeyspace/sdk/database/entity/ItemGroupData;ZLcom/honeyspace/sdk/database/field/DisplayType;)V

    move-object/from16 v1, p0

    move-object v4, v13

    move-object v6, v14

    move-object v5, v15

    goto/16 :goto_3

    :pswitch_2
    move-object v9, v4

    move-object/from16 p0, v5

    move-object v7, v6

    iput-object v9, v0, Ljf/h;->e:Ljava/util/List;

    iput-object v10, v0, Ljf/h;->h:Ljf/q;

    move-object/from16 v1, p0

    iput-object v1, v0, Ljf/h;->i:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object v15, v0, Ljf/h;->j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput-object v13, v0, Ljf/h;->k:Lcom/honeyspace/sdk/HoneyState;

    iput-object v14, v0, Ljf/h;->l:Ljava/util/Iterator;

    iput-boolean v12, v0, Ljf/h;->m:Z

    iput-boolean v11, v0, Ljf/h;->n:Z

    iput v8, v0, Ljf/h;->o:I

    move-object v4, v13

    move-object v13, v10

    move-object v6, v14

    move-object v14, v2

    move-object v5, v15

    move-object v15, v9

    move-object/from16 v16, v5

    move-object/from16 v17, v1

    move-object/from16 v18, v0

    invoke-static/range {v13 .. v18}, Ljf/q;->e(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v7, :cond_6

    return-object v7

    :cond_6
    move-object v3, v6

    move v2, v12

    move-object v6, v5

    move-object v5, v7

    move-object v12, v9

    move-object/from16 v21, v10

    move-object v10, v1

    move v1, v11

    move-object/from16 v11, v21

    :goto_2
    move-object v14, v3

    move-object v13, v4

    move-object v4, v12

    const/4 v3, 0x1

    const/16 v20, 0x2

    goto/16 :goto_9

    :catchall_0
    move-exception v0

    goto/16 :goto_d

    :pswitch_3
    move-object v9, v4

    move-object v1, v5

    move-object v7, v6

    move-object v4, v13

    move-object v6, v14

    move-object v5, v15

    new-instance v3, Ljf/k;

    invoke-direct {v3, v10, v2, v8}, Ljf/k;-><init>(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;I)V

    iget-object v13, v10, Ljf/q;->n:Landroid/content/Context;

    invoke-static {v2, v13, v3}, Lcom/honeyspace/ui/common/model/ItemDataExtensionKt;->toShortcut(Lcom/honeyspace/sdk/database/entity/ItemData;Landroid/content/Context;Lum/c;)Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    move-result-object v3

    if-nez v3, :cond_7

    goto :goto_3

    :cond_7
    new-instance v13, Llf/f0;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v14

    invoke-virtual {v10, v2, v1}, Ljf/q;->A(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v15

    invoke-virtual {v10, v2, v1}, Ljf/q;->B(Lcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/database/field/DisplayType;)I

    move-result v2

    invoke-direct {v13, v3, v14, v15, v2}, Llf/f0;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;III)V

    invoke-interface {v9, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_3
    const/4 v3, 0x2

    goto/16 :goto_6

    :pswitch_4
    move-object v9, v4

    move-object v1, v5

    move-object v7, v6

    move-object v4, v13

    move-object v6, v14

    move-object v5, v15

    :try_start_4
    const-string v13, "loadFolderItems"

    invoke-static {v13}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    if-eqz v11, :cond_8

    const/16 v18, 0x1

    goto :goto_4

    :cond_8
    move/from16 v18, v3

    :goto_4
    iput-object v9, v0, Ljf/h;->e:Ljava/util/List;

    iput-object v10, v0, Ljf/h;->h:Ljf/q;

    iput-object v1, v0, Ljf/h;->i:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object v5, v0, Ljf/h;->j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput-object v4, v0, Ljf/h;->k:Lcom/honeyspace/sdk/HoneyState;

    iput-object v6, v0, Ljf/h;->l:Ljava/util/Iterator;

    iput-boolean v12, v0, Ljf/h;->m:Z

    iput-boolean v11, v0, Ljf/h;->n:Z

    const/4 v3, 0x2

    iput v3, v0, Ljf/h;->o:I

    move-object v13, v10

    move-object v14, v2

    move-object v15, v9

    move-object/from16 v16, v5

    move/from16 v17, v12

    move-object/from16 v19, v1

    move-object/from16 v20, v0

    invoke-static/range {v13 .. v20}, Ljf/q;->f(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;Lcom/honeyspace/sdk/database/entity/ItemGroupData;ZZLcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-ne v2, v7, :cond_9

    return-object v7

    :cond_9
    move v2, v12

    move-object v12, v9

    move-object/from16 v21, v10

    move-object v10, v1

    move v1, v11

    move-object/from16 v11, v21

    move-object/from16 v22, v7

    move-object v7, v5

    move-object/from16 v5, v22

    :goto_5
    :try_start_5
    invoke-static {}, Landroid/os/Trace;->endSection()V

    move/from16 v20, v3

    move-object v13, v4

    move-object v14, v6

    move-object v6, v7

    move-object v4, v12

    const/4 v3, 0x1

    goto/16 :goto_9

    :catchall_1
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :pswitch_5
    move-object v9, v4

    move-object v1, v5

    move v3, v7

    move-object v4, v13

    move-object v5, v15

    move-object v7, v6

    move-object v6, v14

    invoke-static {v10, v2, v9, v5}, Ljf/q;->d(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V

    :goto_6
    move/from16 v20, v3

    goto/16 :goto_b

    :pswitch_6
    move-object v9, v4

    move-object v1, v5

    move/from16 v20, v7

    move-object v4, v13

    move-object v5, v15

    move-object v7, v6

    move-object v6, v14

    if-eqz v12, :cond_a

    const/16 v17, 0x1

    goto :goto_7

    :cond_a
    move/from16 v17, v3

    :goto_7
    iput-object v9, v0, Ljf/h;->e:Ljava/util/List;

    iput-object v10, v0, Ljf/h;->h:Ljf/q;

    iput-object v1, v0, Ljf/h;->i:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object v5, v0, Ljf/h;->j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput-object v4, v0, Ljf/h;->k:Lcom/honeyspace/sdk/HoneyState;

    iput-object v6, v0, Ljf/h;->l:Ljava/util/Iterator;

    iput-boolean v12, v0, Ljf/h;->m:Z

    iput-boolean v11, v0, Ljf/h;->n:Z

    const/4 v3, 0x1

    iput v3, v0, Ljf/h;->o:I

    move-object v13, v10

    move-object v14, v2

    move-object v15, v9

    move-object/from16 v16, v5

    move-object/from16 v18, v1

    move-object/from16 v19, v0

    invoke-static/range {v13 .. v19}, Ljf/q;->c(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;Lcom/honeyspace/sdk/database/entity/ItemGroupData;ZLcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v7, :cond_b

    return-object v7

    :cond_b
    move v2, v12

    move-object v12, v9

    move-object/from16 v21, v10

    move-object v10, v1

    move v1, v11

    move-object/from16 v11, v21

    move-object/from16 v22, v7

    move-object v7, v5

    move-object/from16 v5, v22

    :goto_8
    move-object v13, v4

    move-object v14, v6

    move-object v6, v7

    move-object v4, v12

    :goto_9
    move v12, v2

    move-object v15, v6

    move-object v6, v5

    move-object v5, v10

    move-object v10, v11

    move v11, v1

    goto :goto_c

    :goto_a
    iget-object v13, v10, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v14

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v15

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "invalid workspace item, id : "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " / type : "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v13, v2, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :goto_b
    move-object v13, v4

    move-object v15, v5

    move-object v14, v6

    move-object v6, v7

    move-object v4, v9

    move-object v5, v1

    :goto_c
    move/from16 v7, v20

    const/4 v8, 0x3

    const/4 v9, 0x1

    goto/16 :goto_0

    :cond_c
    move-object v9, v4

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-object v9

    :goto_d
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
