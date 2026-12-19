.class public final Lga/b;
.super Lga/a;
.source "SourceFile"


# instance fields
.field public final j:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;

.field public k:J


# direct methods
.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x1

    aget-object v2, v0, v2

    check-cast v2, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-direct {p0, p1, p2, v2}, Lga/a;-><init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;)V

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lga/b;->k:J

    iget-object p1, p0, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x0

    aget-object p1, v0, p1

    check-cast p1, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;

    iput-object p1, p0, Lga/b;->j:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lga/b;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V
    .locals 4

    iput-object p1, p0, Lga/a;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lga/b;->k:J

    const-wide/16 v2, 0x400

    or-long/2addr v0, v2

    iput-wide v0, p0, Lga/b;->k:J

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
    .locals 37

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lga/b;->k:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lga/b;->k:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lga/a;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    const-wide/16 v6, 0xdff

    and-long/2addr v6, v2

    cmp-long v6, v6, v4

    const-wide/16 v7, 0xc80

    const-wide/16 v11, 0xc04

    const-wide/16 v13, 0xc10

    const-wide/16 v15, 0xc40

    const/4 v9, 0x0

    const-wide/16 v17, 0xc20

    const-wide/16 v19, 0xc08

    const-wide/16 v21, 0xc01

    const-wide/16 v23, 0xc02

    if-eqz v6, :cond_1b

    and-long v25, v2, v21

    cmp-long v6, v25, v4

    const/16 v25, 0x0

    if-eqz v6, :cond_2

    if-eqz v0, :cond_0

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->P:Landroidx/lifecycle/MutableLiveData;

    goto :goto_0

    :cond_0
    move-object/from16 v6, v25

    :goto_0
    invoke-virtual {v1, v9, v6}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Float;

    goto :goto_1

    :cond_1
    move-object/from16 v6, v25

    :goto_1
    invoke-static {v6}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v6

    goto :goto_2

    :cond_2
    const/4 v6, 0x0

    :goto_2
    and-long v26, v2, v23

    cmp-long v26, v26, v4

    if-eqz v26, :cond_5

    if-eqz v0, :cond_3

    iget-object v9, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->Z:Landroidx/lifecycle/MutableLiveData;

    goto :goto_3

    :cond_3
    move-object/from16 v9, v25

    :goto_3
    const/4 v10, 0x1

    invoke-virtual {v1, v10, v9}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v9, :cond_4

    invoke-virtual {v9}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    goto :goto_4

    :cond_4
    move-object/from16 v9, v25

    :goto_4
    invoke-static {v9}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v9

    goto :goto_5

    :cond_5
    const/4 v9, 0x0

    :goto_5
    and-long v28, v2, v11

    cmp-long v10, v28, v4

    if-eqz v10, :cond_8

    if-eqz v0, :cond_6

    iget-object v10, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->u1:Landroidx/lifecycle/MutableLiveData;

    goto :goto_6

    :cond_6
    move-object/from16 v10, v25

    :goto_6
    const/4 v11, 0x2

    invoke-virtual {v1, v11, v10}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v10, :cond_7

    invoke-virtual {v10}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Float;

    goto :goto_7

    :cond_7
    move-object/from16 v10, v25

    :goto_7
    invoke-static {v10}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v10

    goto :goto_8

    :cond_8
    const/4 v10, 0x0

    :goto_8
    and-long v11, v2, v19

    cmp-long v11, v11, v4

    if-eqz v11, :cond_b

    if-eqz v0, :cond_9

    iget-object v11, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->X:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_9

    :cond_9
    move-object/from16 v11, v25

    :goto_9
    const/4 v12, 0x3

    invoke-static {v1, v12, v11}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v11, :cond_a

    invoke-interface {v11}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    goto :goto_a

    :cond_a
    move-object/from16 v11, v25

    :goto_a
    invoke-static {v11}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v11

    goto :goto_b

    :cond_b
    const/4 v11, 0x0

    :goto_b
    and-long v30, v2, v13

    cmp-long v12, v30, v4

    if-eqz v12, :cond_e

    if-eqz v0, :cond_c

    iget-object v12, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->y1:Landroidx/lifecycle/MutableLiveData;

    goto :goto_c

    :cond_c
    move-object/from16 v12, v25

    :goto_c
    const/4 v13, 0x4

    invoke-virtual {v1, v13, v12}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v12, :cond_d

    invoke-virtual {v12}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    goto :goto_d

    :cond_d
    move-object/from16 v12, v25

    :goto_d
    invoke-static {v12}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v12

    goto :goto_e

    :cond_e
    const/4 v12, 0x0

    :goto_e
    and-long v13, v2, v17

    cmp-long v13, v13, v4

    if-eqz v13, :cond_11

    if-eqz v0, :cond_f

    iget-object v13, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->w1:Landroidx/lifecycle/MutableLiveData;

    goto :goto_f

    :cond_f
    move-object/from16 v13, v25

    :goto_f
    const/4 v14, 0x5

    invoke-virtual {v1, v14, v13}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v13, :cond_10

    invoke-virtual {v13}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    goto :goto_10

    :cond_10
    move-object/from16 v13, v25

    :goto_10
    invoke-static {v13}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v13

    goto :goto_11

    :cond_11
    const/4 v13, 0x0

    :goto_11
    and-long v32, v2, v15

    cmp-long v14, v32, v4

    if-eqz v14, :cond_14

    if-eqz v0, :cond_12

    iget-object v14, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->V:Landroidx/lifecycle/MutableLiveData;

    goto :goto_12

    :cond_12
    move-object/from16 v14, v25

    :goto_12
    const/4 v15, 0x6

    invoke-virtual {v1, v15, v14}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v14, :cond_13

    invoke-virtual {v14}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Float;

    goto :goto_13

    :cond_13
    move-object/from16 v14, v25

    :goto_13
    invoke-static {v14}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v14

    goto :goto_14

    :cond_14
    const/4 v14, 0x0

    :goto_14
    and-long v15, v2, v7

    cmp-long v15, v15, v4

    if-eqz v15, :cond_17

    if-eqz v0, :cond_15

    iget-object v15, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->T:Landroidx/lifecycle/MutableLiveData;

    goto :goto_15

    :cond_15
    move-object/from16 v15, v25

    :goto_15
    const/4 v7, 0x7

    invoke-virtual {v1, v7, v15}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v15, :cond_16

    invoke-virtual {v15}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    goto :goto_16

    :cond_16
    move-object/from16 v7, v25

    :goto_16
    invoke-static {v7}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v7

    goto :goto_17

    :cond_17
    const/4 v7, 0x0

    :goto_17
    const-wide/16 v15, 0xd00

    and-long v34, v2, v15

    cmp-long v8, v34, v4

    if-eqz v8, :cond_1a

    if-eqz v0, :cond_18

    iget-object v8, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->B1:Landroidx/lifecycle/MutableLiveData;

    goto :goto_18

    :cond_18
    move-object/from16 v8, v25

    :goto_18
    const/16 v15, 0x8

    invoke-virtual {v1, v15, v8}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v8, :cond_19

    invoke-virtual {v8}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v8

    move-object/from16 v25, v8

    check-cast v25, Ljava/lang/Integer;

    :cond_19
    invoke-static/range {v25 .. v25}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v8

    goto :goto_19

    :cond_1a
    const/4 v8, 0x0

    :goto_19
    move/from16 v36, v10

    move v10, v6

    move/from16 v6, v36

    goto :goto_1a

    :cond_1b
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_1a
    and-long v15, v2, v23

    cmp-long v15, v15, v4

    if-eqz v15, :cond_1c

    iget-object v15, v1, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-static {v15, v9}, Lcom/honeyspace/ui/common/BindingAdapters;->setEditGuideVisible(Lcom/honeyspace/ui/common/CellLayout;I)V

    :cond_1c
    and-long v15, v2, v19

    cmp-long v9, v15, v4

    if-eqz v9, :cond_1d

    iget-object v9, v1, Lga/b;->j:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    :cond_1d
    and-long v15, v2, v17

    cmp-long v9, v15, v4

    if-eqz v9, :cond_1e

    iget-object v9, v1, Lga/b;->j:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;

    int-to-float v11, v13

    invoke-static {v9, v11}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingLeft(Landroid/view/View;F)V

    iget-object v9, v1, Lga/b;->j:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;

    invoke-static {v9, v11}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingRight(Landroid/view/View;F)V

    :cond_1e
    const-wide/16 v15, 0xc10

    and-long/2addr v15, v2

    cmp-long v9, v15, v4

    if-eqz v9, :cond_1f

    iget-object v9, v1, Lga/b;->j:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;

    int-to-float v11, v12

    invoke-static {v9, v11}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    :cond_1f
    const-wide/16 v11, 0xd00

    and-long/2addr v11, v2

    cmp-long v9, v11, v4

    if-eqz v9, :cond_20

    iget-object v9, v1, Lga/b;->j:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;

    int-to-float v8, v8

    invoke-static {v9, v8}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingBottom(Landroid/view/View;F)V

    :cond_20
    and-long v8, v2, v21

    cmp-long v8, v8, v4

    const/16 v9, 0xb

    if-eqz v8, :cond_21

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v8

    if-lt v8, v9, :cond_21

    iget-object v8, v1, Lga/b;->j:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;

    invoke-virtual {v8, v10}, Landroid/view/View;->setScaleX(F)V

    iget-object v8, v1, Lga/b;->j:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;

    invoke-virtual {v8, v10}, Landroid/view/View;->setScaleY(F)V

    :cond_21
    const-wide/16 v10, 0xc80

    and-long/2addr v10, v2

    cmp-long v8, v10, v4

    if-eqz v8, :cond_22

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v8

    if-lt v8, v9, :cond_22

    iget-object v8, v1, Lga/b;->j:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;

    invoke-virtual {v8, v7}, Landroid/view/View;->setTranslationX(F)V

    :cond_22
    const-wide/16 v7, 0xc40

    and-long/2addr v7, v2

    cmp-long v7, v7, v4

    if-eqz v7, :cond_23

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v7

    if-lt v7, v9, :cond_23

    iget-object v7, v1, Lga/b;->j:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;

    invoke-virtual {v7, v14}, Landroid/view/View;->setTranslationY(F)V

    :cond_23
    const-wide/16 v7, 0xc00

    and-long/2addr v7, v2

    cmp-long v7, v7, v4

    if-eqz v7, :cond_24

    iget-object v7, v1, Lga/b;->j:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;

    invoke-virtual {v7, v0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->setViewModel(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V

    :cond_24
    const-wide/16 v7, 0xc04

    and-long/2addr v2, v7

    cmp-long v0, v2, v4

    if-eqz v0, :cond_25

    iget-object v0, v1, Lga/b;->j:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;

    invoke-virtual {v0, v6}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;->setBlurProgress(F)V

    :cond_25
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
    iget-wide v0, p0, Lga/b;->k:J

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

    const-wide/16 v0, 0x800

    :try_start_0
    iput-wide v0, p0, Lga/b;->k:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_0

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lga/b;->k:J

    const-wide/16 v1, 0x100

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/b;->k:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_1

    monitor-enter p0

    :try_start_1
    iget-wide p1, p0, Lga/b;->k:J

    const-wide/16 v1, 0x80

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/b;->k:J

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
    iget-wide p1, p0, Lga/b;->k:J

    const-wide/16 v1, 0x40

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/b;->k:J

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
    iget-wide p1, p0, Lga/b;->k:J

    const-wide/16 v1, 0x20

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/b;->k:J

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
    iget-wide p1, p0, Lga/b;->k:J

    const-wide/16 v1, 0x10

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/b;->k:J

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
    iget-wide p1, p0, Lga/b;->k:J

    const-wide/16 v1, 0x8

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/b;->k:J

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
    iget-wide p1, p0, Lga/b;->k:J

    const-wide/16 v1, 0x4

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/b;->k:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_7

    monitor-enter p0

    :try_start_7
    iget-wide p1, p0, Lga/b;->k:J

    const-wide/16 v1, 0x2

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/b;->k:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_8

    monitor-enter p0

    :try_start_8
    iget-wide p1, p0, Lga/b;->k:J

    const-wide/16 v1, 0x1

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/b;->k:J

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

    nop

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

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0xa

    if-ne v0, p1, :cond_0

    check-cast p2, Lha/a;

    goto :goto_0

    :cond_0
    const/16 v0, 0x41

    if-ne v0, p1, :cond_1

    check-cast p2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-virtual {p0, p2}, Lga/b;->c(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
