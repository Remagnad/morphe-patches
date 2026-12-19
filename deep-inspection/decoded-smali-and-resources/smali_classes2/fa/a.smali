.class public final Lfa/a;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/lang/Object;

.field public h:Ljava/lang/Object;

.field public i:Ljava/lang/Object;

.field public j:Lha/r;

.field public k:Ljava/util/Iterator;

.field public l:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

.field public m:Ljava/util/Iterator;

.field public n:I

.field public o:I

.field public p:Z

.field public q:I

.field public synthetic r:Ljava/lang/Object;

.field public final synthetic s:Z

.field public final synthetic t:Lfa/q;

.field public final synthetic u:I

.field public final synthetic v:Lha/r;

.field public final synthetic w:I

.field public final synthetic x:Z

.field public final synthetic y:Z

.field public final synthetic z:Z


# direct methods
.method public constructor <init>(ZLfa/q;ILha/r;IZZZLkotlin/coroutines/Continuation;)V
    .locals 0

    iput-boolean p1, p0, Lfa/a;->s:Z

    iput-object p2, p0, Lfa/a;->t:Lfa/q;

    iput p3, p0, Lfa/a;->u:I

    iput-object p4, p0, Lfa/a;->v:Lha/r;

    iput p5, p0, Lfa/a;->w:I

    iput-boolean p6, p0, Lfa/a;->x:Z

    iput-boolean p7, p0, Lfa/a;->y:Z

    iput-boolean p8, p0, Lfa/a;->z:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 11

    new-instance v10, Lfa/a;

    iget-boolean v1, p0, Lfa/a;->s:Z

    iget-object v2, p0, Lfa/a;->t:Lfa/q;

    iget v3, p0, Lfa/a;->u:I

    iget-object v4, p0, Lfa/a;->v:Lha/r;

    iget v5, p0, Lfa/a;->w:I

    iget-boolean v6, p0, Lfa/a;->x:Z

    iget-boolean v7, p0, Lfa/a;->y:Z

    iget-boolean v8, p0, Lfa/a;->z:Z

    move-object v0, v10

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lfa/a;-><init>(ZLfa/q;ILha/r;IZZZLkotlin/coroutines/Continuation;)V

    iput-object p1, v10, Lfa/a;->r:Ljava/lang/Object;

    return-object v10
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lfa/a;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lfa/a;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lfa/a;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 25

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lfa/a;->q:I

    sget-object v3, Lha/r;->e:Lha/r;

    sget-object v4, Lmm/n;->a:Lmm/n;

    iget-boolean v8, v0, Lfa/a;->s:Z

    iget v9, v0, Lfa/a;->w:I

    const/4 v10, -0x1

    iget-object v11, v0, Lfa/a;->v:Lha/r;

    iget-object v12, v0, Lfa/a;->t:Lfa/q;

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2d

    :pswitch_1
    iget-object v2, v0, Lfa/a;->e:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/ui/common/Outcome$Companion;

    iget-object v3, v0, Lfa/a;->r:Ljava/lang/Object;

    check-cast v3, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v14, v3

    const/4 v7, 0x0

    move-object/from16 v3, p1

    goto/16 :goto_2c

    :pswitch_2
    iget-boolean v2, v0, Lfa/a;->p:Z

    iget v8, v0, Lfa/a;->o:I

    iget v9, v0, Lfa/a;->n:I

    iget-object v11, v0, Lfa/a;->k:Ljava/util/Iterator;

    iget-object v12, v0, Lfa/a;->j:Lha/r;

    iget-object v13, v0, Lfa/a;->i:Ljava/lang/Object;

    check-cast v13, Lfa/q;

    iget-object v14, v0, Lfa/a;->h:Ljava/lang/Object;

    check-cast v14, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v15, v0, Lfa/a;->e:Ljava/lang/Object;

    check-cast v15, Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v6, v0, Lfa/a;->r:Ljava/lang/Object;

    check-cast v6, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move v5, v9

    move v9, v10

    goto/16 :goto_27

    :pswitch_3
    iget-boolean v2, v0, Lfa/a;->p:Z

    iget v6, v0, Lfa/a;->o:I

    iget v8, v0, Lfa/a;->n:I

    iget-object v9, v0, Lfa/a;->m:Ljava/util/Iterator;

    iget-object v11, v0, Lfa/a;->l:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v12, v0, Lfa/a;->k:Ljava/util/Iterator;

    iget-object v13, v0, Lfa/a;->j:Lha/r;

    iget-object v14, v0, Lfa/a;->i:Ljava/lang/Object;

    check-cast v14, Lfa/q;

    iget-object v15, v0, Lfa/a;->h:Ljava/lang/Object;

    check-cast v15, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v5, v0, Lfa/a;->e:Ljava/lang/Object;

    check-cast v5, Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v7, v0, Lfa/a;->r:Ljava/lang/Object;

    check-cast v7, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v24, v15

    move-object v15, v5

    move v5, v8

    move v8, v6

    move-object v6, v7

    move-object v7, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move-object/from16 v14, v24

    goto/16 :goto_24

    :pswitch_4
    iget-boolean v2, v0, Lfa/a;->p:Z

    iget v5, v0, Lfa/a;->o:I

    iget v6, v0, Lfa/a;->n:I

    iget-object v7, v0, Lfa/a;->l:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v8, v0, Lfa/a;->k:Ljava/util/Iterator;

    iget-object v9, v0, Lfa/a;->j:Lha/r;

    iget-object v11, v0, Lfa/a;->i:Ljava/lang/Object;

    check-cast v11, Lfa/q;

    iget-object v12, v0, Lfa/a;->h:Ljava/lang/Object;

    check-cast v12, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v13, v0, Lfa/a;->e:Ljava/lang/Object;

    check-cast v13, Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v14, v0, Lfa/a;->r:Ljava/lang/Object;

    check-cast v14, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v10, p1

    move-object/from16 v24, v11

    move-object v11, v7

    move-object/from16 v7, v24

    goto/16 :goto_23

    :pswitch_5
    iget-object v2, v0, Lfa/a;->i:Ljava/lang/Object;

    check-cast v2, Ljava/util/Iterator;

    iget-object v5, v0, Lfa/a;->h:Ljava/lang/Object;

    check-cast v5, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v6, v0, Lfa/a;->e:Ljava/lang/Object;

    check-cast v6, Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v7, v0, Lfa/a;->r:Ljava/lang/Object;

    check-cast v7, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v18, v3

    move-object/from16 v19, v4

    goto/16 :goto_2b

    :pswitch_6
    iget-object v2, v0, Lfa/a;->h:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v5, v0, Lfa/a;->e:Ljava/lang/Object;

    check-cast v5, Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v6, v0, Lfa/a;->r:Ljava/lang/Object;

    check-cast v6, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v18, v3

    move-object/from16 v19, v4

    move-object v7, v6

    move-object v6, v5

    move-object v5, v2

    move-object/from16 v2, p1

    goto/16 :goto_2a

    :pswitch_7
    iget-object v2, v0, Lfa/a;->i:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v5, v0, Lfa/a;->h:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    iget-object v6, v0, Lfa/a;->e:Ljava/lang/Object;

    check-cast v6, Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v7, v0, Lfa/a;->r:Ljava/lang/Object;

    check-cast v7, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v18, v3

    move-object/from16 v19, v4

    move-object v3, v5

    const/4 v5, 0x1

    goto/16 :goto_f

    :pswitch_8
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Lfa/a;->r:Ljava/lang/Object;

    move-object v7, v2

    check-cast v7, Lkotlinx/coroutines/flow/FlowCollector;

    iget v2, v0, Lfa/a;->u:I

    if-eqz v8, :cond_0

    iget v5, v12, Lfa/q;->y:I

    if-ne v5, v10, :cond_1

    :cond_0
    iput v2, v12, Lfa/q;->y:I

    :cond_1
    iget v5, v12, Lfa/q;->y:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v13, "get "

    invoke-direct {v6, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v13, " "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v12, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v5, v12, Lfa/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v5, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v6

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v6

    if-nez v6, :cond_3

    :cond_2
    iget-object v6, v12, Lfa/q;->p:Lcom/honeyspace/common/utils/CoverSyncHelper;

    const/4 v13, 0x1

    invoke-virtual {v6, v13}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay(Z)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v6

    :cond_3
    invoke-static {v12, v11, v6, v2, v9}, Lfa/q;->b(Lfa/q;Lha/r;Lcom/honeyspace/sdk/database/field/DisplayType;II)Ljava/util/List;

    move-result-object v13

    sget-object v14, Lha/r;->h:Lha/r;

    if-eq v11, v14, :cond_2b

    iget-object v14, v12, Lfa/q;->k:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-interface {v14}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getActiveItems()Ljava/util/List;

    move-result-object v15

    iput-object v15, v12, Lfa/q;->w:Ljava/util/List;

    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_0
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_7

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v17, v16

    check-cast v17, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual/range {v17 .. v17}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v10

    move-object/from16 v18, v3

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v3

    invoke-static {v10, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    sget-object v3, Lcom/honeyspace/common/utils/SemWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemWrapper;

    sget-object v10, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    move-object/from16 v19, v4

    invoke-virtual/range {v17 .. v17}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v4

    invoke-virtual {v10, v4}, Lcom/honeyspace/sdk/UserHandleWrapper;->getIdentifier(Landroid/os/UserHandle;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/honeyspace/common/utils/SemWrapper;->isDualAppId(I)Z

    move-result v3

    if-nez v3, :cond_5

    const/4 v3, 0x1

    goto :goto_1

    :cond_4
    move-object/from16 v19, v4

    :cond_5
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_6

    goto :goto_2

    :cond_6
    move-object/from16 v3, v18

    move-object/from16 v4, v19

    const/4 v10, -0x1

    goto :goto_0

    :cond_7
    move-object/from16 v18, v3

    move-object/from16 v19, v4

    const/16 v16, 0x0

    :goto_2
    if-eqz v16, :cond_8

    const/4 v3, 0x1

    goto :goto_3

    :cond_8
    const/4 v3, 0x0

    :goto_3
    invoke-interface {v14}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getHiddenItems()Ljava/util/List;

    move-result-object v4

    iput-object v4, v12, Lfa/q;->x:Ljava/util/List;

    iget-boolean v4, v0, Lfa/a;->x:Z

    const/4 v10, 0x1

    xor-int/2addr v4, v10

    invoke-virtual {v12, v13, v10, v4}, Lfa/q;->h(Ljava/util/List;ZZ)Ljava/util/ArrayList;

    move-result-object v4

    invoke-static {v12, v11, v6, v2, v9}, Lfa/q;->b(Lfa/q;Lha/r;Lcom/honeyspace/sdk/database/field/DisplayType;II)Ljava/util/List;

    move-result-object v2

    if-eqz v3, :cond_13

    sget-object v10, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    iget-object v13, v12, Lfa/q;->w:Ljava/util/List;

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_4
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_b

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    move-object v15, v14

    check-cast v15, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-object/from16 p1, v13

    invoke-virtual {v15}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v13

    move-object/from16 v16, v14

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v14

    invoke-static {v13, v14}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_9

    sget-object v13, Lcom/honeyspace/common/utils/SemWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemWrapper;

    sget-object v14, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {v15}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v15

    invoke-virtual {v14, v15}, Lcom/honeyspace/sdk/UserHandleWrapper;->getIdentifier(Landroid/os/UserHandle;)I

    move-result v14

    invoke-virtual {v13, v14}, Lcom/honeyspace/common/utils/SemWrapper;->isDualAppId(I)Z

    move-result v13

    if-nez v13, :cond_9

    const/4 v13, 0x1

    goto :goto_5

    :cond_9
    const/4 v13, 0x0

    :goto_5
    if-eqz v13, :cond_a

    goto :goto_6

    :cond_a
    move-object/from16 v13, p1

    goto :goto_4

    :cond_b
    const/16 v16, 0x0

    :goto_6
    check-cast v16, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    if-eqz v16, :cond_c

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v13

    if-eqz v13, :cond_c

    goto :goto_7

    :cond_c
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v13

    :goto_7
    const-string v14, "activeItems.firstOrNull \u2026}?.user ?: myUserHandle()"

    invoke-static {v13, v14}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10, v13}, Lcom/honeyspace/sdk/UserHandleWrapper;->getIdentifier(Landroid/os/UserHandle;)I

    move-result v10

    new-instance v13, Lk0/i;

    const/16 v14, 0xf

    invoke-direct {v13, v14}, Lk0/i;-><init>(I)V

    invoke-static {v2, v13}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v13

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_8
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_14

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    sget-object v15, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    move-object/from16 p1, v13

    invoke-virtual {v14}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v13

    invoke-interface {v5, v15, v13}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v13

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_9
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_11

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    move-object/from16 v16, v15

    check-cast v16, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v17, v5

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v5

    move-object/from16 v20, v13

    sget-object v13, Lcom/honeyspace/sdk/database/field/HiddenType;->UNHIDDEN:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-ne v5, v13, :cond_f

    iget-boolean v5, v0, Lfa/a;->y:Z

    if-eqz v5, :cond_d

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v5

    if-ne v5, v10, :cond_e

    goto :goto_a

    :cond_d
    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v5

    if-eq v5, v10, :cond_e

    :goto_a
    const/4 v5, 0x1

    goto :goto_b

    :cond_e
    const/4 v5, 0x0

    :goto_b
    if-eqz v5, :cond_f

    const/4 v5, 0x1

    goto :goto_c

    :cond_f
    const/4 v5, 0x0

    :goto_c
    if-eqz v5, :cond_10

    goto :goto_d

    :cond_10
    move-object/from16 v5, v17

    move-object/from16 v13, v20

    goto :goto_9

    :cond_11
    move-object/from16 v17, v5

    const/4 v15, 0x0

    :goto_d
    check-cast v15, Lcom/honeyspace/sdk/database/entity/ItemData;

    if-eqz v15, :cond_12

    invoke-virtual {v14}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v5

    const/4 v10, 0x1

    add-int/2addr v5, v10

    goto :goto_e

    :cond_12
    move-object/from16 v13, p1

    move-object/from16 v5, v17

    goto :goto_8

    :cond_13
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_15

    :cond_14
    const/4 v5, 0x1

    goto :goto_e

    :cond_15
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    :goto_e
    sget-object v10, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-virtual {v10, v5, v3}, Lcom/honeyspace/ui/common/Outcome$Companion;->start(IZ)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v3

    iput-object v7, v0, Lfa/a;->r:Ljava/lang/Object;

    iput-object v6, v0, Lfa/a;->e:Ljava/lang/Object;

    iput-object v2, v0, Lfa/a;->h:Ljava/lang/Object;

    iput-object v4, v0, Lfa/a;->i:Ljava/lang/Object;

    const/4 v5, 0x1

    iput v5, v0, Lfa/a;->q:I

    invoke-interface {v7, v3, v0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_16

    return-object v1

    :cond_16
    move-object v3, v2

    move-object v2, v4

    :goto_f
    invoke-virtual {v12}, Lfa/q;->o()Z

    move-result v4

    if-nez v4, :cond_2a

    invoke-virtual {v12}, Lfa/q;->j()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v4

    iget-object v10, v12, Lfa/q;->r:Lcom/honeyspace/ui/common/model/ChangeMessage;

    invoke-virtual {v10, v5, v4}, Lcom/honeyspace/ui/common/model/ChangeMessage;->needToChangeMessage(ZLcom/honeyspace/sdk/database/field/DisplayType;)Z

    move-result v4

    if-eqz v4, :cond_2a

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_17
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_18

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v13, v5

    check-cast v13, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v13

    sget-object v14, Lcom/honeyspace/ui/common/model/ChangeMessage;->Companion:Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;

    invoke-virtual {v14}, Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;->getCOMPONENT_NAME_SM()Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x0

    invoke-static {v13, v14, v15}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v13

    if-eqz v13, :cond_17

    goto :goto_10

    :cond_18
    const/4 v5, 0x0

    :goto_10
    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    if-nez v5, :cond_19

    :goto_11
    move-object/from16 p1, v3

    :goto_12
    move-object/from16 v16, v6

    goto/16 :goto_1b

    :cond_19
    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v4

    sget-object v13, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne v4, v13, :cond_1a

    goto :goto_11

    :cond_1a
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_13
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_1c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v14}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v14

    sget-object v15, Lcom/honeyspace/ui/common/model/ChangeMessage;->Companion:Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;

    invoke-virtual {v15}, Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;->getCOMPONENT_NAME_AM()Ljava/lang/String;

    move-result-object v15

    move-object/from16 p1, v3

    const/4 v3, 0x0

    invoke-static {v14, v15, v3}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v14

    if-eqz v14, :cond_1b

    goto :goto_14

    :cond_1b
    move-object/from16 v3, p1

    goto :goto_13

    :cond_1c
    move-object/from16 p1, v3

    const/4 v3, 0x0

    const/4 v13, 0x0

    :goto_14
    check-cast v13, Lcom/honeyspace/sdk/database/entity/ItemData;

    if-nez v13, :cond_1d

    :goto_15
    goto :goto_12

    :cond_1d
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v14, v4

    check-cast v14, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v14}, Lcom/honeyspace/sdk/database/entity/ItemData;->getTitle()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v14}, Lcom/honeyspace/ui/common/model/ChangeMessage;->isSamsungFolder(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_1e

    goto :goto_16

    :cond_1f
    const/4 v4, 0x0

    :goto_16
    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v2

    sget-object v14, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-eq v2, v14, :cond_23

    invoke-virtual {v13}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v2

    iget-object v15, v12, Lfa/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v15, v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v2

    if-nez v2, :cond_20

    :goto_17
    goto :goto_15

    :cond_20
    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v3

    invoke-interface {v15, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v3

    if-nez v3, :cond_21

    goto :goto_17

    :cond_21
    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v15

    move-object/from16 v16, v6

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v6

    if-gt v15, v6, :cond_22

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v2

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v3

    if-ne v2, v3, :cond_24

    invoke-virtual {v13}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v2

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v3

    if-le v2, v3, :cond_24

    :cond_22
    const/4 v2, 0x1

    goto :goto_18

    :cond_23
    move-object/from16 v16, v6

    :cond_24
    const/4 v2, 0x0

    :goto_18
    const-string v3, "changeMessage(), change the position of am / sm in applist"

    invoke-static {v12, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v3

    invoke-virtual {v13, v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v3

    invoke-virtual {v13, v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v3

    invoke-virtual {v13, v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    invoke-virtual {v13}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v3

    if-eqz v3, :cond_27

    invoke-virtual {v13}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v6

    if-eqz v6, :cond_25

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getContainerId()I

    move-result v6

    goto :goto_19

    :cond_25
    const/4 v6, -0x1

    :goto_19
    invoke-virtual {v3, v6}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setContainerId(I)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v6

    if-eqz v6, :cond_26

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getRank()I

    move-result v6

    goto :goto_1a

    :cond_26
    const/4 v6, -0x1

    :goto_1a
    invoke-virtual {v3, v6}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->setRank(I)V

    :cond_27
    invoke-virtual {v12, v13}, Lfa/q;->s(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    if-eqz v4, :cond_28

    invoke-virtual {v5, v14}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v2

    invoke-virtual {v5, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setContainerId(I)V

    const v2, 0x7fffffff

    invoke-virtual {v5, v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    invoke-virtual {v12, v5}, Lfa/q;->s(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    goto :goto_1b

    :cond_28
    if-eqz v2, :cond_29

    const-string v2, "move to the last position of applist"

    invoke-virtual {v12, v5, v2}, Lfa/q;->d(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    :cond_29
    :goto_1b
    invoke-virtual {v12}, Lfa/q;->j()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v10, v3, v2}, Lcom/honeyspace/ui/common/model/ChangeMessage;->saveCompletedSharedPref(ZLcom/honeyspace/sdk/database/field/DisplayType;)V

    goto :goto_1c

    :cond_2a
    move-object/from16 p1, v3

    move-object/from16 v16, v6

    :goto_1c
    move-object/from16 v13, p1

    move-object/from16 v6, v16

    goto :goto_1d

    :cond_2b
    move-object/from16 v18, v3

    move-object/from16 v19, v4

    :goto_1d
    sget-object v2, Lha/r;->k:Lha/r;

    sget-object v3, Lha/r;->j:Lha/r;

    iget-boolean v4, v0, Lfa/a;->z:Z

    if-eqz v4, :cond_2d

    if-eq v11, v3, :cond_2c

    if-ne v11, v2, :cond_2d

    :cond_2c
    iget-object v5, v12, Lfa/q;->n:Lkotlinx/coroutines/CoroutineDispatcher;

    goto :goto_1e

    :cond_2d
    iget-object v5, v12, Lfa/q;->m:Lkotlinx/coroutines/CoroutineDispatcher;

    :goto_1e
    if-eq v11, v3, :cond_3c

    if-ne v11, v2, :cond_2e

    goto/16 :goto_29

    :cond_2e
    iget-object v2, v12, Lfa/q;->p:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3, v9, v8}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCoverSyncPlusPageRank(IIZ)I

    move-result v2

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move-object v8, v3

    move-object v13, v6

    move-object v14, v7

    move-object/from16 v3, v18

    move v6, v2

    move v2, v4

    move-object/from16 v4, v19

    move-object/from16 v24, v12

    move-object v12, v5

    move-object/from16 v5, v24

    :goto_1f
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_40

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v15, "GET "

    invoke-direct {v10, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v15, " : "

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v10}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/lang/Enum;->ordinal()I

    move-result v10

    if-eqz v10, :cond_30

    const/4 v15, 0x1

    if-eq v10, v15, :cond_2f

    const/4 v10, -0x1

    goto :goto_21

    :cond_2f
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v10

    if-eq v10, v9, :cond_31

    const/4 v10, -0x1

    if-eq v6, v10, :cond_32

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v15

    if-ne v15, v6, :cond_32

    goto :goto_20

    :cond_30
    const/4 v10, -0x1

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v15

    if-eq v15, v9, :cond_32

    if-eq v6, v10, :cond_31

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v10

    if-eq v10, v6, :cond_32

    :cond_31
    :goto_20
    move v7, v9

    const/4 v9, -0x1

    goto/16 :goto_28

    :cond_32
    :goto_21
    if-eqz v2, :cond_34

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v10

    if-eq v10, v9, :cond_33

    const/4 v10, -0x1

    if-eq v6, v10, :cond_34

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v10

    if-ne v10, v6, :cond_34

    :cond_33
    iget-object v10, v5, Lfa/q;->n:Lkotlinx/coroutines/CoroutineDispatcher;

    goto :goto_22

    :cond_34
    iget-object v10, v5, Lfa/q;->m:Lkotlinx/coroutines/CoroutineDispatcher;

    :goto_22
    iput-object v14, v0, Lfa/a;->r:Ljava/lang/Object;

    iput-object v13, v0, Lfa/a;->e:Ljava/lang/Object;

    iput-object v12, v0, Lfa/a;->h:Ljava/lang/Object;

    iput-object v5, v0, Lfa/a;->i:Ljava/lang/Object;

    iput-object v11, v0, Lfa/a;->j:Lha/r;

    iput-object v8, v0, Lfa/a;->k:Ljava/util/Iterator;

    iput-object v7, v0, Lfa/a;->l:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput v6, v0, Lfa/a;->n:I

    iput v9, v0, Lfa/a;->o:I

    iput-boolean v2, v0, Lfa/a;->p:Z

    const/4 v15, 0x4

    iput v15, v0, Lfa/a;->q:I

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v15, Lfa/l;

    const/16 v23, 0x0

    move-object/from16 v18, v15

    move-object/from16 v19, v5

    move-object/from16 v20, v7

    move-object/from16 v21, v10

    move-object/from16 v22, v13

    invoke-direct/range {v18 .. v23}, Lfa/l;-><init>(Lfa/q;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Lkotlin/coroutines/CoroutineContext;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)V

    invoke-static {v10, v15, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v1, :cond_35

    return-object v1

    :cond_35
    move-object/from16 v24, v7

    move-object v7, v5

    move v5, v9

    move-object v9, v11

    move-object/from16 v11, v24

    :goto_23
    check-cast v10, Ljava/lang/Iterable;

    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    move-object v15, v13

    move-object v13, v7

    move-object v7, v11

    move-object v11, v8

    move v8, v5

    move v5, v6

    move-object v6, v14

    move-object v14, v12

    move-object v12, v9

    move-object v9, v10

    :goto_24
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_37

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lha/e;

    move-object/from16 p0, v4

    sget-object v4, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-virtual {v4, v10}, Lcom/honeyspace/ui/common/Outcome$Companion;->loading(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v4

    iput-object v6, v0, Lfa/a;->r:Ljava/lang/Object;

    iput-object v15, v0, Lfa/a;->e:Ljava/lang/Object;

    iput-object v14, v0, Lfa/a;->h:Ljava/lang/Object;

    iput-object v13, v0, Lfa/a;->i:Ljava/lang/Object;

    iput-object v12, v0, Lfa/a;->j:Lha/r;

    iput-object v11, v0, Lfa/a;->k:Ljava/util/Iterator;

    iput-object v7, v0, Lfa/a;->l:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput-object v9, v0, Lfa/a;->m:Ljava/util/Iterator;

    iput v5, v0, Lfa/a;->n:I

    iput v8, v0, Lfa/a;->o:I

    iput-boolean v2, v0, Lfa/a;->p:Z

    const/4 v10, 0x5

    iput v10, v0, Lfa/a;->q:I

    invoke-interface {v6, v4, v0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_36

    return-object v1

    :cond_36
    move-object/from16 v4, p0

    goto :goto_24

    :cond_37
    move-object/from16 p0, v4

    if-ne v12, v3, :cond_3a

    const/4 v9, -0x1

    if-eq v5, v9, :cond_38

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v4

    if-ne v4, v5, :cond_39

    goto :goto_25

    :cond_38
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v4

    if-ne v4, v8, :cond_39

    goto :goto_25

    :cond_39
    const/4 v4, 0x0

    goto :goto_26

    :cond_3a
    const/4 v9, -0x1

    :goto_25
    const/4 v4, 0x1

    :goto_26
    sget-object v10, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v7

    invoke-virtual {v10, v7, v4}, Lcom/honeyspace/ui/common/Outcome$Companion;->pageLoadingComplete(IZ)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v4

    iput-object v6, v0, Lfa/a;->r:Ljava/lang/Object;

    iput-object v15, v0, Lfa/a;->e:Ljava/lang/Object;

    iput-object v14, v0, Lfa/a;->h:Ljava/lang/Object;

    iput-object v13, v0, Lfa/a;->i:Ljava/lang/Object;

    iput-object v12, v0, Lfa/a;->j:Lha/r;

    iput-object v11, v0, Lfa/a;->k:Ljava/util/Iterator;

    const/4 v7, 0x0

    iput-object v7, v0, Lfa/a;->l:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput-object v7, v0, Lfa/a;->m:Ljava/util/Iterator;

    iput v5, v0, Lfa/a;->n:I

    iput v8, v0, Lfa/a;->o:I

    iput-boolean v2, v0, Lfa/a;->p:Z

    const/4 v7, 0x6

    iput v7, v0, Lfa/a;->q:I

    invoke-interface {v6, v4, v0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_3b

    return-object v1

    :cond_3b
    move-object/from16 v4, p0

    :goto_27
    move v7, v8

    move-object v8, v11

    move-object v11, v12

    move-object v12, v14

    move-object v14, v6

    move v6, v5

    move-object v5, v13

    move-object v13, v15

    :goto_28
    move v9, v7

    goto/16 :goto_1f

    :cond_3c
    :goto_29
    iput-object v7, v0, Lfa/a;->r:Ljava/lang/Object;

    iput-object v6, v0, Lfa/a;->e:Ljava/lang/Object;

    iput-object v5, v0, Lfa/a;->h:Ljava/lang/Object;

    const/4 v2, 0x0

    iput-object v2, v0, Lfa/a;->i:Ljava/lang/Object;

    const/4 v3, 0x2

    iput v3, v0, Lfa/a;->q:I

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Lfa/i;

    invoke-direct {v3, v12, v13, v6, v2}, Lfa/i;-><init>(Lfa/q;Ljava/util/List;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)V

    invoke-static {v5, v3, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_3d

    return-object v1

    :cond_3d
    :goto_2a
    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3e
    :goto_2b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lha/e;

    sget-object v4, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-virtual {v4, v3}, Lcom/honeyspace/ui/common/Outcome$Companion;->loading(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v3

    iput-object v7, v0, Lfa/a;->r:Ljava/lang/Object;

    iput-object v6, v0, Lfa/a;->e:Ljava/lang/Object;

    iput-object v5, v0, Lfa/a;->h:Ljava/lang/Object;

    iput-object v2, v0, Lfa/a;->i:Ljava/lang/Object;

    const/4 v4, 0x3

    iput v4, v0, Lfa/a;->q:I

    invoke-interface {v7, v3, v0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_3e

    return-object v1

    :cond_3f
    move-object v12, v5

    move-object v13, v6

    move-object v14, v7

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    :cond_40
    iget-object v2, v0, Lfa/a;->v:Lha/r;

    if-ne v2, v3, :cond_41

    return-object v4

    :cond_41
    sget-object v2, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    iget v3, v0, Lfa/a;->w:I

    iget-object v5, v0, Lfa/a;->t:Lfa/q;

    iget v6, v0, Lfa/a;->u:I

    invoke-virtual {v5, v6, v13, v3}, Lfa/q;->i(ILcom/honeyspace/sdk/database/field/DisplayType;I)Ljava/util/List;

    move-result-object v3

    iput-object v14, v0, Lfa/a;->r:Ljava/lang/Object;

    iput-object v2, v0, Lfa/a;->e:Ljava/lang/Object;

    const/4 v7, 0x0

    iput-object v7, v0, Lfa/a;->h:Ljava/lang/Object;

    iput-object v7, v0, Lfa/a;->i:Ljava/lang/Object;

    iput-object v7, v0, Lfa/a;->j:Lha/r;

    iput-object v7, v0, Lfa/a;->k:Ljava/util/Iterator;

    const/4 v8, 0x7

    iput v8, v0, Lfa/a;->q:I

    new-instance v8, Lfa/n;

    invoke-direct {v8, v5, v3, v6, v7}, Lfa/n;-><init>(Lfa/q;Ljava/util/List;ILkotlin/coroutines/Continuation;)V

    invoke-static {v12, v8, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_42

    return-object v1

    :cond_42
    :goto_2c
    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/Outcome$Companion;->success(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v2

    iput-object v7, v0, Lfa/a;->r:Ljava/lang/Object;

    iput-object v7, v0, Lfa/a;->e:Ljava/lang/Object;

    const/16 v3, 0x8

    iput v3, v0, Lfa/a;->q:I

    invoke-interface {v14, v2, v0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_43

    return-object v1

    :cond_43
    :goto_2d
    iget-object v0, v0, Lfa/a;->t:Lfa/q;

    invoke-virtual {v0}, Lfa/q;->o()Z

    move-result v1

    if-nez v1, :cond_44

    iget-object v0, v0, Lfa/q;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/IconSource;->runValidation()V

    :cond_44
    return-object v4

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
