.class public final Ljj/q;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ljj/q;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Ljj/q;

    iget-object p0, p0, Ljj/q;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-direct {v0, p0, p2}, Ljj/q;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Ljj/q;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/ui/common/Outcome;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ljj/q;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ljj/q;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ljj/q;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v1, v0, Ljj/q;->e:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/ui/common/Outcome;

    instance-of v2, v1, Lcom/honeyspace/ui/common/Outcome$Start;

    if-nez v2, :cond_13

    instance-of v2, v1, Lcom/honeyspace/ui/common/Outcome$Success;

    iget-object v0, v0, Ljj/q;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    if-eqz v2, :cond_11

    check-cast v1, Lcom/honeyspace/ui/common/Outcome$Success;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/Outcome$Success;->getData()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type kotlin.collections.List<com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem>"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/util/List;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    sget-object v3, Lcom/honeyspace/common/utils/TaskStateChecker;->INSTANCE:Lcom/honeyspace/common/utils/TaskStateChecker;

    invoke-virtual {v3}, Lcom/honeyspace/common/utils/TaskStateChecker;->getVisibleTask()Ljava/util/List;

    move-result-object v3

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v4, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x4

    if-ge v8, v9, :cond_0

    if-eqz v3, :cond_8

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v8, v4, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;

    if-eqz v8, :cond_2

    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    instance-of v9, v8, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v9, :cond_1

    check-cast v8, Lcom/honeyspace/sdk/source/entity/AppItem;

    goto :goto_1

    :cond_1
    move-object v8, v6

    :goto_1
    if-eqz v8, :cond_7

    sget-object v7, Lcom/honeyspace/common/utils/TaskStateChecker;->INSTANCE:Lcom/honeyspace/common/utils/TaskStateChecker;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v9

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v8

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v8

    move-object v10, v4

    check-cast v10, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;

    invoke-virtual {v10}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;->getTaskId()I

    move-result v10

    invoke-virtual {v7, v3, v9, v8, v10}, Lcom/honeyspace/common/utils/TaskStateChecker;->isShowingComponent(Ljava/util/List;Landroid/content/ComponentName;II)Z

    move-result v7

    goto :goto_4

    :cond_2
    instance-of v8, v4, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Pair;

    if-eqz v8, :cond_7

    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    instance-of v9, v8, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v9, :cond_3

    check-cast v8, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    goto :goto_2

    :cond_3
    move-object v8, v6

    :goto_2
    if-eqz v8, :cond_7

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    move v10, v7

    move v11, v10

    :goto_3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_6

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v13, v11, 0x1

    if-ltz v11, :cond_5

    check-cast v12, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    sget-object v14, Lcom/honeyspace/common/utils/TaskStateChecker;->INSTANCE:Lcom/honeyspace/common/utils/TaskStateChecker;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v15

    invoke-virtual {v15}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v15

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v12

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v12

    move-object/from16 v16, v4

    check-cast v16, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Pair;

    invoke-virtual/range {v16 .. v16}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$Pair;->getTaskIds()[Ljava/lang/Integer;

    move-result-object v16

    aget-object v11, v16, v11

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-virtual {v14, v3, v15, v12, v11}, Lcom/honeyspace/common/utils/TaskStateChecker;->isShowingComponent(Ljava/util/List;Landroid/content/ComponentName;II)Z

    move-result v11

    if-eqz v11, :cond_4

    add-int/lit8 v10, v10, 0x1

    :cond_4
    move v11, v13

    goto :goto_3

    :cond_5
    invoke-static {}, Luh/a;->k0()V

    throw v6

    :cond_6
    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ne v10, v8, :cond_7

    move v7, v5

    :cond_7
    :goto_4
    if-eqz v7, :cond_8

    goto/16 :goto_0

    :cond_8
    sget-object v7, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v7

    if-eqz v7, :cond_b

    iget-object v7, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    if-eqz v7, :cond_a

    invoke-interface {v7, v5}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-virtual {v4}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->getItem()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    instance-of v7, v5, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v7, :cond_9

    move-object v6, v5

    check-cast v6, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    :cond_9
    if-eqz v6, :cond_b

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_b

    goto/16 :goto_0

    :cond_a
    const-string v0, "deviceStatusSource"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_b
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_c
    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->K:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-eq v3, v4, :cond_d

    goto :goto_6

    :cond_d
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v3, v7

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_10

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v8, v3, 0x1

    if-ltz v3, :cond_f

    check-cast v4, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    :goto_6
    move v5, v7

    goto :goto_7

    :cond_e
    move v3, v8

    goto :goto_5

    :cond_f
    invoke-static {}, Luh/a;->k0()V

    throw v6

    :cond_10
    :goto_7
    if-nez v5, :cond_13

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->K:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->U:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_8

    :cond_11
    instance-of v2, v1, Lcom/honeyspace/ui/common/Outcome$Failure;

    if-eqz v2, :cond_12

    check-cast v1, Lcom/honeyspace/ui/common/Outcome$Failure;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/Outcome$Failure;->getE()Ljava/lang/Throwable;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "load recent items failed "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_8

    :cond_12
    instance-of v0, v1, Lcom/honeyspace/ui/common/Outcome$Progress;

    if-nez v0, :cond_13

    instance-of v0, v1, Lcom/honeyspace/ui/common/Outcome$PartialComplete;

    :cond_13
    :goto_8
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
