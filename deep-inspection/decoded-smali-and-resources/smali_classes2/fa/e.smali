.class public final Lfa/e;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/lang/Object;

.field public h:Ljava/util/Iterator;

.field public i:I

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic k:Lfa/q;

.field public final synthetic l:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lfa/q;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lfa/e;->k:Lfa/q;

    iput-object p2, p0, Lfa/e;->l:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lfa/e;

    iget-object v1, p0, Lfa/e;->k:Lfa/q;

    iget-object p0, p0, Lfa/e;->l:Ljava/lang/String;

    invoke-direct {v0, v1, p0, p2}, Lfa/e;-><init>(Lfa/q;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lfa/e;->j:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lfa/e;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lfa/e;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lfa/e;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lfa/e;->i:I

    const/4 v3, 0x4

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x3

    const/4 v7, 0x0

    if-eqz v2, :cond_4

    if-eq v2, v5, :cond_3

    if-eq v2, v4, :cond_2

    if-eq v2, v6, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v2, v0, Lfa/e;->e:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/ui/common/Outcome$Companion;

    iget-object v4, v0, Lfa/e;->j:Ljava/lang/Object;

    check-cast v4, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v5, p1

    goto/16 :goto_6

    :cond_2
    iget-object v2, v0, Lfa/e;->h:Ljava/util/Iterator;

    iget-object v5, v0, Lfa/e;->e:Ljava/lang/Object;

    check-cast v5, Lfa/q;

    iget-object v8, v0, Lfa/e;->j:Ljava/lang/Object;

    check-cast v8, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v9, p1

    goto/16 :goto_4

    :cond_3
    iget-object v2, v0, Lfa/e;->j:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Lfa/e;->j:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/flow/FlowCollector;

    sget-object v8, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    const/4 v9, 0x0

    invoke-static {v8, v9, v9, v6, v7}, Lcom/honeyspace/ui/common/Outcome$Companion;->start$default(Lcom/honeyspace/ui/common/Outcome$Companion;IZILjava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v8

    iput-object v2, v0, Lfa/e;->j:Ljava/lang/Object;

    iput v5, v0, Lfa/e;->i:I

    invoke-interface {v2, v8, v0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v1, :cond_5

    return-object v1

    :cond_5
    :goto_0
    iget-object v5, v0, Lfa/e;->k:Lfa/q;

    iget-object v8, v5, Lfa/q;->z:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_7

    iget-object v8, v5, Lfa/q;->A:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v8}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_6

    goto :goto_1

    :cond_6
    move-object v4, v2

    goto :goto_5

    :cond_7
    :goto_1
    iget-object v8, v5, Lfa/q;->k:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getActiveItems()Ljava/util/List;

    move-result-object v9

    invoke-static {v9}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v9

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getHiddenItems()Ljava/util/List;

    move-result-object v8

    invoke-static {v8, v9}, Lnm/m;->P0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v8

    instance-of v9, v8, Lvm/a;

    if-eqz v9, :cond_9

    instance-of v9, v8, Lvm/c;

    if-eqz v9, :cond_8

    goto :goto_2

    :cond_8
    const-string v0, "kotlin.collections.MutableList"

    invoke-static {v8, v0}, Luh/a;->i0(Ljava/lang/Object;Ljava/lang/String;)V

    throw v7

    :cond_9
    :goto_2
    iput-object v8, v5, Lfa/q;->z:Ljava/util/List;

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move-object/from16 v18, v8

    move-object v8, v2

    move-object/from16 v2, v18

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v12, v9

    check-cast v12, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v9, v5, Lfa/q;->l:Lcom/honeyspace/ui/common/model/AppItemCreator;

    iget-object v10, v5, Lfa/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v10}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v10

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x18

    const/16 v17, 0x0

    iput-object v8, v0, Lfa/e;->j:Ljava/lang/Object;

    iput-object v5, v0, Lfa/e;->e:Ljava/lang/Object;

    iput-object v2, v0, Lfa/e;->h:Ljava/util/Iterator;

    iput v4, v0, Lfa/e;->i:I

    move-object v15, v0

    invoke-static/range {v9 .. v17}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v1, :cond_a

    return-object v1

    :cond_a
    :goto_4
    check-cast v9, Lcom/honeyspace/sdk/source/entity/AppItem;

    new-instance v10, Lha/c;

    const/4 v11, -0x1

    invoke-direct {v10, v9, v11, v11}, Lha/c;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;II)V

    iget-object v9, v5, Lfa/q;->A:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v9, v10}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_b
    move-object v4, v8

    :goto_5
    sget-object v2, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    iput-object v4, v0, Lfa/e;->j:Ljava/lang/Object;

    iput-object v2, v0, Lfa/e;->e:Ljava/lang/Object;

    iput-object v7, v0, Lfa/e;->h:Ljava/util/Iterator;

    iput v6, v0, Lfa/e;->i:I

    iget-object v5, v0, Lfa/e;->k:Lfa/q;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Lfa/o;

    iget-object v8, v0, Lfa/e;->l:Ljava/lang/String;

    invoke-direct {v6, v5, v8, v7}, Lfa/o;-><init>(Lfa/q;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iget-object v5, v5, Lfa/q;->m:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v5, v6, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v1, :cond_c

    return-object v1

    :cond_c
    :goto_6
    invoke-virtual {v2, v5}, Lcom/honeyspace/ui/common/Outcome$Companion;->success(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v2

    iput-object v7, v0, Lfa/e;->j:Ljava/lang/Object;

    iput-object v7, v0, Lfa/e;->e:Ljava/lang/Object;

    iput v3, v0, Lfa/e;->i:I

    invoke-interface {v4, v2, v0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_d

    return-object v1

    :cond_d
    :goto_7
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
