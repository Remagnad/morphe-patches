.class public final Lej/b;
.super Lej/a;
.source "SourceFile"

# interfaces
.implements Lgj/a;


# static fields
.field public static final w:Landroid/util/SparseIntArray;


# instance fields
.field public final t:Lcom/google/android/material/datepicker/s;

.field public final u:Lcom/google/android/material/datepicker/s;

.field public v:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lej/b;->w:Landroid/util/SparseIntArray;

    const v1, 0x7f0a0078

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a04f5

    const/16 v2, 0x9

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a0093

    const/16 v2, 0xa

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a045b

    const/16 v2, 0xb

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a01f7

    const/16 v2, 0xc

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a01d0

    const/16 v2, 0xd

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a01cf

    const/16 v2, 0xe

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 21

    move-object/from16 v15, p0

    move-object/from16 v14, p2

    sget-object v0, Lej/b;->w:Landroid/util/SparseIntArray;

    const/16 v1, 0xf

    const/4 v13, 0x0

    move-object/from16 v2, p1

    invoke-static {v2, v14, v1, v13, v0}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v12, 0x2

    aget-object v1, v0, v12

    move-object v3, v1

    check-cast v3, Landroid/widget/FrameLayout;

    const/16 v11, 0x8

    aget-object v1, v0, v11

    check-cast v1, Landroid/widget/ImageView;

    const/16 v1, 0xa

    aget-object v1, v0, v1

    move-object v4, v1

    check-cast v4, Landroid/widget/LinearLayout;

    const/4 v1, 0x4

    aget-object v1, v0, v1

    move-object v5, v1

    check-cast v5, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeScrollView;

    const/4 v1, 0x0

    aget-object v1, v0, v1

    move-object v6, v1

    check-cast v6, Lcom/samsung/app/honeyspace/edge/appsedge/common/RoundedCornerLayout;

    const/16 v1, 0xe

    aget-object v1, v0, v1

    move-object v7, v1

    check-cast v7, Landroid/view/View;

    const/16 v1, 0xd

    aget-object v1, v0, v1

    move-object v8, v1

    check-cast v8, Landroid/view/View;

    const/16 v1, 0xc

    aget-object v1, v0, v1

    move-object v9, v1

    check-cast v9, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    const/4 v10, 0x1

    aget-object v1, v0, v10

    move-object/from16 v16, v1

    check-cast v16, Landroid/widget/LinearLayout;

    const/4 v1, 0x7

    aget-object v1, v0, v1

    move-object/from16 v17, v1

    check-cast v17, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;

    const/4 v1, 0x5

    aget-object v1, v0, v1

    move-object/from16 v18, v1

    check-cast v18, Landroid/view/View;

    const/4 v1, 0x6

    aget-object v1, v0, v1

    move-object/from16 v19, v1

    check-cast v19, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    const/16 v1, 0xb

    aget-object v1, v0, v1

    check-cast v1, Landroid/widget/LinearLayout;

    const/4 v1, 0x3

    aget-object v1, v0, v1

    move-object/from16 v20, v1

    check-cast v20, Landroid/widget/FrameLayout;

    const/16 v1, 0x9

    aget-object v0, v0, v1

    check-cast v0, Landroid/widget/ImageView;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v10, v16

    move-object/from16 v11, v17

    move-object/from16 v12, v18

    move-object/from16 v13, v19

    move-object/from16 v14, v20

    invoke-direct/range {v0 .. v14}, Lej/a;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/LinearLayout;Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeScrollView;Lcom/samsung/app/honeyspace/edge/appsedge/common/RoundedCornerLayout;Landroid/view/View;Landroid/view/View;Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;Landroid/widget/LinearLayout;Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;Landroid/view/View;Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;Landroid/widget/FrameLayout;)V

    const-wide/16 v0, -0x1

    iput-wide v0, v15, Lej/b;->v:J

    iget-object v0, v15, Lej/a;->e:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v15, Lej/a;->i:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeScrollView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v15, Lej/a;->j:Lcom/samsung/app/honeyspace/edge/appsedge/common/RoundedCornerLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v15, Lej/a;->n:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v15, Lej/a;->o:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v15, Lej/a;->p:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v15, Lej/a;->q:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v15, Lej/a;->r:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    move-object/from16 v0, p2

    invoke-virtual {v15, v0}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    new-instance v0, Lcom/google/android/material/datepicker/s;

    const/4 v1, 0x2

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2, v15}, Lcom/google/android/material/datepicker/s;-><init>(IILjava/lang/Object;)V

    iput-object v0, v15, Lej/b;->t:Lcom/google/android/material/datepicker/s;

    new-instance v0, Lcom/google/android/material/datepicker/s;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v2, v15}, Lcom/google/android/material/datepicker/s;-><init>(IILjava/lang/Object;)V

    iput-object v0, v15, Lej/b;->u:Lcom/google/android/material/datepicker/s;

    invoke-virtual/range {p0 .. p0}, Lej/b;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;)V
    .locals 4

    iput-object p1, p0, Lej/a;->s:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lej/b;->v:J

    const-wide/16 v2, 0x100

    or-long/2addr v0, v2

    iput-wide v0, p0, Lej/b;->v:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x43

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
    .locals 41

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lej/b;->v:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lej/b;->v:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lej/a;->s:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    const-wide/16 v6, 0x3ff

    and-long/2addr v6, v2

    cmp-long v6, v6, v4

    const-wide/16 v7, 0x340

    const/4 v11, 0x4

    const-wide/16 v12, 0x304

    const-wide/16 v14, 0x308

    const-wide/16 v16, 0x310

    const/high16 v18, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const-wide/16 v21, 0x302

    const-wide/16 v23, 0x301

    const-wide/16 v25, 0x320

    const/16 v27, 0x0

    if-eqz v6, :cond_1e

    and-long v28, v2, v23

    cmp-long v6, v28, v4

    if-eqz v6, :cond_2

    if-eqz v0, :cond_0

    iget-object v6, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->R:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    invoke-static {v1, v9, v6}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v6, :cond_1

    invoke-interface {v6}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    :goto_1
    invoke-static {v6}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v6

    goto :goto_2

    :cond_2
    move v6, v9

    :goto_2
    and-long v28, v2, v21

    cmp-long v28, v28, v4

    const/4 v9, 0x1

    const/16 v30, 0x8

    if-eqz v28, :cond_9

    if-eqz v0, :cond_3

    iget-object v10, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->u:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_3

    :cond_3
    const/4 v10, 0x0

    :goto_3
    invoke-static {v1, v9, v10}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v10, :cond_4

    invoke-interface {v10}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Boolean;

    goto :goto_4

    :cond_4
    const/4 v10, 0x0

    :goto_4
    invoke-static {v10}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v10

    if-eqz v28, :cond_6

    if-eqz v10, :cond_5

    const-wide/16 v27, 0x800

    or-long v2, v2, v27

    const-wide/32 v27, 0x8000

    goto :goto_5

    :cond_5
    const-wide/16 v27, 0x400

    or-long v2, v2, v27

    const-wide/16 v27, 0x4000

    :goto_5
    or-long v2, v2, v27

    :cond_6
    if-eqz v10, :cond_7

    move/from16 v27, v18

    goto :goto_6

    :cond_7
    const v27, 0x3e4ccccd    # 0.2f

    :goto_6
    if-eqz v10, :cond_8

    goto :goto_7

    :cond_8
    move/from16 v28, v30

    goto :goto_8

    :cond_9
    const/4 v10, 0x0

    :goto_7
    const/16 v28, 0x0

    :goto_8
    and-long v32, v2, v12

    cmp-long v32, v32, v4

    if-eqz v32, :cond_c

    if-eqz v0, :cond_a

    iget-object v12, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->S:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_9

    :cond_a
    const/4 v12, 0x0

    :goto_9
    const/4 v13, 0x2

    invoke-static {v1, v13, v12}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v12, :cond_b

    invoke-interface {v12}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Boolean;

    goto :goto_a

    :cond_b
    const/4 v12, 0x0

    :goto_a
    invoke-static {v12}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v12

    goto :goto_b

    :cond_c
    const/4 v12, 0x0

    :goto_b
    and-long v34, v2, v14

    cmp-long v13, v34, v4

    if-eqz v13, :cond_e

    if-eqz v0, :cond_d

    iget-object v13, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->N:Landroidx/databinding/ObservableField;

    goto :goto_c

    :cond_d
    const/4 v13, 0x0

    :goto_c
    const/4 v14, 0x3

    invoke-virtual {v1, v14, v13}, Landroidx/databinding/ViewDataBinding;->updateRegistration(ILandroidx/databinding/Observable;)Z

    if-eqz v13, :cond_e

    invoke-virtual {v13}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Loi/a;

    goto :goto_d

    :cond_e
    const/4 v13, 0x0

    :goto_d
    and-long v14, v2, v16

    cmp-long v14, v14, v4

    if-eqz v14, :cond_13

    if-eqz v0, :cond_f

    iget-object v15, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->G:Landroidx/lifecycle/MutableLiveData;

    goto :goto_e

    :cond_f
    const/4 v15, 0x0

    :goto_e
    invoke-virtual {v1, v11, v15}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v15, :cond_10

    invoke-virtual {v15}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Boolean;

    goto :goto_f

    :cond_10
    const/4 v15, 0x0

    :goto_f
    invoke-static {v15}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v15

    if-eqz v14, :cond_12

    if-eqz v15, :cond_11

    const-wide/16 v36, 0x2000

    goto :goto_10

    :cond_11
    const-wide/16 v36, 0x1000

    :goto_10
    or-long v2, v2, v36

    :cond_12
    if-eqz v15, :cond_14

    :cond_13
    const/16 v30, 0x0

    :cond_14
    and-long v14, v2, v25

    cmp-long v14, v14, v4

    if-eqz v14, :cond_17

    if-eqz v0, :cond_15

    iget-object v14, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->E:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_11

    :cond_15
    const/4 v14, 0x0

    :goto_11
    const/4 v15, 0x5

    invoke-static {v1, v15, v14}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v14, :cond_16

    invoke-interface {v14}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    goto :goto_12

    :cond_16
    const/4 v14, 0x0

    :goto_12
    invoke-static {v14}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v14

    goto :goto_13

    :cond_17
    const/4 v14, 0x0

    :goto_13
    and-long v36, v2, v7

    cmp-long v15, v36, v4

    if-eqz v15, :cond_1a

    if-eqz v0, :cond_18

    iget-object v15, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->C:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_14

    :cond_18
    const/4 v15, 0x0

    :goto_14
    const/4 v7, 0x6

    invoke-static {v1, v7, v15}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v15, :cond_19

    invoke-interface {v15}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    goto :goto_15

    :cond_19
    const/4 v7, 0x0

    :goto_15
    invoke-static {v7}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v7

    goto :goto_16

    :cond_1a
    const/4 v7, 0x0

    :goto_16
    const-wide/16 v19, 0x380

    and-long v38, v2, v19

    cmp-long v8, v38, v4

    if-eqz v8, :cond_1d

    if-eqz v0, :cond_1b

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;->y:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_17

    :cond_1b
    const/4 v0, 0x0

    :goto_17
    const/4 v8, 0x7

    invoke-static {v1, v8, v0}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v0, :cond_1c

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    move-object/from16 v31, v0

    goto :goto_18

    :cond_1c
    const/16 v31, 0x0

    :goto_18
    invoke-static/range {v31 .. v31}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v0

    if-ne v0, v9, :cond_1d

    goto :goto_19

    :cond_1d
    const/4 v9, 0x0

    :goto_19
    move/from16 v15, v27

    move/from16 v0, v28

    move/from16 v8, v30

    move/from16 v40, v12

    move v12, v7

    move v7, v9

    move v9, v14

    move-object v14, v13

    move/from16 v13, v40

    goto :goto_1a

    :cond_1e
    move/from16 v15, v27

    const/4 v0, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_1a
    and-long v25, v2, v25

    cmp-long v25, v25, v4

    if-eqz v25, :cond_1f

    iget-object v11, v1, Lej/a;->e:Landroid/widget/FrameLayout;

    invoke-static {v11, v9}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginEnd(Landroid/view/View;I)V

    :cond_1f
    const-wide/16 v26, 0x200

    and-long v26, v2, v26

    cmp-long v9, v26, v4

    if-eqz v9, :cond_20

    iget-object v9, v1, Lej/a;->e:Landroid/widget/FrameLayout;

    iget-object v11, v1, Lej/b;->u:Lcom/google/android/material/datepicker/s;

    invoke-virtual {v9, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v9, v1, Lej/a;->r:Landroid/widget/FrameLayout;

    iget-object v11, v1, Lej/b;->t:Lcom/google/android/material/datepicker/s;

    invoke-virtual {v9, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v9

    const/4 v11, 0x4

    if-lt v9, v11, :cond_20

    iget-object v9, v1, Lej/a;->e:Landroid/widget/FrameLayout;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v1, Lej/a;->e:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f130042

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x20

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v5, v1, Lej/a;->e:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v4, 0x7f130025

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9, v5}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v5, v1, Lej/a;->r:Landroid/widget/FrameLayout;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v1, Lej/a;->r:Landroid/widget/FrameLayout;

    invoke-virtual {v11}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v4, 0x7f1300e5

    invoke-virtual {v11, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x20

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lej/a;->r:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v11, 0x7f130025

    invoke-virtual {v4, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_20
    and-long v4, v2, v23

    const-wide/16 v23, 0x0

    cmp-long v4, v4, v23

    const v5, 0x3ecccccd    # 0.4f

    if-eqz v4, :cond_22

    iget-object v4, v1, Lej/a;->e:Landroid/widget/FrameLayout;

    const-string v9, "view"

    invoke-static {v4, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setEnabled(Z)V

    if-eqz v6, :cond_21

    move/from16 v6, v18

    goto :goto_1b

    :cond_21
    move v6, v5

    :goto_1b
    invoke-virtual {v4, v6}, Landroid/view/View;->setAlpha(F)V

    :cond_22
    and-long v21, v2, v21

    const-wide/16 v23, 0x0

    cmp-long v4, v21, v23

    if-eqz v4, :cond_23

    iget-object v4, v1, Lej/a;->i:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeScrollView;

    invoke-virtual {v4, v10}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeScrollView;->setFromPanel(Z)V

    iget-object v4, v1, Lej/a;->j:Lcom/samsung/app/honeyspace/edge/appsedge/common/RoundedCornerLayout;

    invoke-virtual {v4, v10}, Lcom/samsung/app/honeyspace/edge/appsedge/common/RoundedCornerLayout;->setFromPanel(Z)V

    iget-object v4, v1, Lej/a;->n:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    const/16 v4, 0xb

    if-lt v0, v4, :cond_23

    iget-object v0, v1, Lej/a;->o:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;

    invoke-virtual {v0, v15}, Landroid/view/View;->setAlpha(F)V

    :cond_23
    const-wide/16 v9, 0x380

    and-long/2addr v9, v2

    const-wide/16 v19, 0x0

    cmp-long v0, v9, v19

    if-eqz v0, :cond_24

    iget-object v0, v1, Lej/a;->j:Lcom/samsung/app/honeyspace/edge/appsedge/common/RoundedCornerLayout;

    invoke-virtual {v0, v7}, Lcom/samsung/app/honeyspace/edge/appsedge/common/RoundedCornerLayout;->setSingleColumn(Z)V

    :cond_24
    const-wide/16 v6, 0x308

    and-long/2addr v6, v2

    cmp-long v0, v6, v19

    if-eqz v0, :cond_25

    iget-object v0, v1, Lej/a;->o:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;

    invoke-virtual {v0, v14}, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;->setStyle(Loi/a;)V

    :cond_25
    and-long v6, v2, v16

    cmp-long v0, v6, v19

    if-eqz v0, :cond_26

    iget-object v0, v1, Lej/a;->o:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Lej/a;->q:Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/presentation/AppsEdgeRecyclerView;

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    :cond_26
    const-wide/16 v6, 0x340

    and-long/2addr v6, v2

    cmp-long v0, v6, v19

    if-eqz v0, :cond_27

    iget-object v0, v1, Lej/a;->p:Landroid/view/View;

    invoke-static {v0, v12}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutHeight(Landroid/view/View;I)V

    :cond_27
    const-wide/16 v6, 0x304

    and-long/2addr v2, v6

    cmp-long v0, v2, v19

    if-eqz v0, :cond_29

    iget-object v0, v1, Lej/a;->r:Landroid/widget/FrameLayout;

    const-string v1, "view"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v13}, Landroid/view/View;->setEnabled(Z)V

    if-eqz v13, :cond_28

    move/from16 v5, v18

    :cond_28
    invoke-virtual {v0, v5}, Landroid/view/View;->setAlpha(F)V

    :cond_29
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
    iget-wide v0, p0, Lej/b;->v:J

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
    iput-wide v0, p0, Lej/b;->v:J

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
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_0

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lej/b;->v:J

    const-wide/16 v1, 0x80

    or-long/2addr p1, v1

    iput-wide p1, p0, Lej/b;->v:J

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
    iget-wide p1, p0, Lej/b;->v:J

    const-wide/16 v1, 0x40

    or-long/2addr p1, v1

    iput-wide p1, p0, Lej/b;->v:J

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
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_2

    monitor-enter p0

    :try_start_2
    iget-wide p1, p0, Lej/b;->v:J

    const-wide/16 v1, 0x20

    or-long/2addr p1, v1

    iput-wide p1, p0, Lej/b;->v:J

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
    iget-wide p1, p0, Lej/b;->v:J

    const-wide/16 v1, 0x10

    or-long/2addr p1, v1

    iput-wide p1, p0, Lej/b;->v:J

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
    check-cast p2, Landroidx/databinding/ObservableField;

    if-nez p3, :cond_4

    monitor-enter p0

    :try_start_4
    iget-wide p1, p0, Lej/b;->v:J

    const-wide/16 v1, 0x8

    or-long/2addr p1, v1

    iput-wide p1, p0, Lej/b;->v:J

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
    iget-wide p1, p0, Lej/b;->v:J

    const-wide/16 v1, 0x4

    or-long/2addr p1, v1

    iput-wide p1, p0, Lej/b;->v:J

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
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_6

    monitor-enter p0

    :try_start_6
    iget-wide p1, p0, Lej/b;->v:J

    const-wide/16 v1, 0x2

    or-long/2addr p1, v1

    iput-wide p1, p0, Lej/b;->v:J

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
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_7

    monitor-enter p0

    :try_start_7
    iget-wide p1, p0, Lej/b;->v:J

    const-wide/16 v1, 0x1

    or-long/2addr p1, v1

    iput-wide p1, p0, Lej/b;->v:J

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

    const/16 v0, 0x43

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;

    invoke-virtual {p0, p2}, Lej/b;->c(Lcom/samsung/app/honeyspace/edge/appsedge/ui/panel/viewmodel/AppsEdgeViewModel;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
