.class public final Lbj/e;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

.field public final synthetic i:I

.field public final synthetic j:Z


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;IZLkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lbj/e;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    iput p2, p0, Lbj/e;->i:I

    iput-boolean p3, p0, Lbj/e;->j:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    new-instance v0, Lbj/e;

    iget v1, p0, Lbj/e;->i:I

    iget-boolean v2, p0, Lbj/e;->j:Z

    iget-object p0, p0, Lbj/e;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    invoke-direct {v0, p0, v1, v2, p2}, Lbj/e;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;IZLkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lbj/e;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/ui/common/Outcome;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lbj/e;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lbj/e;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lbj/e;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lbj/e;->e:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/ui/common/Outcome;

    instance-of v0, p1, Lcom/honeyspace/ui/common/Outcome$Start;

    sget-object v1, Lmm/n;->a:Lmm/n;

    const/4 v2, 0x1

    iget-object v3, p0, Lbj/e;->h:Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    if-eqz v0, :cond_0

    iget-object p0, v3, Lhb/i0;->l:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_e

    :cond_0
    instance-of v0, p1, Lcom/honeyspace/ui/common/Outcome$Success;

    const/4 v4, 0x0

    const-string v5, " "

    iget v6, p0, Lbj/e;->i:I

    if-eqz v0, :cond_21

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "loadItems success : "

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v3, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->W0:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lbj/c;

    iget-boolean v0, v0, Lbj/c;->a:Z

    if-eqz v0, :cond_1

    iget-boolean v0, v3, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->a1:Z

    if-eqz v0, :cond_1

    const-string p0, "onDrag"

    invoke-static {v3, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v1

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/Outcome$Success;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/Outcome$Success;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-nez p1, :cond_2

    return-object v1

    :cond_2
    iget-boolean p0, p0, Lbj/e;->j:Z

    if-eqz p0, :cond_3

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    const/4 v0, 0x2

    if-ge p0, v0, :cond_3

    invoke-virtual {v3, v2}, Lhb/i0;->I0(Z)V

    return-object v1

    :cond_3
    iget-object p0, v3, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-eq v0, v5, :cond_4

    goto/16 :goto_7

    :cond_4
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v5, v4

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_17

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v8, v5, 0x1

    const/4 v9, 0x0

    if-ltz v5, :cond_16

    check-cast v7, Lcb/n;

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    instance-of v10, v5, Lcb/n;

    if-eqz v10, :cond_5

    move-object v10, v5

    check-cast v10, Lcb/n;

    goto :goto_1

    :cond_5
    move-object v10, v9

    :goto_1
    if-eqz v10, :cond_6

    invoke-virtual {v7}, Lcb/n;->e()I

    move-result v11

    invoke-virtual {v10}, Lcb/n;->e()I

    move-result v10

    if-ne v11, v10, :cond_6

    move v10, v2

    goto :goto_2

    :cond_6
    move v10, v4

    :goto_2
    if-nez v10, :cond_7

    goto/16 :goto_5

    :cond_7
    instance-of v10, v7, Lcb/j;

    if-eqz v10, :cond_d

    instance-of v10, v5, Lcb/j;

    if-nez v10, :cond_8

    goto/16 :goto_5

    :cond_8
    check-cast v7, Lcb/j;

    iget-object v7, v7, Lcb/j;->e:Lcom/honeyspace/sdk/source/entity/AppItem;

    instance-of v10, v7, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v10, :cond_9

    goto :goto_3

    :cond_9
    move-object v7, v9

    :goto_3
    if-eqz v7, :cond_13

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v7

    if-nez v7, :cond_a

    goto :goto_5

    :cond_a
    check-cast v5, Lcb/j;

    iget-object v5, v5, Lcb/j;->e:Lcom/honeyspace/sdk/source/entity/AppItem;

    instance-of v10, v5, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v10, :cond_b

    move-object v9, v5

    :cond_b
    if-eqz v9, :cond_13

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v5

    if-nez v5, :cond_c

    goto :goto_5

    :cond_c
    invoke-static {v7, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_14

    goto :goto_5

    :cond_d
    instance-of v10, v7, Lcb/l;

    if-eqz v10, :cond_14

    instance-of v10, v5, Lcb/l;

    if-nez v10, :cond_e

    goto :goto_5

    :cond_e
    check-cast v7, Lcb/l;

    iget-object v7, v7, Lcb/l;->e:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    instance-of v10, v7, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v10, :cond_f

    goto :goto_4

    :cond_f
    move-object v7, v9

    :goto_4
    if-nez v7, :cond_10

    goto :goto_5

    :cond_10
    check-cast v5, Lcb/l;

    iget-object v5, v5, Lcb/l;->e:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    instance-of v10, v5, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v10, :cond_11

    move-object v9, v5

    :cond_11
    if-nez v9, :cond_12

    goto :goto_5

    :cond_12
    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getData()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getData()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_14

    :cond_13
    :goto_5
    move v5, v4

    goto :goto_6

    :cond_14
    move v5, v2

    :goto_6
    if-nez v5, :cond_15

    :goto_7
    move v0, v4

    goto :goto_8

    :cond_15
    move v5, v8

    goto/16 :goto_0

    :cond_16
    invoke-static {}, Luh/a;->k0()V

    throw v9

    :cond_17
    move v0, v2

    :goto_8
    if-eqz v0, :cond_18

    return-object v1

    :cond_18
    invoke-virtual {p0}, Landroidx/databinding/ObservableArrayList;->clear()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcb/n;

    invoke-virtual {v3}, Lhb/i0;->P0()Z

    move-result v5

    invoke-virtual {v0, v5}, Lcb/n;->h(Z)V

    iget-boolean v5, v3, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->f1:Z

    if-eqz v5, :cond_19

    sget-object v5, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v5

    if-eqz v5, :cond_19

    move v5, v2

    goto :goto_a

    :cond_19
    move v5, v4

    :goto_a
    if-eqz v5, :cond_1b

    invoke-virtual {v0}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    iget-object v7, v3, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->K0:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-interface {v7, v2}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v7

    const-string v8, "item"

    invoke-static {v5, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v8, v5, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v8, :cond_1b

    move-object v8, v5

    check-cast v8, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    const/4 v9, 0x3

    if-ne v8, v9, :cond_1b

    if-eqz v7, :cond_1a

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    sget-object v7, Lcom/honeyspace/sdk/source/entity/IconState;->DISABLED:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v5, v7}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_b

    :cond_1a
    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v5

    sget-object v7, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v5, v7}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_1b
    :goto_b
    invoke-virtual {p0, v0}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_1c
    iget-object p1, v3, Lhb/i0;->l:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v3, v4}, Lhb/i0;->Y0(Z)V

    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "load folder items success : id="

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " size="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1d
    :goto_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcb/n;

    invoke-virtual {v0}, Lcb/n;->e()I

    move-result v5

    if-le v5, v4, :cond_1d

    invoke-virtual {v0}, Lcb/n;->e()I

    move-result v4

    goto :goto_c

    :cond_1e
    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    if-le v4, p1, :cond_1f

    const-string p1, "checkAndUpdateEmptyItem: remove empty cell"

    invoke-static {v3, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v3, v2, v2}, Lhb/i0;->j1(ZZ)V

    :cond_1f
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_20
    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_23

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcb/n;

    invoke-virtual {p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v0, :cond_20

    invoke-virtual {p1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_20

    const-string v0, ""

    iget-object v2, v3, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->x0:Laj/n;

    invoke-virtual {v2, p1, v0}, Laj/n;->c(Lcb/n;Ljava/lang/String;)V

    goto :goto_d

    :cond_21
    instance-of p0, p1, Lcom/honeyspace/ui/common/Outcome$Failure;

    if-eqz p0, :cond_22

    iget-object p0, v3, Lhb/i0;->l:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    check-cast p1, Lcom/honeyspace/ui/common/Outcome$Failure;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/Outcome$Failure;->getE()Ljava/lang/Throwable;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "load folder items failed : id="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_e

    :cond_22
    instance-of p0, p1, Lcom/honeyspace/ui/common/Outcome$Progress;

    if-nez p0, :cond_23

    instance-of p0, p1, Lcom/honeyspace/ui/common/Outcome$PartialComplete;

    :cond_23
    :goto_e
    return-object v1
.end method
