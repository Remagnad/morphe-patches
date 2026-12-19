.class public final Lkf/n;
.super Lkf/m;
.source "SourceFile"

# interfaces
.implements Lnf/a;


# static fields
.field public static final s:Landroidx/databinding/ViewDataBinding$IncludedLayouts;


# instance fields
.field public final p:Lcom/google/android/material/datepicker/s;

.field public final q:Lcom/google/android/material/datepicker/s;

.field public r:J


# direct methods
.method public static constructor <clinit>()V
    .locals 6

    new-instance v0, Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;-><init>(I)V

    sput-object v0, Lkf/n;->s:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const-string v1, "page_indicator"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [I

    const/4 v4, 0x0

    const/4 v5, 0x5

    aput v5, v3, v4

    new-array v2, v2, [I

    sget v5, Lcom/honeyspace/ui/common/R$layout;->page_indicator:I

    aput v5, v2, v4

    invoke-virtual {v0, v4, v1, v3, v2}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;->setIncludes(I[Ljava/lang/String;[I[I)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 13

    sget-object v0, Lkf/n;->s:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const/4 v1, 0x6

    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v0, v2}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x3

    aget-object v1, v0, v1

    move-object v6, v1

    check-cast v6, Landroid/widget/ImageView;

    const/4 v1, 0x2

    aget-object v3, v0, v1

    move-object v7, v3

    check-cast v7, Landroid/widget/FrameLayout;

    const/4 v3, 0x4

    aget-object v3, v0, v3

    move-object v8, v3

    check-cast v8, Landroid/view/View;

    const/4 v12, 0x1

    aget-object v3, v0, v12

    move-object v9, v3

    check-cast v9, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    const/4 v3, 0x5

    aget-object v3, v0, v3

    move-object v10, v3

    check-cast v10, Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    const/4 v3, 0x0

    aget-object v0, v0, v3

    move-object v11, v0

    check-cast v11, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v3 .. v11}, Lkf/m;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/FrameLayout;Landroid/view/View;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;)V

    const-wide/16 v3, -0x1

    iput-wide v3, p0, Lkf/n;->r:J

    iget-object p1, p0, Lkf/m;->e:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lkf/m;->h:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lkf/m;->i:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lkf/m;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lkf/m;->k:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-virtual {p0, p1}, Landroidx/databinding/ViewDataBinding;->setContainedBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object p1, p0, Lkf/m;->l:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    new-instance p1, Lcom/google/android/material/datepicker/s;

    const/4 p2, 0x7

    invoke-direct {p1, v12, p2, p0}, Lcom/google/android/material/datepicker/s;-><init>(IILjava/lang/Object;)V

    iput-object p1, p0, Lkf/n;->p:Lcom/google/android/material/datepicker/s;

    new-instance p1, Lcom/google/android/material/datepicker/s;

    invoke-direct {p1, v1, p2, p0}, Lcom/google/android/material/datepicker/s;-><init>(IILjava/lang/Object;)V

    iput-object p1, p0, Lkf/n;->q:Lcom/google/android/material/datepicker/s;

    invoke-virtual {p0}, Lkf/n;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final _internalCallbackOnClick(ILandroid/view/View;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_2

    const/4 p2, 0x2

    if-eq p1, p2, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lkf/m;->n:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    if-eqz p0, :cond_1

    move v0, v1

    :cond_1
    if-eqz v0, :cond_5

    iget p1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->v:I

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->e(I)V

    goto :goto_0

    :cond_2
    iget-object p0, p0, Lkf/m;->n:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    if-eqz p0, :cond_3

    move v0, v1

    :cond_3
    if-eqz v0, :cond_5

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "view"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getDefaultRank()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->t:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-eq p1, v1, :cond_4

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->e:Landroid/content/Context;

    const v1, 0x7f1302b3

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    :cond_4
    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->e(I)V

    :cond_5
    :goto_0
    return-void
.end method

.method public final c(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V
    .locals 4

    iput-object p1, p0, Lkf/m;->m:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lkf/n;->r:J

    const-wide/32 v2, 0x8000

    or-long/2addr v0, v2

    iput-wide v0, p0, Lkf/n;->r:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x41

    invoke-virtual {p0, p1}, Landroidx/databinding/BaseObservable;->notifyPropertyChanged(I)V

    invoke-super {p0}, Landroidx/databinding/ViewDataBinding;->requestRebind()V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final d(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;)V
    .locals 4

    iput-object p1, p0, Lkf/m;->n:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lkf/n;->r:J

    const-wide/16 v2, 0x2000

    or-long/2addr v0, v2

    iput-wide v0, p0, Lkf/n;->r:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x48

    invoke-virtual {p0, p1}, Landroidx/databinding/BaseObservable;->notifyPropertyChanged(I)V

    invoke-super {p0}, Landroidx/databinding/ViewDataBinding;->requestRebind()V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final executeBindings()V
    .locals 70

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lkf/n;->r:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lkf/n;->r:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lkf/m;->n:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    iget-object v6, v1, Lkf/m;->m:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    const-wide/32 v7, 0x12444

    and-long/2addr v7, v2

    cmp-long v7, v7, v4

    const-wide/32 v10, 0x12004

    const-wide/32 v12, 0x12040

    const-wide/32 v14, 0x12000

    const/16 v16, 0x0

    const/4 v8, 0x0

    if-eqz v7, :cond_8

    and-long v19, v2, v10

    cmp-long v7, v19, v4

    if-eqz v7, :cond_1

    if-eqz v0, :cond_0

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->s:Landroidx/lifecycle/MutableLiveData;

    goto :goto_0

    :cond_0
    move-object/from16 v7, v16

    :goto_0
    const/4 v9, 0x2

    invoke-virtual {v1, v9, v7}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v7, :cond_1

    invoke-virtual {v7}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object/from16 v7, v16

    :goto_1
    and-long v20, v2, v12

    cmp-long v9, v20, v4

    if-eqz v9, :cond_4

    if-eqz v0, :cond_2

    iget-object v9, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->o:Landroidx/lifecycle/MutableLiveData;

    goto :goto_2

    :cond_2
    move-object/from16 v9, v16

    :goto_2
    const/4 v10, 0x6

    invoke-virtual {v1, v10, v9}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v9, :cond_3

    invoke-virtual {v9}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Float;

    goto :goto_3

    :cond_3
    move-object/from16 v9, v16

    :goto_3
    invoke-static {v9}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v9

    goto :goto_4

    :cond_4
    const/4 v9, 0x0

    :goto_4
    and-long v10, v2, v14

    cmp-long v10, v10, v4

    if-eqz v10, :cond_5

    if-eqz v0, :cond_5

    iget v10, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->m:I

    goto :goto_5

    :cond_5
    move v10, v8

    :goto_5
    const-wide/32 v17, 0x12400

    and-long v22, v2, v17

    cmp-long v11, v22, v4

    if-eqz v11, :cond_9

    if-eqz v0, :cond_6

    iget-object v11, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->q:Landroidx/lifecycle/MutableLiveData;

    goto :goto_6

    :cond_6
    move-object/from16 v11, v16

    :goto_6
    const/16 v14, 0xa

    invoke-virtual {v1, v14, v11}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v11, :cond_7

    invoke-virtual {v11}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Float;

    goto :goto_7

    :cond_7
    move-object/from16 v11, v16

    :goto_7
    invoke-static {v11}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v11

    goto :goto_8

    :cond_8
    move v10, v8

    move-object/from16 v7, v16

    const/4 v9, 0x0

    :cond_9
    const/4 v11, 0x0

    :goto_8
    const-wide/32 v14, 0x19b3b

    and-long/2addr v14, v2

    cmp-long v14, v14, v4

    const/4 v15, 0x4

    const-wide/32 v26, 0x19000

    const-wide/32 v28, 0x18800

    const-wide/32 v30, 0x18100

    const-wide/32 v32, 0x18200

    const-wide/32 v34, 0x18030

    const-wide/32 v36, 0x18020

    const-wide/32 v38, 0x18008

    const-wide/32 v40, 0x18002

    const-wide/32 v42, 0x18001

    if-eqz v14, :cond_27

    and-long v13, v2, v42

    cmp-long v13, v13, v4

    if-eqz v13, :cond_c

    if-eqz v6, :cond_a

    iget-object v13, v6, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->u0:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_9

    :cond_a
    move-object/from16 v13, v16

    :goto_9
    invoke-static {v1, v8, v13}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v13, :cond_b

    invoke-interface {v13}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Float;

    goto :goto_a

    :cond_b
    move-object/from16 v13, v16

    :goto_a
    invoke-static {v13}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v13

    goto :goto_b

    :cond_c
    const/4 v13, 0x0

    :goto_b
    and-long v44, v2, v40

    cmp-long v14, v44, v4

    if-eqz v14, :cond_f

    if-eqz v6, :cond_d

    iget-object v14, v6, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->K0:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_c

    :cond_d
    move-object/from16 v14, v16

    :goto_c
    const/4 v8, 0x1

    invoke-static {v1, v8, v14}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v14, :cond_e

    invoke-interface {v14}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    goto :goto_d

    :cond_e
    move-object/from16 v8, v16

    :goto_d
    invoke-static {v8}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v8

    goto :goto_e

    :cond_f
    const/4 v8, 0x0

    :goto_e
    and-long v45, v2, v38

    cmp-long v14, v45, v4

    if-eqz v14, :cond_12

    if-eqz v6, :cond_10

    iget-object v14, v6, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->s0:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_f

    :cond_10
    move-object/from16 v14, v16

    :goto_f
    const/4 v12, 0x3

    invoke-static {v1, v12, v14}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v14, :cond_11

    invoke-interface {v14}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Float;

    goto :goto_10

    :cond_11
    move-object/from16 v12, v16

    :goto_10
    invoke-static {v12}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v12

    goto :goto_11

    :cond_12
    const/4 v12, 0x0

    :goto_11
    and-long v46, v2, v34

    cmp-long v14, v46, v4

    if-eqz v14, :cond_19

    if-eqz v6, :cond_13

    invoke-virtual {v6}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->W()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v14

    iget-object v4, v6, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    goto :goto_12

    :cond_13
    move-object/from16 v4, v16

    move-object v14, v4

    :goto_12
    const/4 v5, 0x5

    invoke-static {v1, v5, v14}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v14, :cond_14

    invoke-interface {v14}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Llf/r;

    goto :goto_13

    :cond_14
    move-object/from16 v5, v16

    :goto_13
    if-eqz v4, :cond_15

    iget-object v4, v4, Llf/s;->o:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_14

    :cond_15
    move-object/from16 v4, v16

    :goto_14
    invoke-static {v1, v15, v4}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v5, :cond_16

    invoke-virtual {v5}, Llf/r;->g()I

    move-result v14

    invoke-virtual {v5}, Llf/r;->h()I

    move-result v48

    invoke-virtual {v5}, Llf/r;->f()I

    move-result v49

    invoke-virtual {v5}, Llf/r;->i()I

    move-result v50

    goto :goto_15

    :cond_16
    const/4 v14, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    :goto_15
    if-eqz v4, :cond_17

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Llf/b;

    goto :goto_16

    :cond_17
    move-object/from16 v4, v16

    :goto_16
    if-eqz v4, :cond_18

    invoke-virtual {v4}, Llf/b;->e()I

    move-result v51

    invoke-virtual {v4}, Llf/b;->c()I

    move-result v52

    invoke-virtual {v4}, Llf/b;->f()I

    move-result v53

    invoke-virtual {v4}, Llf/b;->d()I

    move-result v4

    goto :goto_17

    :cond_18
    const/4 v4, 0x0

    const/16 v51, 0x0

    const/16 v52, 0x0

    const/16 v53, 0x0

    :goto_17
    add-int v48, v48, v51

    add-int v49, v49, v52

    add-int v50, v50, v53

    add-int/2addr v14, v4

    and-long v51, v2, v36

    const-wide/16 v46, 0x0

    cmp-long v4, v51, v46

    if-eqz v4, :cond_1a

    if-eqz v5, :cond_1a

    invoke-virtual {v5}, Llf/r;->S()I

    move-result v4

    invoke-virtual {v5}, Llf/r;->C()I

    move-result v44

    iget-object v15, v5, Llf/r;->D:Lmm/j;

    invoke-virtual {v15}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    move-result v15

    move/from16 v52, v4

    iget-object v4, v5, Llf/r;->f:Lmm/j;

    invoke-virtual {v4}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-virtual {v5}, Llf/r;->b()I

    move-result v53

    move/from16 v54, v4

    iget-object v4, v5, Llf/r;->k0:Lmm/j;

    invoke-virtual {v4}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-virtual {v5}, Llf/r;->a()I

    move-result v5

    goto :goto_18

    :cond_19
    const/4 v14, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    :cond_1a
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v15, 0x0

    const/16 v44, 0x0

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    :goto_18
    and-long v55, v2, v30

    const-wide/16 v46, 0x0

    cmp-long v55, v55, v46

    if-eqz v55, :cond_1d

    if-eqz v6, :cond_1b

    move/from16 v55, v4

    iget-object v4, v6, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->G0:Landroidx/lifecycle/MutableLiveData;

    move/from16 v56, v5

    goto :goto_19

    :cond_1b
    move/from16 v55, v4

    move/from16 v56, v5

    move-object/from16 v4, v16

    :goto_19
    const/16 v5, 0x8

    invoke-virtual {v1, v5, v4}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v4, :cond_1c

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    goto :goto_1a

    :cond_1c
    move-object/from16 v4, v16

    :goto_1a
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v4

    goto :goto_1b

    :cond_1d
    move/from16 v55, v4

    move/from16 v56, v5

    const/4 v4, 0x0

    :goto_1b
    and-long v57, v2, v32

    const-wide/16 v46, 0x0

    cmp-long v5, v57, v46

    if-eqz v5, :cond_20

    if-eqz v6, :cond_1e

    iget-object v5, v6, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I0:Lkotlinx/coroutines/flow/MutableStateFlow;

    move/from16 v57, v4

    goto :goto_1c

    :cond_1e
    move/from16 v57, v4

    move-object/from16 v5, v16

    :goto_1c
    const/16 v4, 0x9

    invoke-static {v1, v4, v5}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v5, :cond_1f

    invoke-interface {v5}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    goto :goto_1d

    :cond_1f
    move-object/from16 v4, v16

    :goto_1d
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v4

    goto :goto_1e

    :cond_20
    move/from16 v57, v4

    const/4 v4, 0x0

    :goto_1e
    and-long v58, v2, v28

    const-wide/16 v46, 0x0

    cmp-long v5, v58, v46

    if-eqz v5, :cond_23

    if-eqz v6, :cond_21

    iget-object v5, v6, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o0:Lkotlinx/coroutines/flow/MutableStateFlow;

    move/from16 v58, v4

    goto :goto_1f

    :cond_21
    move/from16 v58, v4

    move-object/from16 v5, v16

    :goto_1f
    const/16 v4, 0xb

    invoke-static {v1, v4, v5}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v5, :cond_22

    invoke-interface {v5}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    goto :goto_20

    :cond_22
    move-object/from16 v4, v16

    :goto_20
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v4

    goto :goto_21

    :cond_23
    move/from16 v58, v4

    const/4 v4, 0x0

    :goto_21
    and-long v59, v2, v26

    const-wide/16 v46, 0x0

    cmp-long v5, v59, v46

    if-eqz v5, :cond_26

    if-eqz v6, :cond_24

    iget-object v5, v6, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->B0:Lkotlinx/coroutines/flow/MutableStateFlow;

    move/from16 v59, v4

    goto :goto_22

    :cond_24
    move/from16 v59, v4

    move-object/from16 v5, v16

    :goto_22
    const/16 v4, 0xc

    invoke-static {v1, v4, v5}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v5, :cond_25

    invoke-interface {v5}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v16, v4

    check-cast v16, Ljava/lang/Float;

    :cond_25
    invoke-static/range {v16 .. v16}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v4

    move/from16 v19, v4

    goto :goto_23

    :cond_26
    move/from16 v59, v4

    const/16 v19, 0x0

    :goto_23
    move-object/from16 v16, v6

    move v6, v8

    move/from16 v65, v12

    move/from16 v68, v13

    move/from16 v62, v14

    move/from16 v69, v19

    move/from16 v13, v44

    move/from16 v61, v48

    move/from16 v64, v49

    move/from16 v63, v50

    move/from16 v14, v52

    move/from16 v5, v53

    move/from16 v4, v54

    move/from16 v12, v55

    move/from16 v8, v56

    move/from16 v67, v57

    move/from16 v66, v59

    const-wide/32 v24, 0x12040

    move/from16 v19, v11

    move/from16 v11, v58

    goto :goto_24

    :cond_27
    move-object/from16 v16, v6

    move/from16 v19, v11

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-wide/32 v24, 0x12040

    const/16 v61, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x0

    const/16 v64, 0x0

    const/16 v65, 0x0

    const/16 v66, 0x0

    const/16 v67, 0x0

    const/16 v68, 0x0

    const/16 v69, 0x0

    :goto_24
    and-long v24, v2, v24

    const-wide/16 v46, 0x0

    cmp-long v24, v24, v46

    if-eqz v24, :cond_28

    move-object/from16 v24, v0

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    move/from16 v25, v10

    const/16 v10, 0xb

    if-lt v0, v10, :cond_29

    iget-object v0, v1, Lkf/m;->e:Landroid/widget/ImageView;

    invoke-virtual {v0, v9}, Landroid/view/View;->setAlpha(F)V

    goto :goto_25

    :cond_28
    move-object/from16 v24, v0

    move/from16 v25, v10

    :cond_29
    :goto_25
    const-wide/32 v9, 0x12004

    and-long/2addr v9, v2

    cmp-long v0, v9, v46

    if-eqz v0, :cond_2a

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    const/4 v9, 0x4

    if-lt v0, v9, :cond_2a

    iget-object v0, v1, Lkf/m;->e:Landroid/widget/ImageView;

    invoke-virtual {v0, v7}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_2a
    const-wide/32 v9, 0x10000

    and-long/2addr v9, v2

    cmp-long v0, v9, v46

    if-eqz v0, :cond_2b

    iget-object v0, v1, Lkf/m;->e:Landroid/widget/ImageView;

    iget-object v7, v1, Lkf/n;->p:Lcom/google/android/material/datepicker/s;

    invoke-virtual {v0, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v1, Lkf/m;->i:Landroid/view/View;

    iget-object v7, v1, Lkf/n;->q:Lcom/google/android/material/datepicker/s;

    invoke-virtual {v0, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2b
    and-long v9, v2, v36

    cmp-long v0, v9, v46

    if-eqz v0, :cond_2c

    iget-object v0, v1, Lkf/m;->e:Landroid/widget/ImageView;

    invoke-static {v0, v8}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutSize(Landroid/view/View;I)V

    iget-object v0, v1, Lkf/m;->h:Landroid/widget/FrameLayout;

    invoke-static {v0, v15}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginTop(Landroid/view/View;I)V

    iget-object v0, v1, Lkf/m;->h:Landroid/widget/FrameLayout;

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginLeft(Landroid/view/View;I)V

    iget-object v0, v1, Lkf/m;->h:Landroid/widget/FrameLayout;

    invoke-static {v0, v8}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutHeight(Landroid/view/View;I)V

    iget-object v0, v1, Lkf/m;->h:Landroid/widget/FrameLayout;

    invoke-static {v0, v5}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutWidth(Landroid/view/View;I)V

    iget-object v0, v1, Lkf/m;->i:Landroid/view/View;

    invoke-static {v0, v8}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutSize(Landroid/view/View;I)V

    iget-object v0, v1, Lkf/m;->k:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginLeft(Landroid/view/View;I)V

    iget-object v0, v1, Lkf/m;->k:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v12}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginBottom(Landroid/view/View;I)V

    iget-object v0, v1, Lkf/m;->k:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    const-string v4, "view"

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput v13, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, v1, Lkf/m;->l:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;

    int-to-float v4, v14

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingBottom(Landroid/view/View;F)V

    :cond_2c
    and-long v4, v2, v32

    const-wide/16 v7, 0x0

    cmp-long v0, v4, v7

    if-eqz v0, :cond_2d

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    const/16 v4, 0xb

    if-lt v0, v4, :cond_2d

    iget-object v0, v1, Lkf/m;->h:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v11}, Landroid/view/View;->setAlpha(F)V

    :cond_2d
    and-long v4, v2, v40

    cmp-long v0, v4, v7

    if-eqz v0, :cond_2e

    iget-object v0, v1, Lkf/m;->h:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_2e
    const-wide/32 v4, 0x12000

    and-long/2addr v4, v2

    cmp-long v0, v4, v7

    if-eqz v0, :cond_2f

    iget-object v0, v1, Lkf/m;->i:Landroid/view/View;

    move/from16 v10, v25

    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Lkf/m;->k:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    move-object/from16 v4, v24

    invoke-virtual {v0, v4}, Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;->setVm(Lcom/honeyspace/ui/common/FastRecyclerViewModel;)V

    :cond_2f
    const-wide/32 v4, 0x12400

    and-long/2addr v4, v2

    cmp-long v0, v4, v7

    if-eqz v0, :cond_30

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    const/16 v4, 0xb

    if-lt v0, v4, :cond_30

    iget-object v0, v1, Lkf/m;->i:Landroid/view/View;

    move/from16 v11, v19

    invoke-virtual {v0, v11}, Landroid/view/View;->setAlpha(F)V

    :cond_30
    and-long v4, v2, v34

    cmp-long v0, v4, v7

    if-eqz v0, :cond_31

    iget-object v0, v1, Lkf/m;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    move/from16 v14, v62

    int-to-float v4, v14

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingLeft(Landroid/view/View;F)V

    iget-object v0, v1, Lkf/m;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    move/from16 v4, v63

    int-to-float v4, v4

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    iget-object v0, v1, Lkf/m;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    move/from16 v4, v61

    int-to-float v4, v4

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingRight(Landroid/view/View;F)V

    iget-object v0, v1, Lkf/m;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    move/from16 v4, v64

    int-to-float v4, v4

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingBottom(Landroid/view/View;F)V

    :cond_31
    and-long v4, v2, v38

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-eqz v0, :cond_32

    iget-object v0, v1, Lkf/m;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    const-string v4, "view"

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move/from16 v12, v65

    invoke-virtual {v0, v12}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateViewByChildLayoutScaleChanged(F)V

    :cond_32
    const-wide/32 v4, 0x18000

    and-long/2addr v4, v2

    cmp-long v0, v4, v6

    if-eqz v0, :cond_33

    iget-object v0, v1, Lkf/m;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    move-object/from16 v4, v16

    invoke-virtual {v0, v4}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;->setViewModel(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    :cond_33
    and-long v4, v2, v28

    cmp-long v0, v4, v6

    if-eqz v0, :cond_34

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    const/16 v4, 0xb

    if-lt v0, v4, :cond_34

    iget-object v0, v1, Lkf/m;->k:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    move/from16 v4, v66

    invoke-virtual {v0, v4}, Landroid/view/View;->setTranslationY(F)V

    :cond_34
    and-long v4, v2, v30

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-eqz v0, :cond_35

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    const/16 v4, 0xb

    if-lt v0, v4, :cond_36

    iget-object v0, v1, Lkf/m;->l:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;

    move/from16 v5, v67

    invoke-virtual {v0, v5}, Landroid/view/View;->setAlpha(F)V

    goto :goto_26

    :cond_35
    const/16 v4, 0xb

    :cond_36
    :goto_26
    and-long v8, v2, v42

    cmp-long v0, v8, v6

    if-eqz v0, :cond_37

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    if-lt v0, v4, :cond_37

    iget-object v0, v1, Lkf/m;->l:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;

    move/from16 v13, v68

    invoke-virtual {v0, v13}, Landroid/view/View;->setScaleX(F)V

    iget-object v0, v1, Lkf/m;->l:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;

    invoke-virtual {v0, v13}, Landroid/view/View;->setScaleY(F)V

    :cond_37
    and-long v2, v2, v26

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_38

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    const/16 v2, 0xb

    if-lt v0, v2, :cond_38

    iget-object v0, v1, Lkf/m;->l:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceContainer;

    move/from16 v2, v69

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationY(F)V

    :cond_38
    iget-object v0, v1, Lkf/m;->k:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final hasPendingBindings()Z
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lkf/n;->r:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    monitor-exit p0

    return v1

    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Lkf/m;->k:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->hasPendingBindings()Z

    move-result p0

    if-eqz p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final invalidateAll()V
    .locals 2

    monitor-enter p0

    const-wide/32 v0, 0x10000

    :try_start_0
    iput-wide v0, p0, Lkf/n;->r:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lkf/m;->k:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->invalidateAll()V

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->requestRebind()V

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final onFieldChange(ILjava/lang/Object;I)Z
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    return v1

    :pswitch_0
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_0

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lkf/n;->r:J

    const-wide/16 v1, 0x1000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/n;->r:J

    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_0
    move v0, v1

    :goto_0
    return v0

    :pswitch_1
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_1

    monitor-enter p0

    :try_start_1
    iget-wide p1, p0, Lkf/n;->r:J

    const-wide/16 v1, 0x800

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/n;->r:J

    monitor-exit p0

    goto :goto_1

    :catchall_1
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p1

    :cond_1
    move v0, v1

    :goto_1
    return v0

    :pswitch_2
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_2

    monitor-enter p0

    :try_start_2
    iget-wide p1, p0, Lkf/n;->r:J

    const-wide/16 v1, 0x400

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/n;->r:J

    monitor-exit p0

    goto :goto_2

    :catchall_2
    move-exception p1

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    throw p1

    :cond_2
    move v0, v1

    :goto_2
    return v0

    :pswitch_3
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_3

    monitor-enter p0

    :try_start_3
    iget-wide p1, p0, Lkf/n;->r:J

    const-wide/16 v1, 0x200

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/n;->r:J

    monitor-exit p0

    goto :goto_3

    :catchall_3
    move-exception p1

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    throw p1

    :cond_3
    move v0, v1

    :goto_3
    return v0

    :pswitch_4
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_4

    monitor-enter p0

    :try_start_4
    iget-wide p1, p0, Lkf/n;->r:J

    const-wide/16 v1, 0x100

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/n;->r:J

    monitor-exit p0

    goto :goto_4

    :catchall_4
    move-exception p1

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    throw p1

    :cond_4
    move v0, v1

    :goto_4
    return v0

    :pswitch_5
    check-cast p2, Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    if-nez p3, :cond_5

    monitor-enter p0

    :try_start_5
    iget-wide p1, p0, Lkf/n;->r:J

    const-wide/16 v1, 0x80

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/n;->r:J

    monitor-exit p0

    goto :goto_5

    :catchall_5
    move-exception p1

    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    throw p1

    :cond_5
    move v0, v1

    :goto_5
    return v0

    :pswitch_6
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_6

    monitor-enter p0

    :try_start_6
    iget-wide p1, p0, Lkf/n;->r:J

    const-wide/16 v1, 0x40

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/n;->r:J

    monitor-exit p0

    goto :goto_6

    :catchall_6
    move-exception p1

    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    throw p1

    :cond_6
    move v0, v1

    :goto_6
    return v0

    :pswitch_7
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_7

    monitor-enter p0

    :try_start_7
    iget-wide p1, p0, Lkf/n;->r:J

    const-wide/16 v1, 0x20

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/n;->r:J

    monitor-exit p0

    goto :goto_7

    :catchall_7
    move-exception p1

    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    throw p1

    :cond_7
    move v0, v1

    :goto_7
    return v0

    :pswitch_8
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_8

    monitor-enter p0

    :try_start_8
    iget-wide p1, p0, Lkf/n;->r:J

    const-wide/16 v1, 0x10

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/n;->r:J

    monitor-exit p0

    goto :goto_8

    :catchall_8
    move-exception p1

    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    throw p1

    :cond_8
    move v0, v1

    :goto_8
    return v0

    :pswitch_9
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_9

    monitor-enter p0

    :try_start_9
    iget-wide p1, p0, Lkf/n;->r:J

    const-wide/16 v1, 0x8

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/n;->r:J

    monitor-exit p0

    goto :goto_9

    :catchall_9
    move-exception p1

    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    throw p1

    :cond_9
    move v0, v1

    :goto_9
    return v0

    :pswitch_a
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_a

    monitor-enter p0

    :try_start_a
    iget-wide p1, p0, Lkf/n;->r:J

    const-wide/16 v1, 0x4

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/n;->r:J

    monitor-exit p0

    goto :goto_a

    :catchall_a
    move-exception p1

    monitor-exit p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_a

    throw p1

    :cond_a
    move v0, v1

    :goto_a
    return v0

    :pswitch_b
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_b

    monitor-enter p0

    :try_start_b
    iget-wide p1, p0, Lkf/n;->r:J

    const-wide/16 v1, 0x2

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/n;->r:J

    monitor-exit p0

    goto :goto_b

    :catchall_b
    move-exception p1

    monitor-exit p0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_b

    throw p1

    :cond_b
    move v0, v1

    :goto_b
    return v0

    :pswitch_c
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_c

    monitor-enter p0

    :try_start_c
    iget-wide p1, p0, Lkf/n;->r:J

    const-wide/16 v1, 0x1

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/n;->r:J

    monitor-exit p0

    goto :goto_c

    :catchall_c
    move-exception p1

    monitor-exit p0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_c

    throw p1

    :cond_c
    move v0, v1

    :goto_c
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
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

.method public final setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object p0, p0, Lkf/m;->k:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-virtual {p0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    return-void
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x48

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    invoke-virtual {p0, p2}, Lkf/n;->d(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x32

    if-ne v0, p1, :cond_1

    check-cast p2, Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    iput-object p2, p0, Lkf/m;->o:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    goto :goto_0

    :cond_1
    const/16 v0, 0x41

    if-ne v0, p1, :cond_2

    check-cast p2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {p0, p2}, Lkf/n;->c(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
