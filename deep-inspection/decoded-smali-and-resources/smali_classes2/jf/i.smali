.class public final Ljf/i;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/List;

.field public h:Ljava/util/List;

.field public i:Ljf/q;

.field public j:Ljava/util/Iterator;

.field public k:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field public l:Ljava/util/Iterator;

.field public m:Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

.field public n:I

.field public final synthetic o:Lcom/honeyspace/sdk/database/field/DisplayType;

.field public final synthetic p:Ljf/q;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/database/field/DisplayType;Ljf/q;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ljf/i;->o:Lcom/honeyspace/sdk/database/field/DisplayType;

    iput-object p2, p0, Ljf/i;->p:Ljf/q;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Ljf/i;

    iget-object v0, p0, Ljf/i;->o:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object p0, p0, Ljf/i;->p:Ljf/q;

    invoke-direct {p1, v0, p0, p2}, Ljf/i;-><init>(Lcom/honeyspace/sdk/database/field/DisplayType;Ljf/q;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ljf/i;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ljf/i;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ljf/i;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ljf/i;->n:I

    const-string v3, "loadCoverPostPositionItems "

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v4, :cond_0

    iget-object v2, v0, Ljf/i;->m:Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    iget-object v5, v0, Ljf/i;->l:Ljava/util/Iterator;

    iget-object v6, v0, Ljf/i;->k:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v7, v0, Ljf/i;->j:Ljava/util/Iterator;

    iget-object v8, v0, Ljf/i;->i:Ljf/q;

    iget-object v9, v0, Ljf/i;->h:Ljava/util/List;

    iget-object v10, v0, Ljf/i;->e:Ljava/util/List;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v11, v7

    move-object v7, v9

    move-object v9, v6

    move-object v6, v5

    move-object v5, v3

    move-object v3, v10

    move-object/from16 v10, p1

    goto/16 :goto_2

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v2

    if-eqz v2, :cond_9

    sget-object v2, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v2

    iget-object v5, v0, Ljf/i;->o:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-eq v5, v2, :cond_2

    goto/16 :goto_3

    :cond_2
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v5, v0, Ljf/i;->p:Ljf/q;

    iget-object v6, v5, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget v7, v5, Ljf/q;->L:I

    sget-object v8, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-interface {v6, v7, v8}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v6

    invoke-static {v5, v6}, Ljf/q;->b(Ljf/q;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v6

    iget-object v7, v5, Ljf/q;->J:Ljava/util/List;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_3
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v9, v5, Ljf/q;->K:Ljava/util/List;

    invoke-interface {v9, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v9

    iget-object v10, v5, Ljf/q;->v:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    invoke-interface {v10, v9}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->isExistOnFrontHome(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v9}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v10, v9}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->getFrontHomeItems(Ljava/lang/String;)Ljava/util/List;

    move-result-object v9

    if-eqz v9, :cond_3

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    move-object/from16 v20, v6

    move-object v6, v5

    move-object v5, v9

    move-object v9, v7

    move-object/from16 v7, v20

    :cond_4
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v15, v10

    check-cast v15, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "homeData "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v15}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getResultState()Z

    move-result v10

    if-nez v10, :cond_4

    invoke-virtual {v15}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getItemType()I

    move-result v10

    if-nez v10, :cond_4

    new-instance v10, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v15}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getComponentName()Ljava/lang/String;

    move-result-object v11

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v12

    const-string v13, "myUserHandle()"

    invoke-static {v12, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v11, v12}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    invoke-interface {v7, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v11, " is already exist."

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v15, v4}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->setResultState(Z)V

    iget-object v10, v6, Ljf/q;->v:Lcom/honeyspace/sdk/database/PostPositionDataSource;

    invoke-interface {v10, v15}, Lcom/honeyspace/sdk/database/PostPositionDataSource;->update(Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;)V

    goto :goto_1

    :cond_5
    iget-object v10, v6, Ljf/q;->l:Lcom/honeyspace/ui/common/model/AppItemCreator;

    iget-object v11, v6, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v11}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v11

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x18

    const/16 v18, 0x0

    iput-object v2, v0, Ljf/i;->e:Ljava/util/List;

    iput-object v7, v0, Ljf/i;->h:Ljava/util/List;

    iput-object v6, v0, Ljf/i;->i:Ljf/q;

    iput-object v9, v0, Ljf/i;->j:Ljava/util/Iterator;

    iput-object v8, v0, Ljf/i;->k:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v5, v0, Ljf/i;->l:Ljava/util/Iterator;

    iput-object v15, v0, Ljf/i;->m:Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    iput v4, v0, Ljf/i;->n:I

    move-object v13, v8

    move-object/from16 v19, v15

    move/from16 v15, v16

    move-object/from16 v16, v0

    invoke-static/range {v10 .. v18}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v1, :cond_6

    return-object v1

    :cond_6
    move-object v11, v9

    move-object v9, v8

    move-object v8, v6

    move-object v6, v5

    move-object v5, v3

    move-object v3, v2

    move-object/from16 v2, v19

    :goto_2
    check-cast v10, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getPageIndex()I

    move-result v12

    invoke-static {v8, v12}, Lt5/f;->r(Lmf/b;I)I

    move-result v12

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getCellX()I

    move-result v13

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;->getCellY()I

    move-result v2

    new-instance v14, Llf/b0;

    invoke-direct {v14, v10, v12, v13, v2}, Llf/b0;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;III)V

    invoke-interface {v3, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v10, "loadCoverPostPositionItems : added "

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move-object v2, v3

    move-object v3, v5

    move-object v5, v6

    move-object v6, v8

    move-object v8, v9

    move-object v9, v11

    goto/16 :goto_1

    :cond_7
    move-object v5, v6

    move-object v6, v7

    move-object v7, v9

    goto/16 :goto_0

    :cond_8
    return-object v2

    :cond_9
    :goto_3
    sget-object v0, Lnm/o;->e:Lnm/o;

    return-object v0
.end method
