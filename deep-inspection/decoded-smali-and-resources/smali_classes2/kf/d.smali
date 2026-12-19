.class public final Lkf/d;
.super Lkf/c;
.source "SourceFile"

# interfaces
.implements Lnf/a;


# static fields
.field public static final p:Landroidx/databinding/ViewDataBinding$IncludedLayouts;


# instance fields
.field public final m:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

.field public final n:Lcom/google/android/material/datepicker/s;

.field public o:J


# direct methods
.method public static constructor <clinit>()V
    .locals 6

    new-instance v0, Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;-><init>(I)V

    sput-object v0, Lkf/d;->p:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const-string v1, "minus_one_switch"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [I

    const/4 v4, 0x0

    const/4 v5, 0x2

    aput v5, v3, v4

    new-array v2, v2, [I

    const v5, 0x7f0d00bc

    aput v5, v2, v4

    invoke-virtual {v0, v4, v1, v3, v2}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;->setIncludes(I[Ljava/lang/String;[I[I)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 5

    sget-object v0, Lkf/d;->p:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v0, v2}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v3, v0, v1

    check-cast v3, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;

    const/4 v4, 0x2

    aget-object v4, v0, v4

    check-cast v4, Lkf/g;

    invoke-direct {p0, p1, p2, v3, v4}, Lkf/c;-><init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;Lkf/g;)V

    const-wide/16 v3, -0x1

    iput-wide v3, p0, Lkf/d;->o:J

    const/4 p1, 0x0

    aget-object p1, v0, p1

    check-cast p1, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    iput-object p1, p0, Lkf/d;->m:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lkf/c;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lkf/c;->h:Lkf/g;

    invoke-virtual {p0, p1}, Landroidx/databinding/ViewDataBinding;->setContainedBinding(Landroidx/databinding/ViewDataBinding;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    new-instance p1, Lcom/google/android/material/datepicker/s;

    const/4 p2, 0x7

    invoke-direct {p1, v1, p2, p0}, Lcom/google/android/material/datepicker/s;-><init>(IILjava/lang/Object;)V

    iput-object p1, p0, Lkf/d;->n:Lcom/google/android/material/datepicker/s;

    invoke-virtual {p0}, Lkf/d;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final _internalCallbackOnClick(ILandroid/view/View;)V
    .locals 0

    iget-object p0, p0, Lkf/c;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    if-eqz p0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->O0()V

    :cond_1
    return-void
.end method

.method public final c(Lof/a;)V
    .locals 4

    iput-object p1, p0, Lkf/c;->k:Lof/a;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lkf/d;->o:J

    const-wide/16 v2, 0x100

    or-long/2addr v0, v2

    iput-wide v0, p0, Lkf/d;->o:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0xb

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

    iput-object p1, p0, Lkf/c;->j:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lkf/d;->o:J

    const-wide/16 v2, 0x200

    or-long/2addr v0, v2

    iput-wide v0, p0, Lkf/d;->o:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x1a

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

.method public final e(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V
    .locals 4

    iput-object p1, p0, Lkf/c;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lkf/d;->o:J

    const-wide/16 v2, 0x400

    or-long/2addr v0, v2

    iput-wide v0, p0, Lkf/d;->o:J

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

.method public final executeBindings()V
    .locals 35

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lkf/d;->o:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lkf/d;->o:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lkf/c;->k:Lof/a;

    iget-object v6, v1, Lkf/c;->j:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    iget-object v7, v1, Lkf/c;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    const-wide/16 v8, 0x900

    and-long/2addr v8, v2

    cmp-long v8, v8, v4

    const-wide/16 v9, 0xa00

    and-long/2addr v9, v2

    cmp-long v9, v9, v4

    const-wide/16 v10, 0xcdf

    and-long/2addr v10, v2

    cmp-long v10, v10, v4

    const-wide/16 v13, 0xc02

    const-wide/16 v15, 0xc08

    const/4 v11, 0x0

    const-wide/16 v17, 0xc80

    const-wide/16 v19, 0xc04

    const-wide/16 v21, 0xc40

    const-wide/16 v23, 0xc01

    const/16 v25, 0x0

    if-eqz v10, :cond_15

    and-long v26, v2, v23

    cmp-long v10, v26, v4

    if-eqz v10, :cond_2

    if-eqz v7, :cond_0

    iget-object v10, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->s0:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_0

    :cond_0
    move-object/from16 v10, v25

    :goto_0
    invoke-static {v1, v11, v10}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v10, :cond_1

    invoke-interface {v10}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Float;

    goto :goto_1

    :cond_1
    move-object/from16 v10, v25

    :goto_1
    invoke-static {v10}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v10

    goto :goto_2

    :cond_2
    const/4 v10, 0x0

    :goto_2
    and-long v26, v2, v19

    cmp-long v26, v26, v4

    if-eqz v26, :cond_5

    if-eqz v7, :cond_3

    invoke-virtual {v7}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->W()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v26

    move-object/from16 v11, v26

    goto :goto_3

    :cond_3
    move-object/from16 v11, v25

    :goto_3
    const/4 v12, 0x2

    invoke-static {v1, v12, v11}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v11, :cond_4

    invoke-interface {v11}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Llf/r;

    goto :goto_4

    :cond_4
    move-object/from16 v11, v25

    :goto_4
    if-eqz v11, :cond_6

    invoke-virtual {v11}, Llf/r;->p()I

    move-result v12

    invoke-virtual {v11}, Llf/r;->o()I

    move-result v26

    move/from16 v34, v12

    move-object v12, v11

    move/from16 v11, v26

    move/from16 v26, v34

    goto :goto_5

    :cond_5
    move-object/from16 v11, v25

    :cond_6
    move-object v12, v11

    const/4 v11, 0x0

    const/16 v26, 0x0

    :goto_5
    and-long v28, v2, v13

    cmp-long v28, v28, v4

    if-eqz v28, :cond_9

    if-eqz v7, :cond_7

    iget-object v13, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    goto :goto_6

    :cond_7
    move-object/from16 v13, v25

    :goto_6
    if-eqz v13, :cond_8

    iget-object v13, v13, Llf/s;->o:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_7

    :cond_8
    move-object/from16 v13, v25

    :goto_7
    const/4 v14, 0x1

    invoke-static {v1, v14, v13}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v13, :cond_9

    invoke-interface {v13}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Llf/b;

    goto :goto_8

    :cond_9
    move-object/from16 v13, v25

    :goto_8
    and-long v30, v2, v15

    cmp-long v14, v30, v4

    if-eqz v14, :cond_b

    if-eqz v7, :cond_a

    iget-object v14, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->R0:Landroidx/lifecycle/MutableLiveData;

    goto :goto_9

    :cond_a
    move-object/from16 v14, v25

    :goto_9
    const/4 v15, 0x3

    invoke-virtual {v1, v15, v14}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v14, :cond_b

    invoke-virtual {v14}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lmm/f;

    goto :goto_a

    :cond_b
    move-object/from16 v14, v25

    :goto_a
    const-wide/16 v15, 0xc10

    and-long v32, v2, v15

    cmp-long v15, v32, v4

    if-eqz v15, :cond_e

    if-eqz v7, :cond_c

    iget-object v15, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I0:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_b

    :cond_c
    move-object/from16 v15, v25

    :goto_b
    const/4 v4, 0x4

    invoke-static {v1, v4, v15}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v15, :cond_d

    invoke-interface {v15}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    goto :goto_c

    :cond_d
    move-object/from16 v4, v25

    :goto_c
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v4

    goto :goto_d

    :cond_e
    const/4 v4, 0x0

    :goto_d
    and-long v15, v2, v21

    const-wide/16 v32, 0x0

    cmp-long v5, v15, v32

    if-eqz v5, :cond_11

    if-eqz v7, :cond_f

    iget-object v5, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->y0:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_e

    :cond_f
    move-object/from16 v5, v25

    :goto_e
    const/4 v15, 0x6

    invoke-static {v1, v15, v5}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v5, :cond_10

    invoke-interface {v5}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    goto :goto_f

    :cond_10
    move-object/from16 v5, v25

    :goto_f
    invoke-static {v5}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v5

    goto :goto_10

    :cond_11
    const/4 v5, 0x0

    :goto_10
    and-long v15, v2, v17

    const-wide/16 v32, 0x0

    cmp-long v15, v15, v32

    if-eqz v15, :cond_14

    if-eqz v7, :cond_12

    iget-object v15, v7, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->E0:Lkotlinx/coroutines/flow/MutableStateFlow;

    move/from16 v16, v4

    goto :goto_11

    :cond_12
    move/from16 v16, v4

    move-object/from16 v15, v25

    :goto_11
    const/4 v4, 0x7

    invoke-static {v1, v4, v15}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v15, :cond_13

    invoke-interface {v15}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v25, v4

    check-cast v25, Ljava/lang/Float;

    :cond_13
    invoke-static/range {v25 .. v25}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v4

    goto :goto_12

    :cond_14
    move/from16 v16, v4

    const/4 v4, 0x0

    :goto_12
    move-object v15, v14

    move-object v14, v13

    move-object v13, v12

    move v12, v10

    move v10, v4

    move v4, v11

    move/from16 v11, v26

    goto :goto_13

    :cond_15
    move-object/from16 v13, v25

    move-object v14, v13

    move-object v15, v14

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v16, 0x0

    :goto_13
    and-long v23, v2, v23

    const-wide/16 v25, 0x0

    cmp-long v23, v23, v25

    move-object/from16 v24, v14

    const/16 v14, 0xb

    if-eqz v23, :cond_16

    move/from16 v23, v11

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v11

    if-lt v11, v14, :cond_17

    iget-object v11, v1, Lkf/d;->m:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    invoke-virtual {v11, v12}, Landroid/view/View;->setScaleX(F)V

    iget-object v11, v1, Lkf/d;->m:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    invoke-virtual {v11, v12}, Landroid/view/View;->setScaleY(F)V

    goto :goto_14

    :cond_16
    move/from16 v23, v11

    :cond_17
    :goto_14
    and-long v11, v2, v21

    const-wide/16 v21, 0x0

    cmp-long v11, v11, v21

    if-eqz v11, :cond_18

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v11

    if-lt v11, v14, :cond_18

    iget-object v11, v1, Lkf/d;->m:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    invoke-virtual {v11, v5}, Landroid/view/View;->setTranslationY(F)V

    :cond_18
    and-long v11, v2, v17

    cmp-long v5, v11, v21

    if-eqz v5, :cond_19

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v5

    if-lt v5, v14, :cond_19

    iget-object v5, v1, Lkf/d;->m:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    invoke-virtual {v5, v10}, Landroid/view/View;->setTranslationX(F)V

    :cond_19
    if-eqz v8, :cond_1a

    iget-object v5, v1, Lkf/d;->m:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    invoke-virtual {v5, v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;->setCellType(Lof/a;)V

    :cond_1a
    const-wide/16 v10, 0xc00

    and-long/2addr v10, v2

    const-wide/16 v17, 0x0

    cmp-long v0, v10, v17

    if-eqz v0, :cond_1b

    iget-object v0, v1, Lkf/d;->m:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    invoke-virtual {v0, v7}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;->setViewModel(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    iget-object v0, v1, Lkf/c;->h:Lkf/g;

    invoke-virtual {v0, v7}, Lkf/g;->c(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    :cond_1b
    if-eqz v9, :cond_1c

    iget-object v0, v1, Lkf/d;->m:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    invoke-virtual {v0, v6}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;->setFrvModel(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;)V

    :cond_1c
    const-wide/16 v5, 0xc08

    and-long/2addr v5, v2

    const-wide/16 v7, 0x0

    cmp-long v0, v5, v7

    if-eqz v0, :cond_1d

    iget-object v0, v1, Lkf/d;->m:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    invoke-virtual {v0, v15}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;->setLayoutUpdateProgress(Lmm/f;)V

    :cond_1d
    and-long v5, v2, v19

    cmp-long v0, v5, v7

    if-eqz v0, :cond_1e

    iget-object v0, v1, Lkf/d;->m:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    invoke-virtual {v0, v13}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;->setLayoutInfo(Llf/r;)V

    iget-object v0, v1, Lkf/c;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, v1, Lkf/c;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;

    move/from16 v4, v23

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginHorizontal(Landroid/view/View;I)V

    :cond_1e
    const-wide/16 v4, 0xc02

    and-long/2addr v4, v2

    cmp-long v0, v4, v7

    if-eqz v0, :cond_1f

    iget-object v0, v1, Lkf/d;->m:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    move-object/from16 v13, v24

    invoke-virtual {v0, v13}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;->setCellLayoutInfo(Llf/b;)V

    :cond_1f
    const-wide/16 v4, 0x800

    and-long/2addr v4, v2

    cmp-long v0, v4, v7

    if-eqz v0, :cond_20

    iget-object v0, v1, Lkf/c;->e:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;

    iget-object v4, v1, Lkf/d;->n:Lcom/google/android/material/datepicker/s;

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_20
    const-wide/16 v4, 0xc10

    and-long/2addr v2, v4

    cmp-long v0, v2, v7

    if-eqz v0, :cond_21

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    if-lt v0, v14, :cond_21

    iget-object v0, v1, Lkf/c;->h:Lkf/g;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    move/from16 v2, v16

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    :cond_21
    iget-object v0, v1, Lkf/c;->h:Lkf/g;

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
    iget-wide v0, p0, Lkf/d;->o:J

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

    iget-object p0, p0, Lkf/c;->h:Lkf/g;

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

    const-wide/16 v0, 0x800

    :try_start_0
    iput-wide v0, p0, Lkf/d;->o:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lkf/c;->h:Lkf/g;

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
    iget-wide p1, p0, Lkf/d;->o:J

    const-wide/16 v1, 0x80

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/d;->o:J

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
    iget-wide p1, p0, Lkf/d;->o:J

    const-wide/16 v1, 0x40

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/d;->o:J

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
    check-cast p2, Lkf/g;

    if-nez p3, :cond_2

    monitor-enter p0

    :try_start_2
    iget-wide p1, p0, Lkf/d;->o:J

    const-wide/16 v1, 0x20

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/d;->o:J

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
    iget-wide p1, p0, Lkf/d;->o:J

    const-wide/16 v1, 0x10

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/d;->o:J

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
    iget-wide p1, p0, Lkf/d;->o:J

    const-wide/16 v1, 0x8

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/d;->o:J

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
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_5

    monitor-enter p0

    :try_start_5
    iget-wide p1, p0, Lkf/d;->o:J

    const-wide/16 v1, 0x4

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/d;->o:J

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
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_6

    monitor-enter p0

    :try_start_6
    iget-wide p1, p0, Lkf/d;->o:J

    const-wide/16 v1, 0x2

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/d;->o:J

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
    iget-wide p1, p0, Lkf/d;->o:J

    const-wide/16 v1, 0x1

    or-long/2addr p1, v1

    iput-wide p1, p0, Lkf/d;->o:J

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

    :pswitch_data_0
    .packed-switch 0x0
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

    iget-object p0, p0, Lkf/c;->h:Lkf/g;

    invoke-virtual {p0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    return-void
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0xb

    if-ne v0, p1, :cond_0

    check-cast p2, Lof/a;

    invoke-virtual {p0, p2}, Lkf/d;->c(Lof/a;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x1a

    if-ne v0, p1, :cond_1

    check-cast p2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    invoke-virtual {p0, p2}, Lkf/d;->d(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;)V

    goto :goto_0

    :cond_1
    const/16 v0, 0x41

    if-ne v0, p1, :cond_2

    check-cast p2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {p0, p2}, Lkf/d;->e(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
