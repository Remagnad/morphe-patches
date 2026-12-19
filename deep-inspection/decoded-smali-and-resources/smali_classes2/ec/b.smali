.class public final Lec/b;
.super Lec/a;
.source "SourceFile"


# instance fields
.field public j:J


# direct methods
.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v2, v0, v2

    check-cast v2, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatContainer;

    const/4 v3, 0x1

    aget-object v0, v0, v3

    check-cast v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-direct {p0, p1, p2, v2, v0}, Lec/a;-><init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatContainer;Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;)V

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lec/b;->j:J

    iget-object p1, p0, Lec/a;->e:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatContainer;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lec/a;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lec/b;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)V
    .locals 4

    iput-object p1, p0, Lec/a;->i:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lec/b;->j:J

    const-wide/16 v2, 0x100

    or-long/2addr v0, v2

    iput-wide v0, p0, Lec/b;->j:J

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
    .locals 36

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lec/b;->j:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lec/b;->j:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lec/a;->i:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const-wide/16 v6, 0x3ff

    and-long/2addr v6, v2

    cmp-long v6, v6, v4

    const-wide/16 v11, 0x322

    const-wide/16 v13, 0x382

    const-wide/16 v15, 0x30a

    const/16 v17, 0x0

    const/4 v7, 0x0

    const-wide/16 v20, 0x310

    const-wide/16 v22, 0x306

    const-wide/16 v24, 0x302

    const-wide/16 v26, 0x301

    const-wide/16 v28, 0x400

    const/4 v8, 0x0

    if-eqz v6, :cond_23

    and-long v30, v2, v26

    cmp-long v6, v30, v4

    if-eqz v6, :cond_2

    if-eqz v0, :cond_0

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->w0:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_0

    :cond_0
    move-object/from16 v6, v17

    :goto_0
    invoke-static {v1, v7, v6}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v6, :cond_1

    invoke-interface {v6}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Float;

    goto :goto_1

    :cond_1
    move-object/from16 v6, v17

    :goto_1
    invoke-static {v6}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v6

    goto :goto_2

    :cond_2
    move v6, v8

    :goto_2
    const-wide/16 v30, 0x3ae

    and-long v30, v2, v30

    cmp-long v30, v30, v4

    const/4 v7, 0x1

    if-eqz v30, :cond_11

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->K()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v30

    move-object/from16 v9, v30

    goto :goto_3

    :cond_3
    move-object/from16 v9, v17

    :goto_3
    invoke-static {v1, v7, v9}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v9, :cond_4

    invoke-interface {v9}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lfc/m;

    goto :goto_4

    :cond_4
    move-object/from16 v9, v17

    :goto_4
    if-eqz v9, :cond_5

    iget-object v9, v9, Lfc/m;->h:Lfc/l;

    goto :goto_5

    :cond_5
    move-object/from16 v9, v17

    :goto_5
    and-long v32, v2, v22

    cmp-long v10, v32, v4

    if-eqz v10, :cond_8

    if-eqz v9, :cond_6

    invoke-virtual {v9}, Lfc/l;->c()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v10

    goto :goto_6

    :cond_6
    move-object/from16 v10, v17

    :goto_6
    const/4 v7, 0x2

    invoke-static {v1, v7, v10}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v10, :cond_7

    invoke-interface {v10}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    goto :goto_7

    :cond_7
    move-object/from16 v7, v17

    :goto_7
    invoke-static {v7}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v7

    goto :goto_8

    :cond_8
    const/4 v7, 0x0

    :goto_8
    and-long v32, v2, v15

    cmp-long v10, v32, v4

    if-eqz v10, :cond_b

    if-eqz v9, :cond_9

    invoke-virtual {v9}, Lfc/l;->b()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v10

    goto :goto_9

    :cond_9
    move-object/from16 v10, v17

    :goto_9
    const/4 v15, 0x3

    invoke-static {v1, v15, v10}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v10, :cond_a

    invoke-interface {v10}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    goto :goto_a

    :cond_a
    move-object/from16 v10, v17

    :goto_a
    invoke-static {v10}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v10

    goto :goto_b

    :cond_b
    const/4 v10, 0x0

    :goto_b
    and-long v15, v2, v11

    cmp-long v15, v15, v4

    if-eqz v15, :cond_e

    if-eqz v9, :cond_c

    invoke-virtual {v9}, Lfc/l;->e()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v15

    goto :goto_c

    :cond_c
    move-object/from16 v15, v17

    :goto_c
    const/4 v11, 0x5

    invoke-static {v1, v11, v15}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v15, :cond_d

    invoke-interface {v15}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    goto :goto_d

    :cond_d
    move-object/from16 v11, v17

    :goto_d
    invoke-static {v11}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v11

    goto :goto_e

    :cond_e
    const/4 v11, 0x0

    :goto_e
    and-long v15, v2, v13

    cmp-long v12, v15, v4

    if-eqz v12, :cond_12

    if-eqz v9, :cond_f

    invoke-virtual {v9}, Lfc/l;->d()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v12

    goto :goto_f

    :cond_f
    move-object/from16 v12, v17

    :goto_f
    const/4 v15, 0x7

    invoke-static {v1, v15, v12}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v12, :cond_10

    invoke-interface {v12}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    goto :goto_10

    :cond_10
    move-object/from16 v12, v17

    :goto_10
    invoke-static {v12}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v12

    goto :goto_11

    :cond_11
    move-object/from16 v9, v17

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    :cond_12
    const/4 v12, 0x0

    :goto_11
    and-long v15, v2, v20

    cmp-long v15, v15, v4

    if-eqz v15, :cond_18

    if-eqz v0, :cond_13

    iget-object v13, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->V:Landroidx/lifecycle/MutableLiveData;

    goto :goto_12

    :cond_13
    move-object/from16 v13, v17

    :goto_12
    const/4 v14, 0x4

    invoke-virtual {v1, v14, v13}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v13, :cond_14

    invoke-virtual {v13}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Float;

    goto :goto_13

    :cond_14
    move-object/from16 v13, v17

    :goto_13
    invoke-static {v13}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v13

    cmpl-float v16, v13, v8

    if-nez v16, :cond_15

    const/16 v30, 0x1

    goto :goto_14

    :cond_15
    const/16 v30, 0x0

    :goto_14
    if-eqz v15, :cond_17

    if-eqz v30, :cond_16

    const-wide/16 v15, 0x2000

    goto :goto_15

    :cond_16
    const-wide/16 v15, 0x1000

    :goto_15
    or-long/2addr v2, v15

    :cond_17
    if-eqz v30, :cond_19

    goto :goto_16

    :cond_18
    move v13, v8

    :cond_19
    const/4 v14, 0x0

    :goto_16
    const-wide/16 v15, 0x300

    and-long v34, v2, v15

    cmp-long v15, v34, v4

    if-eqz v15, :cond_1b

    if-eqz v0, :cond_1b

    iget-object v15, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->folderStyle:Lcom/honeyspace/ui/common/model/FolderStyle;

    if-eqz v15, :cond_1a

    goto :goto_17

    :cond_1a
    const-string v0, "folderStyle"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v17

    :cond_1b
    move-object/from16 v15, v17

    :goto_17
    and-long v34, v2, v24

    cmp-long v16, v34, v4

    if-eqz v16, :cond_1e

    if-eqz v0, :cond_1c

    iget-boolean v8, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    goto :goto_18

    :cond_1c
    const/4 v8, 0x0

    :goto_18
    if-eqz v16, :cond_1f

    if-eqz v8, :cond_1d

    const-wide/16 v34, 0x800

    or-long v2, v2, v34

    goto :goto_19

    :cond_1d
    or-long v2, v2, v28

    goto :goto_19

    :cond_1e
    const/4 v8, 0x0

    :cond_1f
    :goto_19
    const-wide/16 v18, 0x340

    and-long v34, v2, v18

    cmp-long v16, v34, v4

    if-eqz v16, :cond_22

    if-eqz v0, :cond_20

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->y0:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_1a

    :cond_20
    move-object/from16 v0, v17

    :goto_1a
    const/4 v4, 0x6

    invoke-static {v1, v4, v0}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v0, :cond_21

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Ljava/lang/Float;

    :cond_21
    invoke-static/range {v17 .. v17}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v0

    goto :goto_1b

    :cond_22
    const/4 v0, 0x0

    goto :goto_1b

    :cond_23
    move-object/from16 v9, v17

    move-object v15, v9

    const/4 v0, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_1b
    and-long v4, v2, v28

    const-wide/16 v16, 0x0

    cmp-long v4, v4, v16

    if-eqz v4, :cond_24

    if-eqz v9, :cond_24

    iget-object v4, v9, Lfc/l;->e:Lmm/j;

    invoke-virtual {v4}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    goto :goto_1c

    :cond_24
    const/4 v4, 0x0

    :goto_1c
    and-long v16, v2, v24

    const-wide/16 v24, 0x0

    cmp-long v5, v16, v24

    if-eqz v5, :cond_26

    if-eqz v8, :cond_25

    const/16 v31, 0x0

    goto :goto_1d

    :cond_25
    move/from16 v31, v4

    :goto_1d
    move/from16 v4, v31

    goto :goto_1e

    :cond_26
    const/4 v4, 0x0

    :goto_1e
    and-long v8, v2, v22

    cmp-long v8, v8, v24

    if-eqz v8, :cond_27

    iget-object v8, v1, Lec/a;->e:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatContainer;

    int-to-float v7, v7

    invoke-static {v8, v7}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingLeft(Landroid/view/View;F)V

    :cond_27
    const-wide/16 v7, 0x322

    and-long/2addr v7, v2

    cmp-long v7, v7, v24

    if-eqz v7, :cond_28

    iget-object v7, v1, Lec/a;->e:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatContainer;

    int-to-float v8, v11

    invoke-static {v7, v8}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    :cond_28
    const-wide/16 v7, 0x382

    and-long/2addr v7, v2

    cmp-long v7, v7, v24

    if-eqz v7, :cond_29

    iget-object v7, v1, Lec/a;->e:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatContainer;

    int-to-float v8, v12

    invoke-static {v7, v8}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingRight(Landroid/view/View;F)V

    :cond_29
    const-wide/16 v7, 0x30a

    and-long/2addr v7, v2

    cmp-long v7, v7, v24

    if-eqz v7, :cond_2a

    iget-object v7, v1, Lec/a;->e:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatContainer;

    int-to-float v8, v10

    invoke-static {v7, v8}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingBottom(Landroid/view/View;F)V

    :cond_2a
    and-long v7, v2, v20

    cmp-long v7, v7, v24

    const/16 v8, 0xb

    if-eqz v7, :cond_2b

    iget-object v7, v1, Lec/a;->e:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatContainer;

    invoke-virtual {v7, v14}, Landroid/view/View;->setVisibility(I)V

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v7

    if-lt v7, v8, :cond_2b

    iget-object v7, v1, Lec/a;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v7, v13}, Landroid/view/View;->setAlpha(F)V

    :cond_2b
    if-eqz v5, :cond_2c

    iget-object v5, v1, Lec/a;->e:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatContainer;

    invoke-static {v5, v4}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginTop(Landroid/view/View;I)V

    :cond_2c
    and-long v4, v2, v26

    const-wide/16 v9, 0x0

    cmp-long v4, v4, v9

    if-eqz v4, :cond_2d

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v4

    if-lt v4, v8, :cond_2d

    iget-object v4, v1, Lec/a;->e:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatContainer;

    invoke-virtual {v4, v6}, Landroid/view/View;->setScaleX(F)V

    iget-object v4, v1, Lec/a;->e:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatContainer;

    invoke-virtual {v4, v6}, Landroid/view/View;->setScaleY(F)V

    :cond_2d
    const-wide/16 v4, 0x340

    and-long/2addr v4, v2

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-eqz v4, :cond_2e

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v4

    if-lt v4, v8, :cond_2e

    iget-object v4, v1, Lec/a;->e:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatContainer;

    invoke-virtual {v4, v0}, Landroid/view/View;->setTranslationY(F)V

    :cond_2e
    const-wide/16 v4, 0x300

    and-long/2addr v2, v4

    cmp-long v0, v2, v6

    if-eqz v0, :cond_2f

    iget-object v0, v1, Lec/a;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    const-string v1, "<this>"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "folderStyle"

    invoke-static {v15, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v15}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->setFolderStyle(Lcom/honeyspace/ui/common/model/FolderStyle;)V

    :cond_2f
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
    iget-wide v0, p0, Lec/b;->j:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :cond_0
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public final invalidateAll()V
    .locals 2

    monitor-enter p0

    const-wide/16 v0, 0x200

    :try_start_0
    iput-wide v0, p0, Lec/b;->j:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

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
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_0

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lec/b;->j:J

    const-wide/16 v1, 0x80

    or-long/2addr p1, v1

    iput-wide p1, p0, Lec/b;->j:J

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
    iget-wide p1, p0, Lec/b;->j:J

    const-wide/16 v1, 0x40

    or-long/2addr p1, v1

    iput-wide p1, p0, Lec/b;->j:J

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
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_2

    monitor-enter p0

    :try_start_2
    iget-wide p1, p0, Lec/b;->j:J

    const-wide/16 v1, 0x20

    or-long/2addr p1, v1

    iput-wide p1, p0, Lec/b;->j:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_3

    monitor-enter p0

    :try_start_3
    iget-wide p1, p0, Lec/b;->j:J

    const-wide/16 v1, 0x10

    or-long/2addr p1, v1

    iput-wide p1, p0, Lec/b;->j:J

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
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_4

    monitor-enter p0

    :try_start_4
    iget-wide p1, p0, Lec/b;->j:J

    const-wide/16 v1, 0x8

    or-long/2addr p1, v1

    iput-wide p1, p0, Lec/b;->j:J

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
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_5

    monitor-enter p0

    :try_start_5
    iget-wide p1, p0, Lec/b;->j:J

    const-wide/16 v1, 0x4

    or-long/2addr p1, v1

    iput-wide p1, p0, Lec/b;->j:J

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
    iget-wide p1, p0, Lec/b;->j:J

    const-wide/16 v1, 0x2

    or-long/2addr p1, v1

    iput-wide p1, p0, Lec/b;->j:J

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
    iget-wide p1, p0, Lec/b;->j:J

    const-wide/16 v1, 0x1

    or-long/2addr p1, v1

    iput-wide p1, p0, Lec/b;->j:J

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

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x41

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-virtual {p0, p2}, Lec/b;->c(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
