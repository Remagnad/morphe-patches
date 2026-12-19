.class public final Lof/h1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lof/h1;->e:I

    iput-object p2, p0, Lof/h1;->h:Ljava/lang/Object;

    iput-object p3, p0, Lof/h1;->i:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method

.method public constructor <init>(Lof/b5;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lof/h1;->e:I

    .line 2
    iput-object p1, p0, Lof/h1;->i:Ljava/lang/Object;

    iput-object p2, p0, Lof/h1;->h:Ljava/lang/Object;

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    sget-object v1, Lmm/n;->a:Lmm/n;

    iget v2, v0, Lof/h1;->e:I

    const/4 v3, 0x1

    iget-object v4, v0, Lof/h1;->i:Ljava/lang/Object;

    iget-object v0, v0, Lof/h1;->h:Ljava/lang/Object;

    const/4 v5, 0x0

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_8

    :pswitch_0
    move-object/from16 v2, p1

    check-cast v2, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    check-cast v0, Lkf/m;

    iget-object v6, v0, Lkf/m;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v7

    invoke-virtual {v6, v7}, Lcom/honeyspace/ui/common/FastRecyclerView;->setMultiSelectMode(Z)V

    check-cast v4, Lof/b5;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "setMultiSelectMode() visibility: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v2

    iget-object v0, v0, Lkf/m;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    if-eqz v2, :cond_0

    invoke-virtual {v0, v5}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateCellLayoutAlphaInSelectMode(Z)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateCellLayoutAlphaInSelectMode(Z)V

    :goto_0
    return-object v1

    :pswitch_1
    move-object/from16 v2, p1

    check-cast v2, Landroid/graphics/Point;

    check-cast v4, Lof/b5;

    invoke-virtual {v4}, Lof/b5;->k()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v6

    iget-object v6, v6, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->g1:Landroidx/databinding/ObservableInt;

    invoke-virtual {v6}, Landroidx/databinding/ObservableInt;->get()I

    move-result v6

    if-lez v6, :cond_1

    move v6, v3

    goto :goto_1

    :cond_1
    move v6, v5

    :goto_1
    invoke-virtual {v4}, Lof/b5;->k()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v7

    iget-object v7, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->P1:Lpf/s1;

    invoke-virtual {v7}, Lpf/s1;->invoke()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-nez v7, :cond_2

    if-eqz v6, :cond_d

    :cond_2
    invoke-virtual {v4}, Lof/b5;->k()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v7

    iget-object v7, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->P1:Lpf/s1;

    invoke-virtual {v7}, Lpf/s1;->invoke()Ljava/lang/Object;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "isInGrid : "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, "  isAnimationInProgress : "

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v4}, Lof/b5;->k()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v6

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v7, v6, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    const/4 v8, 0x0

    const/4 v9, 0x2

    if-eqz v7, :cond_4

    iget-object v10, v7, Llf/s;->p:Lcom/honeyspace/sdk/source/entity/IconStyle;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v10

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "updateLayoutStyle for grid, "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v7, v11}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object v2, v7, Llf/s;->l:Landroid/graphics/Point;

    invoke-virtual {v7}, Llf/s;->a()Llf/b;

    move-result-object v11

    iget-object v12, v7, Llf/s;->n:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v12, v11}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v7}, Llf/s;->b()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v11

    iput-object v11, v7, Llf/s;->p:Lcom/honeyspace/sdk/source/entity/IconStyle;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v11

    if-eq v10, v11, :cond_3

    invoke-virtual {v6}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u0()V

    :cond_3
    iget-object v10, v7, Llf/s;->p:Lcom/honeyspace/sdk/source/entity/IconStyle;

    iget-object v11, v6, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->q:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v11}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v11

    invoke-interface {v11}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getIconView()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v11

    invoke-interface {v11}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;

    invoke-static {v10, v11, v5, v9, v8}, Lcom/honeyspace/sdk/source/entity/IconStyle;->applyHomeUpSetting$default(Lcom/honeyspace/sdk/source/entity/IconStyle;Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;ZILjava/lang/Object;)V

    iget-object v10, v7, Llf/s;->p:Lcom/honeyspace/sdk/source/entity/IconStyle;

    invoke-virtual {v6, v10}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->J0(Lcom/honeyspace/sdk/source/entity/IconStyle;)V

    iget-object v7, v7, Llf/s;->m:Llf/r;

    invoke-virtual {v7}, Llf/r;->R()Landroid/graphics/Point;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->K0(Landroid/graphics/Point;)V

    :cond_4
    invoke-virtual {v6, v2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I0(Landroid/graphics/Point;)V

    iget-object v2, v6, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->x1:Lum/c;

    if-eqz v2, :cond_10

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v6}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->clearPages()V

    :cond_5
    invoke-virtual {v4}, Lof/b5;->k()Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v2

    new-instance v6, Lof/k3;

    invoke-direct {v6, v4}, Lof/k3;-><init>(Lof/b5;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j:Lmf/b;

    move-object v7, v0

    check-cast v7, Ljf/q;

    invoke-virtual {v7}, Ljf/q;->n()Landroid/util/SparseIntArray;

    move-result-object v10

    iget-object v11, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->E1:Lpf/a;

    const-string v12, "gridUpdater"

    if-eqz v11, :cond_f

    iget-object v11, v11, Lpf/a;->i:Landroid/util/SparseIntArray;

    :try_start_0
    sget-object v13, Lcom/honeyspace/common/utils/SparseArrayExtension;->INSTANCE:Lcom/honeyspace/common/utils/SparseArrayExtension;

    invoke-virtual {v13, v10}, Lcom/honeyspace/common/utils/SparseArrayExtension;->getValueArray(Landroid/util/SparseIntArray;)Ljava/util/ArrayList;

    move-result-object v13

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_8

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    move-object/from16 v16, v15

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->intValue()I

    move-result v8

    invoke-virtual {v11, v8}, Landroid/util/SparseIntArray;->indexOfValue(I)I

    move-result v8

    if-ltz v8, :cond_6

    move v8, v3

    goto :goto_3

    :cond_6
    move v8, v5

    :goto_3
    if-nez v8, :cond_7

    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    const/4 v8, 0x0

    goto :goto_2

    :cond_8
    new-instance v8, Le0/g;

    const/16 v11, 0xa

    invoke-direct {v8, v11, v10}, Le0/g;-><init>(ILjava/lang/Object;)V

    invoke-static {v14, v8}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/util/SparseIntArray;->indexOfValue(I)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v11

    const-string v13, "delete by home grid"

    move-object v14, v0

    check-cast v14, Ljf/q;

    invoke-virtual {v14, v11, v13}, Ljf/q;->j(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception v0

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "exception while deleting temporary pages : "

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_9
    iget-object v0, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->E1:Lpf/a;

    if-nez v0, :cond_a

    const-string v0, "gridUpdater || _gridStyle. data is not initialized."

    invoke-static {v2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_6

    :cond_a
    if-eqz v0, :cond_e

    iget-object v8, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v8}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v8, Landroid/graphics/Point;

    iget-object v10, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e:Landroid/content/Context;

    invoke-virtual {v0, v10, v8, v3}, Lpf/a;->d(Landroid/content/Context;Landroid/graphics/Point;Z)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v7}, Ljf/q;->n()Landroid/util/SparseIntArray;

    move-result-object v7

    invoke-virtual {v7}, Landroid/util/SparseIntArray;->size()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Lof/k3;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    iget-object v8, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    if-eqz v7, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v10, v7

    check-cast v10, Llf/i0;

    invoke-virtual {v8, v10}, Ljava/util/AbstractCollection;->contains(Ljava/lang/Object;)Z

    move-result v8

    xor-int/2addr v8, v3

    if-eqz v8, :cond_b

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_c
    invoke-virtual {v8, v6}, Landroidx/databinding/ObservableArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v0, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f1:Landroidx/databinding/ObservableInt;

    invoke-virtual {v0, v9}, Landroidx/databinding/ObservableInt;->set(I)V

    invoke-virtual {v0, v5}, Landroidx/databinding/ObservableInt;->set(I)V

    :goto_6
    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    new-instance v13, Lof/l3;

    const/4 v2, 0x0

    invoke-direct {v13, v4, v2}, Lof/l3;-><init>(Lof/b5;Lkotlin/coroutines/Continuation;)V

    const/4 v14, 0x3

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_d
    return-object v1

    :cond_e
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v1, 0x0

    throw v1

    :cond_f
    move-object v1, v8

    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_10
    move-object v1, v8

    const-string v0, "whiteBgColorUpdater"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :pswitch_2
    move-object/from16 v1, p1

    check-cast v1, Landroid/view/View;

    const-string v2, "it"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v2, v1, Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz v2, :cond_11

    check-cast v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    check-cast v4, Landroid/graphics/PointF;

    sget v2, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;->r:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    iget v1, v4, Landroid/graphics/PointF;->x:F

    float-to-int v1, v1

    iget v2, v4, Landroid/graphics/PointF;->y:F

    float-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_7

    :cond_11
    move v3, v5

    :goto_7
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :goto_8
    move-object/from16 v2, p1

    check-cast v2, Lhn/a;

    const-string v3, "$receiver"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljn/r;

    iget-object v0, v0, Ljn/r;->c:Ljava/lang/Object;

    check-cast v0, [Ljava/lang/Enum;

    array-length v3, v0

    move v6, v5

    :goto_9
    if-ge v6, v3, :cond_12

    aget-object v7, v0, v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move-object v9, v4

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v9, 0x2e

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lhn/l;->d:Lhn/l;

    new-array v10, v5, [Lhn/g;

    invoke-static {v8, v9, v10}, Lzn/a;->g(Ljava/lang/String;Lhn/k;[Lhn/g;)Lhn/h;

    move-result-object v8

    invoke-virtual {v7}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7, v8}, Lhn/a;->a(Lhn/a;Ljava/lang/String;Lhn/g;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_9

    :cond_12
    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
