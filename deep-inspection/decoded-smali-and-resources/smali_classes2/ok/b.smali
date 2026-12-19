.class public final Lok/b;
.super Lok/a;
.source "SourceFile"

# interfaces
.implements Lpk/a;


# static fields
.field public static final u:Landroid/util/SparseIntArray;


# instance fields
.field public final p:Landroid/widget/FrameLayout;

.field public final q:Landroid/widget/FrameLayout;

.field public final r:Lcom/google/android/material/datepicker/s;

.field public final s:Lcom/google/android/material/datepicker/s;

.field public t:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lok/b;->u:Landroid/util/SparseIntArray;

    const v1, 0x7f0a047b

    const/16 v2, 0xa

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 17

    move-object/from16 v11, p0

    move-object/from16 v12, p2

    sget-object v0, Lok/b;->u:Landroid/util/SparseIntArray;

    const/16 v1, 0xb

    const/4 v13, 0x0

    move-object/from16 v2, p1

    invoke-static {v2, v12, v1, v13, v0}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v14

    const/4 v0, 0x3

    aget-object v0, v14, v0

    move-object v3, v0

    check-cast v3, Landroid/widget/FrameLayout;

    const/4 v0, 0x5

    aget-object v0, v14, v0

    move-object v4, v0

    check-cast v4, Landroid/widget/ImageView;

    const/4 v15, 0x1

    aget-object v0, v14, v15

    move-object v5, v0

    check-cast v5, Landroid/widget/LinearLayout;

    const/4 v0, 0x6

    aget-object v0, v14, v0

    move-object v6, v0

    check-cast v6, Landroid/widget/FrameLayout;

    const/16 v0, 0x8

    aget-object v0, v14, v0

    move-object v7, v0

    check-cast v7, Landroid/widget/ImageView;

    const/16 v10, 0x9

    aget-object v0, v14, v10

    move-object v8, v0

    check-cast v8, Landroid/widget/FrameLayout;

    const/16 v0, 0xa

    aget-object v0, v14, v0

    move-object v9, v0

    check-cast v9, Lcom/samsung/app/honeyspace/edge/fromrecent/presentation/FromRecentSearchView;

    const/4 v1, 0x2

    aget-object v0, v14, v1

    move-object/from16 v16, v0

    check-cast v16, Lcom/samsung/app/honeyspace/edge/fromrecent/presentation/FromRecentTextView;

    move-object/from16 v0, p0

    move v15, v1

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v10, v16

    invoke-direct/range {v0 .. v10}, Lok/a;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;Landroid/widget/ImageView;Landroid/widget/FrameLayout;Lcom/samsung/app/honeyspace/edge/fromrecent/presentation/FromRecentSearchView;Lcom/samsung/app/honeyspace/edge/fromrecent/presentation/FromRecentTextView;)V

    const-wide/16 v0, -0x1

    iput-wide v0, v11, Lok/b;->t:J

    iget-object v0, v11, Lok/a;->e:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Lok/a;->h:Landroid/widget/ImageView;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Lok/a;->i:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x0

    aget-object v0, v14, v0

    check-cast v0, Landroid/widget/FrameLayout;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x4

    aget-object v0, v14, v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, v11, Lok/b;->p:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x7

    aget-object v0, v14, v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, v11, Lok/b;->q:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Lok/a;->j:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Lok/a;->k:Landroid/widget/ImageView;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Lok/a;->l:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Lok/a;->n:Lcom/samsung/app/honeyspace/edge/fromrecent/presentation/FromRecentTextView;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v11, v12}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    new-instance v0, Lcom/google/android/material/datepicker/s;

    const/16 v1, 0x9

    invoke-direct {v0, v15, v1, v11}, Lcom/google/android/material/datepicker/s;-><init>(IILjava/lang/Object;)V

    iput-object v0, v11, Lok/b;->r:Lcom/google/android/material/datepicker/s;

    new-instance v0, Lcom/google/android/material/datepicker/s;

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1, v11}, Lcom/google/android/material/datepicker/s;-><init>(IILjava/lang/Object;)V

    iput-object v0, v11, Lok/b;->s:Lcom/google/android/material/datepicker/s;

    invoke-virtual/range {p0 .. p0}, Lok/b;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;)V
    .locals 4

    iput-object p1, p0, Lok/a;->o:Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lok/b;->t:J

    const-wide/16 v2, 0x100

    or-long/2addr v0, v2

    iput-wide v0, p0, Lok/b;->t:J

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
    .locals 36

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lok/b;->t:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lok/b;->t:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lok/a;->o:Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;

    const-wide/16 v6, 0x3ff

    and-long/2addr v6, v2

    cmp-long v6, v6, v4

    const-wide/16 v10, 0x310

    const-wide/16 v12, 0x304

    const-wide/16 v14, 0x308

    const-wide/16 v16, 0x340

    const/4 v9, 0x0

    const-wide/16 v18, 0x302

    const-wide/16 v20, 0x320

    const-wide/16 v22, 0x301

    if-eqz v6, :cond_1c

    and-long v24, v2, v22

    cmp-long v6, v24, v4

    const/16 v24, 0x0

    if-eqz v6, :cond_6

    if-eqz v0, :cond_0

    iget-object v7, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->w:Landroidx/lifecycle/MutableLiveData;

    goto :goto_0

    :cond_0
    move-object/from16 v7, v24

    :goto_0
    invoke-virtual {v1, v9, v7}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v7, :cond_1

    invoke-virtual {v7}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    goto :goto_1

    :cond_1
    move-object/from16 v7, v24

    :goto_1
    invoke-static {v7}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v7

    if-eqz v6, :cond_3

    if-eqz v7, :cond_2

    const-wide/16 v27, 0x800

    or-long v2, v2, v27

    const-wide/16 v27, 0x2000

    goto :goto_2

    :cond_2
    const-wide/16 v27, 0x400

    or-long v2, v2, v27

    const-wide/16 v27, 0x1000

    :goto_2
    or-long v2, v2, v27

    :cond_3
    const/16 v6, 0x8

    if-eqz v7, :cond_4

    move v8, v9

    goto :goto_3

    :cond_4
    move v8, v6

    :goto_3
    if-eqz v7, :cond_5

    goto :goto_4

    :cond_5
    move v6, v9

    goto :goto_4

    :cond_6
    move v6, v9

    move v8, v6

    :goto_4
    and-long v27, v2, v18

    cmp-long v7, v27, v4

    if-eqz v7, :cond_9

    if-eqz v0, :cond_7

    iget-object v7, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->U:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_5

    :cond_7
    move-object/from16 v7, v24

    :goto_5
    const/4 v9, 0x1

    invoke-static {v1, v9, v7}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v7, :cond_8

    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    goto :goto_6

    :cond_8
    move-object/from16 v7, v24

    :goto_6
    invoke-static {v7}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v7

    goto :goto_7

    :cond_9
    const/4 v7, 0x0

    :goto_7
    and-long v28, v2, v12

    cmp-long v9, v28, v4

    if-eqz v9, :cond_c

    if-eqz v0, :cond_a

    iget-object v9, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->Y:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_8

    :cond_a
    move-object/from16 v9, v24

    :goto_8
    const/4 v12, 0x2

    invoke-static {v1, v12, v9}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v9, :cond_b

    invoke-interface {v9}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    goto :goto_9

    :cond_b
    move-object/from16 v9, v24

    :goto_9
    invoke-static {v9}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v9

    goto :goto_a

    :cond_c
    const/4 v9, 0x0

    :goto_a
    and-long v12, v2, v14

    cmp-long v12, v12, v4

    if-eqz v12, :cond_f

    if-eqz v0, :cond_d

    iget-object v12, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->M:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_b

    :cond_d
    move-object/from16 v12, v24

    :goto_b
    const/4 v13, 0x3

    invoke-static {v1, v13, v12}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v12, :cond_e

    invoke-interface {v12}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    goto :goto_c

    :cond_e
    move-object/from16 v12, v24

    :goto_c
    invoke-static {v12}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v12

    goto :goto_d

    :cond_f
    const/4 v12, 0x0

    :goto_d
    and-long v30, v2, v10

    cmp-long v13, v30, v4

    if-eqz v13, :cond_12

    if-eqz v0, :cond_10

    iget-object v13, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->W:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_e

    :cond_10
    move-object/from16 v13, v24

    :goto_e
    const/4 v14, 0x4

    invoke-static {v1, v14, v13}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v13, :cond_11

    invoke-interface {v13}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    goto :goto_f

    :cond_11
    move-object/from16 v13, v24

    :goto_f
    invoke-static {v13}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v13

    goto :goto_10

    :cond_12
    const/4 v13, 0x0

    :goto_10
    and-long v14, v2, v20

    cmp-long v14, v14, v4

    if-eqz v14, :cond_15

    if-eqz v0, :cond_13

    iget-object v14, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->S:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_11

    :cond_13
    move-object/from16 v14, v24

    :goto_11
    const/4 v15, 0x5

    invoke-static {v1, v15, v14}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v14, :cond_14

    invoke-interface {v14}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    goto :goto_12

    :cond_14
    move-object/from16 v14, v24

    :goto_12
    invoke-static {v14}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v14

    goto :goto_13

    :cond_15
    const/4 v14, 0x0

    :goto_13
    and-long v32, v2, v16

    cmp-long v15, v32, v4

    if-eqz v15, :cond_18

    if-eqz v0, :cond_16

    iget-object v15, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->O:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_14

    :cond_16
    move-object/from16 v15, v24

    :goto_14
    const/4 v10, 0x6

    invoke-static {v1, v10, v15}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v15, :cond_17

    invoke-interface {v15}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    goto :goto_15

    :cond_17
    move-object/from16 v10, v24

    :goto_15
    invoke-static {v10}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v10

    goto :goto_16

    :cond_18
    const/4 v10, 0x0

    :goto_16
    const-wide/16 v25, 0x380

    and-long v34, v2, v25

    cmp-long v11, v34, v4

    if-eqz v11, :cond_1b

    if-eqz v0, :cond_19

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;->Q:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_17

    :cond_19
    move-object/from16 v0, v24

    :goto_17
    const/4 v11, 0x7

    invoke-static {v1, v11, v0}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v0, :cond_1a

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v24, v0

    check-cast v24, Ljava/lang/Float;

    :cond_1a
    invoke-static/range {v24 .. v24}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v0

    move v11, v0

    move v0, v9

    move v9, v14

    goto :goto_18

    :cond_1b
    move v0, v9

    move v9, v14

    const/4 v11, 0x0

    goto :goto_18

    :cond_1c
    const/4 v0, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_18
    const-wide/16 v14, 0x200

    and-long/2addr v14, v2

    cmp-long v14, v14, v4

    if-eqz v14, :cond_1d

    iget-object v14, v1, Lok/a;->e:Landroid/widget/FrameLayout;

    iget-object v15, v1, Lok/b;->s:Lcom/google/android/material/datepicker/s;

    invoke-virtual {v14, v15}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v14, v1, Lok/a;->j:Landroid/widget/FrameLayout;

    iget-object v15, v1, Lok/b;->r:Lcom/google/android/material/datepicker/s;

    invoke-virtual {v14, v15}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1d
    and-long v14, v2, v20

    cmp-long v14, v14, v4

    if-eqz v14, :cond_1e

    iget-object v14, v1, Lok/a;->e:Landroid/widget/FrameLayout;

    invoke-static {v14, v9}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutWidth(Landroid/view/View;I)V

    iget-object v14, v1, Lok/a;->j:Landroid/widget/FrameLayout;

    invoke-static {v14, v9}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutWidth(Landroid/view/View;I)V

    :cond_1e
    const-wide/16 v14, 0x310

    and-long/2addr v14, v2

    cmp-long v9, v14, v4

    if-eqz v9, :cond_1f

    iget-object v9, v1, Lok/a;->h:Landroid/widget/ImageView;

    invoke-static {v9, v13}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutWidth(Landroid/view/View;I)V

    iget-object v9, v1, Lok/a;->h:Landroid/widget/ImageView;

    invoke-static {v9, v13}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutHeight(Landroid/view/View;I)V

    iget-object v9, v1, Lok/a;->k:Landroid/widget/ImageView;

    invoke-static {v9, v13}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutWidth(Landroid/view/View;I)V

    iget-object v9, v1, Lok/a;->k:Landroid/widget/ImageView;

    invoke-static {v9, v13}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutHeight(Landroid/view/View;I)V

    :cond_1f
    const-wide/16 v13, 0x304

    and-long/2addr v13, v2

    cmp-long v9, v13, v4

    if-eqz v9, :cond_20

    iget-object v9, v1, Lok/a;->h:Landroid/widget/ImageView;

    invoke-static {v9, v0}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginStart(Landroid/view/View;I)V

    iget-object v9, v1, Lok/a;->h:Landroid/widget/ImageView;

    invoke-static {v9, v0}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginEnd(Landroid/view/View;I)V

    iget-object v9, v1, Lok/a;->k:Landroid/widget/ImageView;

    invoke-static {v9, v0}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginStart(Landroid/view/View;I)V

    iget-object v9, v1, Lok/a;->k:Landroid/widget/ImageView;

    invoke-static {v9, v0}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginEnd(Landroid/view/View;I)V

    :cond_20
    and-long v13, v2, v22

    cmp-long v0, v13, v4

    if-eqz v0, :cond_21

    iget-object v0, v1, Lok/a;->i:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Lok/a;->l:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    :cond_21
    const-wide/16 v8, 0x308

    and-long/2addr v8, v2

    cmp-long v0, v8, v4

    if-eqz v0, :cond_22

    iget-object v0, v1, Lok/a;->i:Landroid/widget/LinearLayout;

    invoke-static {v0, v12}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutHeight(Landroid/view/View;I)V

    iget-object v0, v1, Lok/a;->l:Landroid/widget/FrameLayout;

    invoke-static {v0, v12}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutHeight(Landroid/view/View;I)V

    :cond_22
    and-long v8, v2, v16

    cmp-long v0, v8, v4

    if-eqz v0, :cond_23

    iget-object v0, v1, Lok/a;->i:Landroid/widget/LinearLayout;

    invoke-static {v0, v10}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginTop(Landroid/view/View;I)V

    iget-object v0, v1, Lok/a;->l:Landroid/widget/FrameLayout;

    invoke-static {v0, v10}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginTop(Landroid/view/View;I)V

    :cond_23
    and-long v8, v2, v18

    cmp-long v0, v8, v4

    if-eqz v0, :cond_24

    iget-object v0, v1, Lok/b;->p:Landroid/widget/FrameLayout;

    invoke-static {v0, v7}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutWidth(Landroid/view/View;I)V

    iget-object v0, v1, Lok/b;->p:Landroid/widget/FrameLayout;

    invoke-static {v0, v7}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutHeight(Landroid/view/View;I)V

    iget-object v0, v1, Lok/b;->q:Landroid/widget/FrameLayout;

    invoke-static {v0, v7}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutWidth(Landroid/view/View;I)V

    iget-object v0, v1, Lok/b;->q:Landroid/widget/FrameLayout;

    invoke-static {v0, v7}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutHeight(Landroid/view/View;I)V

    :cond_24
    const-wide/16 v6, 0x380

    and-long/2addr v2, v6

    cmp-long v0, v2, v4

    if-eqz v0, :cond_25

    iget-object v0, v1, Lok/a;->n:Lcom/samsung/app/honeyspace/edge/fromrecent/presentation/FromRecentTextView;

    invoke-static {v0, v11}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setTextSize(Landroid/widget/TextView;F)V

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
    iget-wide v0, p0, Lok/b;->t:J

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
    iput-wide v0, p0, Lok/b;->t:J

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
    iget-wide p1, p0, Lok/b;->t:J

    const-wide/16 v1, 0x80

    or-long/2addr p1, v1

    iput-wide p1, p0, Lok/b;->t:J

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
    iget-wide p1, p0, Lok/b;->t:J

    const-wide/16 v1, 0x40

    or-long/2addr p1, v1

    iput-wide p1, p0, Lok/b;->t:J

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
    iget-wide p1, p0, Lok/b;->t:J

    const-wide/16 v1, 0x20

    or-long/2addr p1, v1

    iput-wide p1, p0, Lok/b;->t:J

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
    iget-wide p1, p0, Lok/b;->t:J

    const-wide/16 v1, 0x10

    or-long/2addr p1, v1

    iput-wide p1, p0, Lok/b;->t:J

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
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_4

    monitor-enter p0

    :try_start_4
    iget-wide p1, p0, Lok/b;->t:J

    const-wide/16 v1, 0x8

    or-long/2addr p1, v1

    iput-wide p1, p0, Lok/b;->t:J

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
    iget-wide p1, p0, Lok/b;->t:J

    const-wide/16 v1, 0x4

    or-long/2addr p1, v1

    iput-wide p1, p0, Lok/b;->t:J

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
    iget-wide p1, p0, Lok/b;->t:J

    const-wide/16 v1, 0x2

    or-long/2addr p1, v1

    iput-wide p1, p0, Lok/b;->t:J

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
    iget-wide p1, p0, Lok/b;->t:J

    const-wide/16 v1, 0x1

    or-long/2addr p1, v1

    iput-wide p1, p0, Lok/b;->t:J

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

    check-cast p2, Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;

    invoke-virtual {p0, p2}, Lok/b;->c(Lcom/samsung/app/honeyspace/edge/fromrecent/viewmodel/FromRecentViewModel;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
