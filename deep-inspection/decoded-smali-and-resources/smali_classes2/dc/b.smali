.class public final Ldc/b;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/Iterator;

.field public h:I

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Z

.field public final synthetic k:Z

.field public final synthetic l:Ldc/m;

.field public final synthetic m:I


# direct methods
.method public constructor <init>(ZZLdc/m;ILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-boolean p1, p0, Ldc/b;->j:Z

    iput-boolean p2, p0, Ldc/b;->k:Z

    iput-object p3, p0, Ldc/b;->l:Ldc/m;

    iput p4, p0, Ldc/b;->m:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance v6, Ldc/b;

    iget-boolean v1, p0, Ldc/b;->j:Z

    iget-boolean v2, p0, Ldc/b;->k:Z

    iget-object v3, p0, Ldc/b;->l:Ldc/m;

    iget v4, p0, Ldc/b;->m:I

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Ldc/b;-><init>(ZZLdc/m;ILkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Ldc/b;->i:Ljava/lang/Object;

    return-object v6
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ldc/b;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ldc/b;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ldc/b;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v6, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v7

    iget v0, v6, Ldc/b;->h:I

    const/4 v8, 0x4

    const/4 v1, 0x2

    const/4 v9, 0x3

    const/4 v2, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v0, :cond_4

    if-eq v0, v10, :cond_3

    if-eq v0, v1, :cond_2

    if-eq v0, v9, :cond_1

    if-ne v0, v8, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v0, v6, Ldc/b;->e:Ljava/util/Iterator;

    iget-object v1, v6, Ldc/b;->i:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_2
    iget-object v0, v6, Ldc/b;->i:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v1, v0

    move-object/from16 v0, p1

    goto/16 :goto_1

    :cond_3
    iget-object v0, v6, Ldc/b;->i:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v0, v6, Ldc/b;->i:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/flow/FlowCollector;

    sget-object v3, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-static {v3, v2, v2, v9, v11}, Lcom/honeyspace/ui/common/Outcome$Companion;->start$default(Lcom/honeyspace/ui/common/Outcome$Companion;IZILjava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v3

    iput-object v0, v6, Ldc/b;->i:Ljava/lang/Object;

    iput v10, v6, Ldc/b;->h:I

    invoke-interface {v0, v3, v6}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v7, :cond_5

    return-object v7

    :cond_5
    :goto_0
    move-object v12, v0

    iget v0, v6, Ldc/b;->m:I

    iget-boolean v3, v6, Ldc/b;->k:Z

    iget-boolean v4, v6, Ldc/b;->j:Z

    iget-object v5, v6, Ldc/b;->l:Ldc/m;

    if-nez v4, :cond_6

    if-eqz v3, :cond_7

    :cond_6
    iget v13, v5, Ldc/m;->A:I

    const/4 v14, -0x1

    if-ne v13, v14, :cond_8

    :cond_7
    iput v0, v5, Ldc/m;->A:I

    :cond_8
    iget-object v13, v5, Ldc/m;->k:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-interface {v13}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getActiveItems()Ljava/util/List;

    move-result-object v13

    invoke-static {v13}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v13

    iput-object v13, v5, Ldc/m;->B:Ljava/util/List;

    iget-object v13, v5, Ldc/m;->k:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-interface {v13}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getHiddenItems()Ljava/util/List;

    move-result-object v13

    iput-object v13, v5, Ldc/m;->C:Ljava/util/List;

    if-nez v4, :cond_9

    if-nez v3, :cond_9

    iget-object v13, v5, Ldc/m;->r:Lcom/honeyspace/ui/common/model/ChangeMessage;

    invoke-virtual {v5}, Ldc/m;->c()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v14

    invoke-virtual {v13, v2, v14}, Lcom/honeyspace/ui/common/model/ChangeMessage;->needToChangeMessage(ZLcom/honeyspace/sdk/database/field/DisplayType;)Z

    move-result v13

    if-eqz v13, :cond_9

    move v2, v10

    :cond_9
    iput-boolean v2, v5, Ldc/m;->D:Z

    iget-object v2, v5, Ldc/m;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    sget-object v13, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-interface {v2, v13, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v13

    const-string v14, "init : honeyDataList count = "

    const-string v15, " containerId="

    const-string v8, " "

    invoke-static {v14, v13, v15, v0, v8}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v6, Ldc/b;->l:Ldc/m;

    const/4 v3, 0x1

    iget-boolean v4, v6, Ldc/b;->j:Z

    iget v5, v6, Ldc/b;->m:I

    iput-object v12, v6, Ldc/b;->i:Ljava/lang/Object;

    iput v1, v6, Ldc/b;->h:I

    move-object v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move-object/from16 v5, p0

    invoke-virtual/range {v0 .. v5}, Ldc/m;->i(Ljava/util/List;ZZILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v7, :cond_a

    return-object v7

    :cond_a
    move-object v1, v12

    :goto_1
    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfc/i;

    sget-object v3, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-virtual {v3, v2}, Lcom/honeyspace/ui/common/Outcome$Companion;->loading(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v2

    iput-object v1, v6, Ldc/b;->i:Ljava/lang/Object;

    iput-object v0, v6, Ldc/b;->e:Ljava/util/Iterator;

    iput v9, v6, Ldc/b;->h:I

    invoke-interface {v1, v2, v6}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v7, :cond_b

    return-object v7

    :cond_c
    sget-object v0, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-static {v0, v11, v10, v11}, Lcom/honeyspace/ui/common/Outcome$Companion;->success$default(Lcom/honeyspace/ui/common/Outcome$Companion;Ljava/lang/Object;ILjava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v0

    iput-object v11, v6, Ldc/b;->i:Ljava/lang/Object;

    iput-object v11, v6, Ldc/b;->e:Ljava/util/Iterator;

    const/4 v2, 0x4

    iput v2, v6, Ldc/b;->h:I

    invoke-interface {v1, v0, v6}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v7, :cond_d

    return-object v7

    :cond_d
    :goto_3
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
