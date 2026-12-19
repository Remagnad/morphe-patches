.class public final Lga/d;
.super Lga/c;
.source "SourceFile"


# static fields
.field public static final p:Landroidx/databinding/ViewDataBinding$IncludedLayouts;


# instance fields
.field public o:J


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    new-instance v0, Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;-><init>(I)V

    sput-object v0, Lga/d;->p:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const-string v1, "page_indicator"

    const-string v2, "apps_change_page_mode_button"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    new-array v3, v2, [I

    fill-array-data v3, :array_0

    new-array v2, v2, [I

    sget v4, Lcom/honeyspace/ui/common/R$layout;->page_indicator:I

    const/4 v5, 0x0

    aput v4, v2, v5

    const/4 v4, 0x1

    const v6, 0x7f0d001e

    aput v6, v2, v4

    invoke-virtual {v0, v5, v1, v3, v2}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;->setIncludes(I[Ljava/lang/String;[I[I)V

    return-void

    nop

    :array_0
    .array-data 4
        0x3
        0x4
    .end array-data
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 11

    sget-object v0, Lga/d;->p:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const/4 v1, 0x5

    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v0, v2}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v1, v0, v1

    move-object v6, v1

    check-cast v6, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;

    const/4 v1, 0x1

    aget-object v1, v0, v1

    move-object v7, v1

    check-cast v7, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    const/4 v1, 0x3

    aget-object v1, v0, v1

    move-object v8, v1

    check-cast v8, Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    const/4 v1, 0x4

    aget-object v1, v0, v1

    move-object v9, v1

    check-cast v9, Lga/e;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    move-object v10, v0

    check-cast v10, Landroid/widget/FrameLayout;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v3 .. v10}, Lga/c;-><init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;Lga/e;Landroid/widget/FrameLayout;)V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lga/d;->o:J

    iget-object p1, p0, Lga/c;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lga/c;->i:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-virtual {p0, p1}, Landroidx/databinding/ViewDataBinding;->setContainedBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object p1, p0, Lga/c;->j:Lga/e;

    invoke-virtual {p0, p1}, Landroidx/databinding/ViewDataBinding;->setContainedBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object p1, p0, Lga/c;->k:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lga/d;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/honeyspace/ui/common/FastRecyclerViewModel;)V
    .locals 4

    iput-object p1, p0, Lga/c;->m:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lga/d;->o:J

    const-wide/16 v2, 0x1000

    or-long/2addr v0, v2

    iput-wide v0, p0, Lga/d;->o:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x16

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

.method public final d(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V
    .locals 4

    iput-object p1, p0, Lga/c;->l:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lga/d;->o:J

    const-wide/16 v2, 0x2000

    or-long/2addr v0, v2

    iput-wide v0, p0, Lga/d;->o:J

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
    .locals 53

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lga/d;->o:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lga/d;->o:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lga/c;->m:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    iget-object v6, v1, Lga/c;->l:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    const-wide/16 v7, 0x6ffc

    and-long/2addr v7, v2

    cmp-long v7, v7, v4

    const-wide/16 v12, 0x6010

    const-wide/16 v14, 0x6040

    const-wide/16 v18, 0x60a0

    const-wide/16 v20, 0x6008

    const-wide/16 v22, 0x6004

    const-wide/16 v24, 0x6400

    const-wide/16 v26, 0x6000

    const-wide/16 v28, 0x6100

    const/16 v30, 0x0

    if-eqz v7, :cond_2a

    and-long v31, v2, v26

    cmp-long v7, v31, v4

    const/16 v31, 0x0

    if-eqz v7, :cond_1

    if-eqz v6, :cond_0

    iget-object v7, v6, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A:Lha/q;

    if-eqz v7, :cond_0

    iget-object v7, v7, Lha/q;->p:Lha/n;

    if-eqz v7, :cond_0

    invoke-virtual {v7}, Lha/n;->z()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    goto :goto_0

    :cond_0
    move-object/from16 v7, v31

    :goto_0
    invoke-static {v7}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v7

    goto :goto_1

    :cond_1
    move/from16 v7, v30

    :goto_1
    and-long v32, v2, v22

    cmp-long v32, v32, v4

    if-eqz v32, :cond_4

    if-eqz v6, :cond_2

    iget-object v8, v6, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->E1:Landroidx/lifecycle/MutableLiveData;

    goto :goto_2

    :cond_2
    move-object/from16 v8, v31

    :goto_2
    const/4 v10, 0x2

    invoke-virtual {v1, v10, v8}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v8, :cond_3

    invoke-virtual {v8}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    goto :goto_3

    :cond_3
    move-object/from16 v8, v31

    :goto_3
    invoke-static {v8}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v8

    goto :goto_4

    :cond_4
    move/from16 v8, v30

    :goto_4
    and-long v10, v2, v20

    cmp-long v10, v10, v4

    if-eqz v10, :cond_8

    if-eqz v6, :cond_6

    iget-object v10, v6, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->e1:Landroidx/lifecycle/MutableLiveData;

    iget-object v11, v6, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A:Lha/q;

    if-eqz v11, :cond_5

    iget-object v11, v11, Lha/q;->p:Lha/n;

    if-eqz v11, :cond_5

    invoke-virtual {v11}, Lha/n;->y()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    goto :goto_5

    :cond_5
    move-object/from16 v11, v31

    goto :goto_5

    :cond_6
    move-object/from16 v10, v31

    move-object v11, v10

    :goto_5
    const/4 v9, 0x3

    invoke-virtual {v1, v9, v10}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v10, :cond_7

    invoke-virtual {v10}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    goto :goto_6

    :cond_7
    move-object/from16 v9, v31

    :goto_6
    invoke-static {v11}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v10

    invoke-static {v9}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v9

    add-int/2addr v10, v9

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v10}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v10

    goto :goto_7

    :cond_8
    move/from16 v9, v30

    move v10, v9

    :goto_7
    and-long v36, v2, v12

    cmp-long v11, v36, v4

    const/4 v12, 0x4

    if-eqz v11, :cond_e

    if-eqz v6, :cond_9

    iget-object v13, v6, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->P0:Landroidx/lifecycle/MutableLiveData;

    goto :goto_8

    :cond_9
    move-object/from16 v13, v31

    :goto_8
    invoke-virtual {v1, v12, v13}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v13, :cond_a

    invoke-virtual {v13}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Boolean;

    goto :goto_9

    :cond_a
    move-object/from16 v13, v31

    :goto_9
    invoke-static {v13}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v13

    if-eqz v11, :cond_c

    if-eqz v13, :cond_b

    const-wide/32 v39, 0x100000

    goto :goto_a

    :cond_b
    const-wide/32 v39, 0x80000

    :goto_a
    or-long v2, v2, v39

    :cond_c
    if-eqz v13, :cond_d

    goto :goto_b

    :cond_d
    const/16 v11, 0x8

    goto :goto_c

    :cond_e
    :goto_b
    move/from16 v11, v30

    :goto_c
    and-long v39, v2, v18

    cmp-long v13, v39, v4

    if-eqz v13, :cond_12

    if-eqz v6, :cond_f

    iget-object v13, v6, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->H1:Landroidx/lifecycle/MutableLiveData;

    iget-object v12, v6, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->c1:Landroidx/lifecycle/MutableLiveData;

    goto :goto_d

    :cond_f
    move-object/from16 v12, v31

    move-object v13, v12

    :goto_d
    const/4 v4, 0x5

    invoke-virtual {v1, v4, v13}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    const/4 v4, 0x7

    invoke-virtual {v1, v4, v12}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v13, :cond_10

    invoke-virtual {v13}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    goto :goto_e

    :cond_10
    move-object/from16 v4, v31

    :goto_e
    if-eqz v12, :cond_11

    invoke-virtual {v12}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    goto :goto_f

    :cond_11
    move-object/from16 v5, v31

    :goto_f
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v4

    invoke-static {v5}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v5

    add-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v4

    goto :goto_10

    :cond_12
    move/from16 v4, v30

    move v5, v4

    :goto_10
    and-long v12, v2, v14

    const-wide/16 v40, 0x0

    cmp-long v12, v12, v40

    if-eqz v12, :cond_15

    if-eqz v6, :cond_13

    iget-object v12, v6, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->P:Landroidx/lifecycle/MutableLiveData;

    goto :goto_11

    :cond_13
    move-object/from16 v12, v31

    :goto_11
    const/4 v13, 0x6

    invoke-virtual {v1, v13, v12}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v12, :cond_14

    invoke-virtual {v12}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Float;

    goto :goto_12

    :cond_14
    move-object/from16 v12, v31

    :goto_12
    invoke-static {v12}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v12

    goto :goto_13

    :cond_15
    const/4 v12, 0x0

    :goto_13
    and-long v42, v2, v28

    const-wide/16 v40, 0x0

    cmp-long v13, v42, v40

    if-eqz v13, :cond_1c

    if-eqz v6, :cond_16

    iget-object v14, v6, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->e0:Landroidx/lifecycle/MutableLiveData;

    goto :goto_14

    :cond_16
    move-object/from16 v14, v31

    :goto_14
    const/16 v15, 0x8

    invoke-virtual {v1, v15, v14}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v14, :cond_17

    invoke-virtual {v14}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Float;

    goto :goto_15

    :cond_17
    move-object/from16 v14, v31

    :goto_15
    invoke-static {v14}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v14

    const/16 v35, 0x0

    cmpl-float v38, v14, v35

    if-nez v38, :cond_18

    const/16 v38, 0x1

    goto :goto_16

    :cond_18
    move/from16 v38, v30

    :goto_16
    if-eqz v13, :cond_1a

    if-eqz v38, :cond_19

    const-wide/32 v44, 0x40000

    goto :goto_17

    :cond_19
    const-wide/32 v44, 0x20000

    :goto_17
    or-long v2, v2, v44

    :cond_1a
    if-eqz v38, :cond_1b

    const-wide/16 v33, 0x6200

    const/16 v39, 0x4

    goto :goto_19

    :cond_1b
    move/from16 v39, v30

    goto :goto_18

    :cond_1c
    const/16 v15, 0x8

    const/16 v35, 0x0

    move/from16 v39, v30

    move/from16 v14, v35

    :goto_18
    const-wide/16 v33, 0x6200

    :goto_19
    and-long v44, v2, v33

    const-wide/16 v40, 0x0

    cmp-long v13, v44, v40

    if-eqz v13, :cond_22

    if-eqz v6, :cond_1d

    iget-object v15, v6, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->R0:Landroidx/lifecycle/MutableLiveData;

    move/from16 v44, v4

    goto :goto_1a

    :cond_1d
    move/from16 v44, v4

    move-object/from16 v15, v31

    :goto_1a
    const/16 v4, 0x9

    invoke-virtual {v1, v4, v15}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v15, :cond_1e

    invoke-virtual {v15}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    goto :goto_1b

    :cond_1e
    move-object/from16 v4, v31

    :goto_1b
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v4

    if-eqz v13, :cond_20

    if-eqz v4, :cond_1f

    const-wide/32 v45, 0x10000

    goto :goto_1c

    :cond_1f
    const-wide/32 v45, 0x8000

    :goto_1c
    or-long v2, v2, v45

    :cond_20
    if-eqz v4, :cond_21

    goto :goto_1d

    :cond_21
    const/16 v13, 0x8

    goto :goto_1e

    :cond_22
    move/from16 v44, v4

    :goto_1d
    move/from16 v13, v30

    :goto_1e
    and-long v45, v2, v24

    const-wide/16 v40, 0x0

    cmp-long v4, v45, v40

    if-eqz v4, :cond_26

    if-eqz v6, :cond_23

    invoke-virtual {v6}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->J()Landroidx/lifecycle/LiveData;

    move-result-object v4

    goto :goto_1f

    :cond_23
    move-object/from16 v4, v31

    :goto_1f
    const/16 v15, 0xa

    invoke-virtual {v1, v15, v4}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v4, :cond_24

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lha/q;

    goto :goto_20

    :cond_24
    move-object/from16 v4, v31

    :goto_20
    if-eqz v4, :cond_25

    iget-object v4, v4, Lha/q;->p:Lha/n;

    goto :goto_21

    :cond_25
    move-object/from16 v4, v31

    :goto_21
    if-eqz v4, :cond_26

    invoke-virtual {v4}, Lha/n;->i()I

    move-result v15

    move/from16 v38, v5

    iget-object v5, v4, Lha/n;->h:Lmm/j;

    invoke-virtual {v5}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-virtual {v4}, Lha/n;->B()I

    move-result v30

    invoke-virtual {v4}, Lha/n;->K()I

    move-result v45

    invoke-virtual {v4}, Lha/n;->j()I

    move-result v4

    const-wide/16 v16, 0x6800

    move/from16 v52, v45

    move/from16 v45, v30

    move/from16 v30, v52

    goto :goto_22

    :cond_26
    move/from16 v38, v5

    move/from16 v4, v30

    move v5, v4

    move v15, v5

    move/from16 v45, v15

    const-wide/16 v16, 0x6800

    :goto_22
    and-long v46, v2, v16

    const-wide/16 v40, 0x0

    cmp-long v46, v46, v40

    if-eqz v46, :cond_29

    if-eqz v6, :cond_27

    move-wide/from16 v46, v2

    iget-object v2, v6, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->b0:Landroidx/lifecycle/MutableLiveData;

    goto :goto_23

    :cond_27
    move-wide/from16 v46, v2

    move-object/from16 v2, v31

    :goto_23
    const/16 v3, 0xb

    invoke-virtual {v1, v3, v2}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v2, :cond_28

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v31, v2

    check-cast v31, Ljava/lang/Float;

    :cond_28
    invoke-static/range {v31 .. v31}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v2

    move-object/from16 v31, v0

    move/from16 v51, v7

    move/from16 v49, v9

    move/from16 v50, v10

    move/from16 v48, v11

    move v0, v13

    move/from16 v11, v30

    move/from16 v10, v45

    move v9, v2

    move v7, v4

    move-object/from16 v30, v6

    move v13, v8

    move/from16 v4, v38

    move/from16 v6, v44

    move-wide/from16 v2, v46

    goto :goto_24

    :cond_29
    move-wide/from16 v46, v2

    move-object/from16 v31, v0

    move/from16 v51, v7

    move/from16 v49, v9

    move/from16 v50, v10

    move/from16 v48, v11

    move v0, v13

    move/from16 v11, v30

    move/from16 v9, v35

    move/from16 v10, v45

    move v7, v4

    move-object/from16 v30, v6

    move v13, v8

    move/from16 v4, v38

    move/from16 v6, v44

    :goto_24
    move v8, v5

    move/from16 v5, v39

    goto :goto_25

    :cond_2a
    const/16 v35, 0x0

    move-object/from16 v31, v0

    move/from16 v0, v30

    move v4, v0

    move v5, v4

    move v7, v5

    move v8, v7

    move v10, v8

    move v11, v10

    move v13, v11

    move v15, v13

    move/from16 v48, v15

    move/from16 v49, v48

    move/from16 v50, v49

    move/from16 v51, v50

    move/from16 v9, v35

    move v12, v9

    move v14, v12

    move-object/from16 v30, v6

    move/from16 v6, v51

    :goto_25
    and-long v28, v2, v28

    const-wide/16 v38, 0x0

    cmp-long v28, v28, v38

    if-eqz v28, :cond_2c

    move/from16 v28, v4

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v4

    move/from16 v29, v9

    const/16 v9, 0xb

    if-lt v4, v9, :cond_2b

    iget-object v4, v1, Lga/c;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;

    invoke-virtual {v4, v14}, Landroid/view/View;->setAlpha(F)V

    :cond_2b
    iget-object v4, v1, Lga/c;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_26

    :cond_2c
    move/from16 v28, v4

    move/from16 v29, v9

    :goto_26
    and-long v4, v2, v24

    const-wide/16 v24, 0x0

    cmp-long v4, v4, v24

    if-eqz v4, :cond_2f

    iget-object v4, v1, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    int-to-float v5, v15

    invoke-static {v4, v5}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingLeft(Landroid/view/View;F)V

    iget-object v4, v1, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    int-to-float v5, v7

    invoke-static {v4, v5}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingRight(Landroid/view/View;F)V

    iget-object v4, v1, Lga/c;->i:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-virtual {v4}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v4

    const-string v5, "view"

    invoke-static {v4, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    instance-of v5, v5, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v5, :cond_2d

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v4, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    :cond_2d
    iget-object v4, v1, Lga/c;->i:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-virtual {v4}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v4

    const-string v5, "view"

    invoke-static {v4, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    iput v10, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v4, v1, Lga/c;->j:Lga/e;

    invoke-virtual {v4}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v4

    const-string v5, "view"

    invoke-static {v4, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    instance-of v5, v5, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v5, :cond_2e

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v4, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    :cond_2e
    iget-object v4, v1, Lga/c;->j:Lga/e;

    invoke-virtual {v4}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v4

    const-string v5, "view"

    invoke-static {v4, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    iput v11, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_2f
    and-long v4, v2, v22

    const-wide/16 v7, 0x0

    cmp-long v4, v4, v7

    if-eqz v4, :cond_30

    iget-object v4, v1, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    int-to-float v5, v13

    invoke-static {v4, v5}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    :cond_30
    and-long v4, v2, v18

    cmp-long v4, v4, v7

    if-eqz v4, :cond_31

    iget-object v4, v1, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    int-to-float v5, v6

    invoke-static {v4, v5}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingBottom(Landroid/view/View;F)V

    :cond_31
    const-wide/16 v4, 0x6040

    and-long/2addr v4, v2

    cmp-long v4, v4, v7

    if-eqz v4, :cond_32

    iget-object v4, v1, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    const-string v5, "view"

    invoke-static {v4, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v12}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateViewByChildLayoutScaleChanged(F)V

    :cond_32
    const-wide/16 v4, 0x6200

    and-long/2addr v4, v2

    cmp-long v4, v4, v7

    if-eqz v4, :cond_33

    iget-object v4, v1, Lga/c;->i:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-virtual {v4}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_33
    const-wide/16 v4, 0x6800

    and-long/2addr v4, v2

    cmp-long v0, v4, v7

    if-eqz v0, :cond_34

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    const/16 v4, 0xb

    if-lt v0, v4, :cond_34

    iget-object v0, v1, Lga/c;->i:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    move/from16 v4, v29

    invoke-virtual {v0, v4}, Landroid/view/View;->setTranslationY(F)V

    :cond_34
    const-wide/16 v4, 0x6080

    and-long/2addr v4, v2

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-eqz v0, :cond_35

    iget-object v0, v1, Lga/c;->i:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    move/from16 v4, v28

    invoke-static {v0, v4}, Lxn/s;->e0(Landroid/view/View;I)V

    :cond_35
    const-wide/16 v4, 0x5000

    and-long/2addr v4, v2

    cmp-long v0, v4, v6

    if-eqz v0, :cond_36

    iget-object v0, v1, Lga/c;->i:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    move-object/from16 v4, v31

    invoke-virtual {v0, v4}, Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;->setVm(Lcom/honeyspace/ui/common/FastRecyclerViewModel;)V

    :cond_36
    const-wide/16 v4, 0x6010

    and-long/2addr v4, v2

    cmp-long v0, v4, v6

    if-eqz v0, :cond_37

    iget-object v0, v1, Lga/c;->j:Lga/e;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    move/from16 v11, v48

    invoke-virtual {v0, v11}, Landroid/view/View;->setVisibility(I)V

    :cond_37
    and-long v4, v2, v20

    cmp-long v0, v4, v6

    if-eqz v0, :cond_38

    iget-object v0, v1, Lga/c;->j:Lga/e;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    move/from16 v9, v49

    invoke-static {v0, v9}, Lxn/s;->e0(Landroid/view/View;I)V

    iget-object v0, v1, Lga/c;->k:Landroid/widget/FrameLayout;

    move/from16 v10, v50

    invoke-static {v0, v10}, Lxn/s;->e0(Landroid/view/View;I)V

    :cond_38
    and-long v2, v2, v26

    cmp-long v0, v2, v6

    if-eqz v0, :cond_39

    iget-object v0, v1, Lga/c;->j:Lga/e;

    move-object/from16 v2, v30

    invoke-virtual {v0, v2}, Lga/e;->c(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V

    iget-object v0, v1, Lga/c;->k:Landroid/widget/FrameLayout;

    const-string v2, "view"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v2, v2, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v2, :cond_39

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    move/from16 v7, v51

    iput v7, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    :cond_39
    iget-object v0, v1, Lga/c;->i:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v1, Lga/c;->j:Lga/e;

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
    iget-wide v0, p0, Lga/d;->o:J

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

    iget-object v0, p0, Lga/c;->i:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->hasPendingBindings()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    iget-object p0, p0, Lga/c;->j:Lga/e;

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->hasPendingBindings()Z

    move-result p0

    if-eqz p0, :cond_2

    return v1

    :cond_2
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

    const-wide/16 v0, 0x4000

    :try_start_0
    iput-wide v0, p0, Lga/d;->o:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lga/c;->i:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->invalidateAll()V

    iget-object v0, p0, Lga/c;->j:Lga/e;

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_0

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lga/d;->o:J

    const-wide/16 v1, 0x800

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/d;->o:J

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
    iget-wide p1, p0, Lga/d;->o:J

    const-wide/16 v1, 0x400

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/d;->o:J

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
    iget-wide p1, p0, Lga/d;->o:J

    const-wide/16 v1, 0x200

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/d;->o:J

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
    iget-wide p1, p0, Lga/d;->o:J

    const-wide/16 v1, 0x100

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/d;->o:J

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
    iget-wide p1, p0, Lga/d;->o:J

    const-wide/16 v1, 0x80

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/d;->o:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_5

    monitor-enter p0

    :try_start_5
    iget-wide p1, p0, Lga/d;->o:J

    const-wide/16 v1, 0x40

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/d;->o:J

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
    iget-wide p1, p0, Lga/d;->o:J

    const-wide/16 v1, 0x20

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/d;->o:J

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
    iget-wide p1, p0, Lga/d;->o:J

    const-wide/16 v1, 0x10

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/d;->o:J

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
    iget-wide p1, p0, Lga/d;->o:J

    const-wide/16 v1, 0x8

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/d;->o:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_9

    monitor-enter p0

    :try_start_9
    iget-wide p1, p0, Lga/d;->o:J

    const-wide/16 v1, 0x4

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/d;->o:J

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
    check-cast p2, Lga/e;

    if-nez p3, :cond_a

    monitor-enter p0

    :try_start_a
    iget-wide p1, p0, Lga/d;->o:J

    const-wide/16 v1, 0x2

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/d;->o:J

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
    check-cast p2, Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    if-nez p3, :cond_b

    monitor-enter p0

    :try_start_b
    iget-wide p1, p0, Lga/d;->o:J

    const-wide/16 v1, 0x1

    or-long/2addr p1, v1

    iput-wide p1, p0, Lga/d;->o:J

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

    :pswitch_data_0
    .packed-switch 0x0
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
    .locals 1

    invoke-super {p0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v0, p0, Lga/c;->i:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    invoke-virtual {v0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object p0, p0, Lga/c;->j:Lga/e;

    invoke-virtual {p0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    return-void
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x16

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p0, p2}, Lga/d;->c(Lcom/honeyspace/ui/common/FastRecyclerViewModel;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x41

    if-ne v0, p1, :cond_1

    check-cast p2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-virtual {p0, p2}, Lga/d;->d(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
