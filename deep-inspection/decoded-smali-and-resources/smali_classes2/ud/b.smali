.class public final Lud/b;
.super Lud/a;
.source "SourceFile"

# interfaces
.implements Lwd/a;


# static fields
.field public static final y:Landroid/util/SparseIntArray;


# instance fields
.field public final w:Lcom/google/android/material/datepicker/s;

.field public x:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lud/b;->y:Landroid/util/SparseIntArray;

    const v1, 0x7f0a05e1

    const/16 v2, 0xc

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a01b5

    const/16 v2, 0xd

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a022b

    const/16 v2, 0xe

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 19

    move-object/from16 v15, p0

    move-object/from16 v14, p2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    sget-object v3, Lud/b;->y:Landroid/util/SparseIntArray;

    const/16 v4, 0xf

    const/4 v13, 0x0

    move-object/from16 v5, p1

    invoke-static {v5, v14, v4, v13, v3}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v17

    const/4 v12, 0x5

    aget-object v3, v17, v12

    check-cast v3, Landroid/widget/LinearLayout;

    const/16 v4, 0xd

    aget-object v4, v17, v4

    check-cast v4, Landroid/widget/ImageView;

    const/4 v5, 0x4

    aget-object v5, v17, v5

    check-cast v5, Landroid/widget/ImageView;

    const/16 v6, 0xe

    aget-object v6, v17, v6

    check-cast v6, Landroid/widget/LinearLayout;

    const/4 v11, 0x1

    aget-object v7, v17, v11

    check-cast v7, Landroid/widget/FrameLayout;

    const/4 v8, 0x2

    aget-object v8, v17, v8

    check-cast v8, Landroid/widget/FrameLayout;

    const/4 v9, 0x6

    aget-object v9, v17, v9

    check-cast v9, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    const/16 v10, 0x9

    aget-object v10, v17, v10

    check-cast v10, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    const/16 v16, 0x7

    aget-object v16, v17, v16

    check-cast v16, Landroid/widget/FrameLayout;

    move-object/from16 v11, v16

    const/16 v16, 0x8

    aget-object v16, v17, v16

    check-cast v16, Landroid/widget/FrameLayout;

    move-object/from16 v12, v16

    const/16 v16, 0x3

    aget-object v16, v17, v16

    check-cast v16, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    move-object/from16 v13, v16

    const/16 v16, 0xb

    aget-object v16, v17, v16

    check-cast v16, Landroid/view/View;

    move-object/from16 v14, v16

    const/16 v16, 0xa

    aget-object v16, v17, v16

    check-cast v16, Landroid/view/View;

    move-object/from16 v15, v16

    const/16 v16, 0xc

    aget-object v16, v17, v16

    check-cast v16, Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarRoot;

    const/16 v18, 0x0

    aget-object v17, v17, v18

    check-cast v17, Landroid/widget/FrameLayout;

    invoke-direct/range {v0 .. v17}, Lud/a;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;Landroid/view/View;Landroid/view/View;Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarRoot;Landroid/widget/FrameLayout;)V

    const-wide/16 v0, -0x1

    move-object/from16 v2, p0

    iput-wide v0, v2, Lud/b;->x:J

    iget-object v0, v2, Lud/a;->e:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v2, Lud/a;->i:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v2, Lud/a;->k:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v2, Lud/a;->l:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v2, Lud/a;->m:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v2, Lud/a;->n:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v2, Lud/a;->o:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v2, Lud/a;->p:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v2, Lud/a;->q:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v2, Lud/a;->r:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v2, Lud/a;->s:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v2, Lud/a;->u:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    move-object/from16 v0, p2

    invoke-virtual {v2, v0}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    new-instance v0, Lcom/google/android/material/datepicker/s;

    const/4 v1, 0x5

    const/4 v3, 0x1

    invoke-direct {v0, v3, v1, v2}, Lcom/google/android/material/datepicker/s;-><init>(IILjava/lang/Object;)V

    iput-object v0, v2, Lud/b;->w:Lcom/google/android/material/datepicker/s;

    invoke-virtual/range {p0 .. p0}, Lud/b;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;)V
    .locals 4

    iput-object p1, p0, Lud/a;->v:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lud/b;->x:J

    const-wide/32 v2, 0x400000

    or-long/2addr v0, v2

    iput-wide v0, p0, Lud/b;->x:J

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
    .locals 86

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lud/b;->x:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lud/b;->x:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lud/a;->v:Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    const-wide/32 v6, 0xffffff

    and-long/2addr v6, v2

    cmp-long v6, v6, v4

    const-wide/32 v15, 0xc00008

    const-wide/32 v17, 0xc00004

    const-wide/32 v19, 0xc20000

    const-wide/32 v21, 0xc00800

    const-wide/32 v23, 0xc04000

    const-wide/32 v25, 0xc10000

    const-wide/32 v29, 0xc00002

    const/4 v12, 0x1

    const/4 v7, 0x0

    const-wide/32 v33, 0xc00001

    const-wide/32 v35, 0xc80000

    const-wide/32 v37, 0xc00080

    const-wide/32 v39, 0xc40000

    const-wide/32 v41, 0xc00100

    const-wide/32 v43, 0xc02000

    const-wide/32 v45, 0xc00000

    const-wide/32 v47, 0xc00400

    const-wide/32 v49, 0xc00020

    const-wide/32 v51, 0xc00010

    const-wide/32 v53, 0x1000000

    const-wide/32 v55, 0xd01000

    if-eqz v6, :cond_47

    and-long v57, v2, v51

    cmp-long v6, v57, v4

    if-eqz v6, :cond_2

    if-eqz v0, :cond_0

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->E:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    const/4 v8, 0x4

    invoke-static {v1, v8, v6}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v6, :cond_1

    invoke-interface {v6}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    :goto_1
    invoke-static {v6}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v6

    goto :goto_2

    :cond_2
    move v6, v7

    :goto_2
    and-long v58, v2, v49

    cmp-long v8, v58, v4

    if-eqz v8, :cond_5

    if-eqz v0, :cond_3

    iget-object v8, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->s:Landroidx/lifecycle/MutableLiveData;

    goto :goto_3

    :cond_3
    const/4 v8, 0x0

    :goto_3
    const/4 v9, 0x5

    invoke-virtual {v1, v9, v8}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v8, :cond_4

    invoke-virtual {v8}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    goto :goto_4

    :cond_4
    const/4 v8, 0x0

    :goto_4
    invoke-static {v8}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v8

    goto :goto_5

    :cond_5
    move v8, v7

    :goto_5
    and-long v9, v2, v47

    cmp-long v9, v9, v4

    if-eqz v9, :cond_8

    if-eqz v0, :cond_6

    iget-object v9, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->C:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_6

    :cond_6
    const/4 v9, 0x0

    :goto_6
    const/16 v10, 0xa

    invoke-static {v1, v10, v9}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v9, :cond_7

    invoke-interface {v9}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    goto :goto_7

    :cond_7
    const/4 v9, 0x0

    :goto_7
    invoke-static {v9}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v9

    goto :goto_8

    :cond_8
    move v9, v7

    :goto_8
    and-long v60, v2, v43

    cmp-long v10, v60, v4

    if-eqz v10, :cond_b

    if-eqz v0, :cond_9

    iget-object v10, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->d0:Landroidx/databinding/ObservableField;

    goto :goto_9

    :cond_9
    const/4 v10, 0x0

    :goto_9
    const/16 v11, 0xd

    invoke-virtual {v1, v11, v10}, Landroidx/databinding/ViewDataBinding;->updateRegistration(ILandroidx/databinding/Observable;)Z

    if-eqz v10, :cond_a

    invoke-virtual {v10}, Landroidx/databinding/ObservableField;->get()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    goto :goto_a

    :cond_a
    const/4 v10, 0x0

    :goto_a
    invoke-static {v10}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v10

    goto :goto_b

    :cond_b
    move v10, v7

    :goto_b
    const-wide/32 v61, 0xe3cbcf

    and-long v61, v2, v61

    cmp-long v11, v61, v4

    if-eqz v11, :cond_38

    if-eqz v0, :cond_c

    iget-object v11, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->q:Lvd/d;

    goto :goto_c

    :cond_c
    const/4 v11, 0x0

    :goto_c
    and-long v61, v2, v33

    cmp-long v61, v61, v4

    if-eqz v61, :cond_f

    if-eqz v11, :cond_d

    invoke-virtual {v11}, Lvd/d;->G()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v61

    move-object/from16 v13, v61

    goto :goto_d

    :cond_d
    const/4 v13, 0x0

    :goto_d
    invoke-static {v1, v7, v13}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v13, :cond_e

    invoke-interface {v13}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    goto :goto_e

    :cond_e
    const/4 v13, 0x0

    :goto_e
    invoke-static {v13}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v13

    goto :goto_f

    :cond_f
    move v13, v7

    :goto_f
    and-long v63, v2, v29

    cmp-long v14, v63, v4

    if-eqz v14, :cond_12

    if-eqz v11, :cond_10

    invoke-virtual {v11}, Lvd/d;->N()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v14

    goto :goto_10

    :cond_10
    const/4 v14, 0x0

    :goto_10
    invoke-static {v1, v12, v14}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v14, :cond_11

    invoke-interface {v14}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    goto :goto_11

    :cond_11
    const/4 v14, 0x0

    :goto_11
    invoke-static {v14}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v14

    goto :goto_12

    :cond_12
    move v14, v7

    :goto_12
    and-long v63, v2, v17

    cmp-long v63, v63, v4

    if-eqz v63, :cond_15

    if-eqz v11, :cond_13

    invoke-virtual {v11}, Lvd/d;->H()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v63

    move-object/from16 v7, v63

    goto :goto_13

    :cond_13
    const/4 v7, 0x0

    :goto_13
    const/4 v12, 0x2

    invoke-static {v1, v12, v7}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v7, :cond_14

    invoke-interface {v7}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    goto :goto_14

    :cond_14
    const/4 v7, 0x0

    :goto_14
    invoke-static {v7}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v7

    goto :goto_15

    :cond_15
    const/4 v7, 0x0

    :goto_15
    and-long v65, v2, v15

    cmp-long v12, v65, v4

    if-eqz v12, :cond_18

    if-eqz v11, :cond_16

    invoke-virtual {v11}, Lvd/d;->M()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v12

    goto :goto_16

    :cond_16
    const/4 v12, 0x0

    :goto_16
    const/4 v15, 0x3

    invoke-static {v1, v15, v12}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v12, :cond_17

    invoke-interface {v12}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    goto :goto_17

    :cond_17
    const/4 v12, 0x0

    :goto_17
    invoke-static {v12}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v12

    goto :goto_18

    :cond_18
    const/4 v12, 0x0

    :goto_18
    and-long v15, v2, v45

    cmp-long v15, v15, v4

    if-eqz v15, :cond_19

    if-eqz v11, :cond_19

    invoke-virtual {v11}, Lvd/d;->P()I

    move-result v15

    invoke-virtual {v11}, Lvd/d;->x()I

    move-result v16

    invoke-virtual {v11}, Lvd/d;->O()I

    move-result v67

    invoke-virtual {v11}, Lvd/d;->w()I

    move-result v68

    const-wide/32 v61, 0xc00040

    goto :goto_19

    :cond_19
    const/4 v15, 0x0

    const/16 v16, 0x0

    const-wide/32 v61, 0xc00040

    const/16 v67, 0x0

    const/16 v68, 0x0

    :goto_19
    and-long v69, v2, v61

    cmp-long v69, v69, v4

    if-eqz v69, :cond_1c

    if-eqz v11, :cond_1a

    invoke-virtual {v11}, Lvd/d;->S()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v69

    move-object/from16 v4, v69

    goto :goto_1a

    :cond_1a
    const/4 v4, 0x0

    :goto_1a
    const/4 v5, 0x6

    invoke-static {v1, v5, v4}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v4, :cond_1b

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    goto :goto_1b

    :cond_1b
    const/4 v4, 0x0

    :goto_1b
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v4

    goto :goto_1c

    :cond_1c
    const/4 v4, 0x0

    :goto_1c
    and-long v71, v2, v37

    const-wide/16 v69, 0x0

    cmp-long v5, v71, v69

    if-eqz v5, :cond_1f

    if-eqz v11, :cond_1d

    invoke-virtual {v11}, Lvd/d;->t()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v5

    move/from16 v71, v4

    goto :goto_1d

    :cond_1d
    move/from16 v71, v4

    const/4 v5, 0x0

    :goto_1d
    const/4 v4, 0x7

    invoke-static {v1, v4, v5}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v5, :cond_1e

    invoke-interface {v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    goto :goto_1e

    :cond_1e
    const/4 v4, 0x0

    :goto_1e
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v4

    goto :goto_1f

    :cond_1f
    move/from16 v71, v4

    const/4 v4, 0x0

    :goto_1f
    and-long v72, v2, v41

    const-wide/16 v69, 0x0

    cmp-long v5, v72, v69

    if-eqz v5, :cond_22

    if-eqz v11, :cond_20

    invoke-virtual {v11}, Lvd/d;->u()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v5

    move/from16 v60, v4

    const/16 v4, 0x8

    goto :goto_20

    :cond_20
    move/from16 v60, v4

    const/16 v4, 0x8

    const/4 v5, 0x0

    :goto_20
    invoke-static {v1, v4, v5}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v5, :cond_21

    invoke-interface {v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    goto :goto_21

    :cond_21
    const/4 v5, 0x0

    :goto_21
    invoke-static {v5}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v5

    goto :goto_22

    :cond_22
    move/from16 v60, v4

    const/16 v4, 0x8

    const/4 v5, 0x0

    :goto_22
    const-wide/32 v58, 0xc00200

    and-long v72, v2, v58

    const-wide/16 v69, 0x0

    cmp-long v72, v72, v69

    if-eqz v72, :cond_25

    if-eqz v11, :cond_23

    invoke-virtual {v11}, Lvd/d;->Q()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v72

    move/from16 v73, v5

    move-object/from16 v4, v72

    goto :goto_23

    :cond_23
    move/from16 v73, v5

    const/4 v4, 0x0

    :goto_23
    const/16 v5, 0x9

    invoke-static {v1, v5, v4}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v4, :cond_24

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    goto :goto_24

    :cond_24
    const/4 v4, 0x0

    :goto_24
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v4

    goto :goto_25

    :cond_25
    move/from16 v73, v5

    const/4 v4, 0x0

    :goto_25
    and-long v74, v2, v21

    const-wide/16 v69, 0x0

    cmp-long v5, v74, v69

    if-eqz v5, :cond_28

    if-eqz v11, :cond_26

    invoke-virtual {v11}, Lvd/d;->p()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v5

    move/from16 v74, v4

    goto :goto_26

    :cond_26
    move/from16 v74, v4

    const/4 v5, 0x0

    :goto_26
    const/16 v4, 0xb

    invoke-static {v1, v4, v5}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v5, :cond_27

    invoke-interface {v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    goto :goto_27

    :cond_27
    const/4 v4, 0x0

    :goto_27
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v4

    goto :goto_28

    :cond_28
    move/from16 v74, v4

    const/4 v4, 0x0

    :goto_28
    and-long v75, v2, v23

    const-wide/16 v69, 0x0

    cmp-long v5, v75, v69

    if-eqz v5, :cond_2b

    if-eqz v11, :cond_29

    invoke-virtual {v11}, Lvd/d;->s()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v5

    move/from16 v75, v4

    goto :goto_29

    :cond_29
    move/from16 v75, v4

    const/4 v5, 0x0

    :goto_29
    const/16 v4, 0xe

    invoke-static {v1, v4, v5}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v5, :cond_2a

    invoke-interface {v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    goto :goto_2a

    :cond_2a
    const/4 v4, 0x0

    :goto_2a
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v4

    goto :goto_2b

    :cond_2b
    move/from16 v75, v4

    const/4 v4, 0x0

    :goto_2b
    const-wide/32 v31, 0xc08000

    and-long v76, v2, v31

    const-wide/16 v69, 0x0

    cmp-long v5, v76, v69

    if-eqz v5, :cond_2e

    if-eqz v11, :cond_2c

    invoke-virtual {v11}, Lvd/d;->R()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v5

    move/from16 v76, v4

    goto :goto_2c

    :cond_2c
    move/from16 v76, v4

    const/4 v5, 0x0

    :goto_2c
    const/16 v4, 0xf

    invoke-static {v1, v4, v5}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v5, :cond_2d

    invoke-interface {v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    goto :goto_2d

    :cond_2d
    const/4 v4, 0x0

    :goto_2d
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v4

    goto :goto_2e

    :cond_2e
    move/from16 v76, v4

    const/4 v4, 0x0

    :goto_2e
    and-long v77, v2, v25

    const-wide/16 v69, 0x0

    cmp-long v5, v77, v69

    if-eqz v5, :cond_31

    if-eqz v11, :cond_2f

    invoke-virtual {v11}, Lvd/d;->n()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v5

    move/from16 v77, v4

    goto :goto_2f

    :cond_2f
    move/from16 v77, v4

    const/4 v5, 0x0

    :goto_2f
    const/16 v4, 0x10

    invoke-static {v1, v4, v5}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v5, :cond_30

    invoke-interface {v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    goto :goto_30

    :cond_30
    const/4 v4, 0x0

    :goto_30
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v4

    goto :goto_31

    :cond_31
    move/from16 v77, v4

    const/4 v4, 0x0

    :goto_31
    and-long v78, v2, v19

    const-wide/16 v69, 0x0

    cmp-long v5, v78, v69

    if-eqz v5, :cond_34

    if-eqz v11, :cond_32

    invoke-virtual {v11}, Lvd/d;->B()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v5

    move/from16 v78, v4

    goto :goto_32

    :cond_32
    move/from16 v78, v4

    const/4 v5, 0x0

    :goto_32
    const/16 v4, 0x11

    invoke-static {v1, v4, v5}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v5, :cond_33

    invoke-interface {v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    goto :goto_33

    :cond_33
    const/4 v4, 0x0

    :goto_33
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v4

    goto :goto_34

    :cond_34
    move/from16 v78, v4

    const/4 v4, 0x0

    :goto_34
    const-wide/32 v27, 0xe00000

    and-long v79, v2, v27

    const-wide/16 v69, 0x0

    cmp-long v5, v79, v69

    if-eqz v5, :cond_37

    if-eqz v11, :cond_35

    invoke-virtual {v11}, Lvd/d;->T()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v5

    goto :goto_35

    :cond_35
    const/4 v5, 0x0

    :goto_35
    const/16 v11, 0x15

    invoke-static {v1, v11, v5}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v5, :cond_36

    invoke-interface {v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    goto :goto_36

    :cond_36
    const/4 v5, 0x0

    :goto_36
    invoke-static {v5}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v5

    move v11, v7

    move v7, v5

    move v5, v4

    move/from16 v4, v60

    goto :goto_37

    :cond_37
    move v5, v4

    move v11, v7

    move/from16 v4, v60

    const/4 v7, 0x0

    goto :goto_37

    :cond_38
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v67, 0x0

    const/16 v68, 0x0

    const/16 v71, 0x0

    const/16 v73, 0x0

    const/16 v74, 0x0

    const/16 v75, 0x0

    const/16 v76, 0x0

    const/16 v77, 0x0

    const/16 v78, 0x0

    :goto_37
    and-long v79, v2, v39

    const-wide/16 v69, 0x0

    cmp-long v60, v79, v69

    if-eqz v60, :cond_3d

    if-eqz v0, :cond_39

    move/from16 v79, v4

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->Z:Lkotlinx/coroutines/flow/StateFlow;

    move/from16 v80, v5

    goto :goto_38

    :cond_39
    move/from16 v79, v4

    move/from16 v80, v5

    const/4 v4, 0x0

    :goto_38
    const/16 v5, 0x12

    invoke-static {v1, v5, v4}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v4, :cond_3a

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    goto :goto_39

    :cond_3a
    const/4 v4, 0x0

    :goto_39
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v4

    if-eqz v60, :cond_3c

    if-eqz v4, :cond_3b

    const-wide/32 v81, 0x20000000

    goto :goto_3a

    :cond_3b
    const-wide/32 v81, 0x10000000

    :goto_3a
    or-long v2, v2, v81

    :cond_3c
    if-eqz v4, :cond_3e

    iget-object v4, v1, Lud/a;->q:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f080114

    invoke-static {v4, v5}, Lk9/c;->E(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    goto :goto_3b

    :cond_3d
    move/from16 v79, v4

    move/from16 v80, v5

    :cond_3e
    const/4 v4, 0x0

    :goto_3b
    and-long v81, v2, v35

    const-wide/16 v69, 0x0

    cmp-long v5, v81, v69

    if-eqz v5, :cond_41

    if-eqz v0, :cond_3f

    iget-object v5, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->c0:Landroidx/lifecycle/MutableLiveData;

    move-object/from16 v60, v4

    goto :goto_3c

    :cond_3f
    move-object/from16 v60, v4

    const/4 v5, 0x0

    :goto_3c
    const/16 v4, 0x13

    invoke-virtual {v1, v4, v5}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v5, :cond_40

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    goto :goto_3d

    :cond_40
    const/4 v4, 0x0

    :goto_3d
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v4

    goto :goto_3e

    :cond_41
    move-object/from16 v60, v4

    const/4 v4, 0x0

    :goto_3e
    and-long v81, v2, v55

    const-wide/16 v69, 0x0

    cmp-long v5, v81, v69

    if-eqz v5, :cond_45

    if-eqz v0, :cond_42

    move/from16 v81, v4

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->p:Lkotlinx/coroutines/flow/StateFlow;

    move/from16 v82, v6

    goto :goto_3f

    :cond_42
    move/from16 v81, v4

    move/from16 v82, v6

    const/4 v4, 0x0

    :goto_3f
    const/16 v6, 0x14

    invoke-static {v1, v6, v4}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v4, :cond_43

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    goto :goto_40

    :cond_43
    const/4 v4, 0x0

    :goto_40
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v4

    if-eqz v5, :cond_46

    if-eqz v4, :cond_44

    const-wide/32 v5, 0x2000000

    or-long/2addr v2, v5

    goto :goto_41

    :cond_44
    or-long v2, v2, v53

    goto :goto_41

    :cond_45
    move/from16 v81, v4

    move/from16 v82, v6

    const/4 v4, 0x0

    :cond_46
    :goto_41
    move/from16 v83, v71

    move/from16 v6, v73

    move/from16 v84, v74

    move/from16 v85, v77

    move/from16 v5, v79

    move/from16 v74, v81

    move/from16 v77, v10

    move/from16 v71, v12

    move/from16 v73, v14

    move v10, v15

    move/from16 v15, v67

    move/from16 v12, v68

    move/from16 v14, v76

    move/from16 v67, v7

    move/from16 v76, v11

    move/from16 v7, v16

    move-object/from16 v68, v60

    move/from16 v16, v82

    move v11, v8

    move/from16 v60, v9

    move/from16 v9, v75

    move/from16 v8, v80

    move/from16 v75, v13

    move/from16 v13, v78

    goto :goto_42

    :cond_47
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v60, 0x0

    const/16 v67, 0x0

    const/16 v68, 0x0

    const/16 v71, 0x0

    const/16 v73, 0x0

    const/16 v74, 0x0

    const/16 v75, 0x0

    const/16 v76, 0x0

    const/16 v77, 0x0

    const/16 v83, 0x0

    const/16 v84, 0x0

    const/16 v85, 0x0

    :goto_42
    and-long v53, v2, v53

    const-wide/16 v69, 0x0

    cmp-long v53, v53, v69

    if-eqz v53, :cond_4a

    if-eqz v0, :cond_48

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->b0:Lkotlinx/coroutines/flow/StateFlow;

    move/from16 v53, v8

    goto :goto_43

    :cond_48
    move/from16 v53, v8

    const/4 v0, 0x0

    :goto_43
    const/16 v8, 0xc

    invoke-static {v1, v8, v0}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v0, :cond_49

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/lang/Boolean;

    goto :goto_44

    :cond_49
    const/4 v8, 0x0

    :goto_44
    invoke-static {v8}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v0

    const/4 v8, 0x1

    xor-int/2addr v0, v8

    goto :goto_45

    :cond_4a
    move/from16 v53, v8

    const/4 v8, 0x1

    const/4 v0, 0x0

    :goto_45
    and-long v78, v2, v55

    const-wide/16 v69, 0x0

    cmp-long v54, v78, v69

    if-eqz v54, :cond_4f

    if-eqz v4, :cond_4b

    move v0, v8

    :cond_4b
    if-eqz v54, :cond_4d

    if-eqz v0, :cond_4c

    const-wide/32 v78, 0x8000000

    goto :goto_46

    :cond_4c
    const-wide/32 v78, 0x4000000

    :goto_46
    or-long v2, v2, v78

    :cond_4d
    if-eqz v0, :cond_4e

    const/16 v63, 0x0

    goto :goto_47

    :cond_4e
    const/16 v63, 0x8

    :goto_47
    move/from16 v0, v63

    goto :goto_48

    :cond_4f
    const/4 v0, 0x0

    :goto_48
    and-long v49, v2, v49

    const-wide/16 v63, 0x0

    cmp-long v4, v49, v63

    if-eqz v4, :cond_50

    iget-object v4, v1, Lud/a;->e:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v11}, Landroid/view/View;->setVisibility(I)V

    :cond_50
    and-long v45, v2, v45

    cmp-long v4, v45, v63

    if-eqz v4, :cond_51

    iget-object v4, v1, Lud/a;->e:Landroid/widget/LinearLayout;

    invoke-static {v4, v12}, Lt5/f;->B(Landroid/widget/LinearLayout;I)V

    iget-object v4, v1, Lud/a;->e:Landroid/widget/LinearLayout;

    invoke-static {v4, v12}, Lt5/f;->C(Landroid/view/ViewGroup;I)V

    iget-object v4, v1, Lud/a;->e:Landroid/widget/LinearLayout;

    invoke-static {v7, v4}, Lt5/f;->D(ILandroid/view/View;)V

    iget-object v4, v1, Lud/a;->q:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    invoke-static {v4, v15}, Lt5/f;->B(Landroid/widget/LinearLayout;I)V

    iget-object v4, v1, Lud/a;->q:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    invoke-static {v4, v10}, Lt5/f;->C(Landroid/view/ViewGroup;I)V

    :cond_51
    and-long v7, v2, v41

    const-wide/16 v10, 0x0

    cmp-long v4, v7, v10

    if-eqz v4, :cond_52

    iget-object v4, v1, Lud/a;->i:Landroid/widget/ImageView;

    invoke-static {v6, v4}, Lt5/f;->D(ILandroid/view/View;)V

    :cond_52
    and-long v6, v2, v55

    cmp-long v4, v6, v10

    if-eqz v4, :cond_53

    iget-object v4, v1, Lud/a;->i:Landroid/widget/ImageView;

    invoke-virtual {v4, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_53
    and-long v6, v2, v37

    cmp-long v0, v6, v10

    if-eqz v0, :cond_54

    iget-object v0, v1, Lud/a;->i:Landroid/widget/ImageView;

    int-to-float v4, v5

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    :cond_54
    and-long v4, v2, v25

    cmp-long v0, v4, v10

    if-eqz v0, :cond_55

    iget-object v0, v1, Lud/a;->i:Landroid/widget/ImageView;

    int-to-float v4, v13

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingBottom(Landroid/view/View;F)V

    :cond_55
    and-long v4, v2, v23

    cmp-long v0, v4, v10

    if-eqz v0, :cond_56

    iget-object v0, v1, Lud/a;->i:Landroid/widget/ImageView;

    int-to-float v4, v14

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingStart(Landroid/view/View;F)V

    :cond_56
    and-long v4, v2, v21

    cmp-long v0, v4, v10

    if-eqz v0, :cond_57

    iget-object v0, v1, Lud/a;->i:Landroid/widget/ImageView;

    int-to-float v4, v9

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingEnd(Landroid/view/View;F)V

    :cond_57
    const-wide/32 v4, 0x800000

    and-long/2addr v4, v2

    cmp-long v0, v4, v10

    if-eqz v0, :cond_58

    iget-object v0, v1, Lud/a;->i:Landroid/widget/ImageView;

    iget-object v4, v1, Lud/b;->w:Lcom/google/android/material/datepicker/s;

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_58
    and-long v4, v2, v19

    cmp-long v0, v4, v10

    if-eqz v0, :cond_59

    iget-object v0, v1, Lud/a;->k:Landroid/widget/FrameLayout;

    move/from16 v4, v53

    invoke-static {v4, v0}, Lt5/f;->D(ILandroid/view/View;)V

    iget-object v0, v1, Lud/a;->l:Landroid/widget/FrameLayout;

    invoke-static {v4, v0}, Lt5/f;->D(ILandroid/view/View;)V

    :cond_59
    and-long v4, v2, v43

    cmp-long v0, v4, v10

    if-eqz v0, :cond_5a

    iget-object v0, v1, Lud/a;->m:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    move/from16 v4, v77

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_5a
    and-long v4, v2, v17

    cmp-long v0, v4, v10

    if-eqz v0, :cond_5b

    iget-object v0, v1, Lud/a;->m:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    move/from16 v4, v76

    int-to-float v4, v4

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    :cond_5b
    and-long v4, v2, v33

    cmp-long v0, v4, v10

    if-eqz v0, :cond_5c

    iget-object v0, v1, Lud/a;->m:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarButtonsLayout;

    move/from16 v13, v75

    int-to-float v4, v13

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingEnd(Landroid/view/View;F)V

    :cond_5c
    and-long v4, v2, v35

    cmp-long v0, v4, v10

    if-eqz v0, :cond_5d

    iget-object v0, v1, Lud/a;->n:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    move/from16 v4, v74

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_5d
    and-long v4, v2, v29

    cmp-long v0, v4, v10

    if-eqz v0, :cond_5e

    iget-object v0, v1, Lud/a;->o:Landroid/widget/FrameLayout;

    move/from16 v14, v73

    invoke-static {v14, v0}, Lt5/f;->D(ILandroid/view/View;)V

    iget-object v0, v1, Lud/a;->p:Landroid/widget/FrameLayout;

    invoke-static {v14, v0}, Lt5/f;->D(ILandroid/view/View;)V

    :cond_5e
    const-wide/32 v4, 0xc00008

    and-long/2addr v4, v2

    cmp-long v0, v4, v10

    if-eqz v0, :cond_5f

    iget-object v0, v1, Lud/a;->p:Landroid/widget/FrameLayout;

    move/from16 v12, v71

    invoke-static {v0, v12}, Lt5/f;->C(Landroid/view/ViewGroup;I)V

    :cond_5f
    and-long v4, v2, v39

    cmp-long v0, v4, v10

    if-eqz v0, :cond_60

    iget-object v0, v1, Lud/a;->q:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    move-object/from16 v4, v68

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    :cond_60
    const-wide/32 v4, 0xe00000

    and-long/2addr v4, v2

    cmp-long v0, v4, v10

    if-eqz v0, :cond_61

    iget-object v0, v1, Lud/a;->q:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    move/from16 v7, v67

    int-to-float v4, v7

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    :cond_61
    const-wide/32 v4, 0xc00200

    and-long/2addr v4, v2

    cmp-long v0, v4, v10

    if-eqz v0, :cond_62

    iget-object v0, v1, Lud/a;->q:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    move/from16 v4, v84

    int-to-float v4, v4

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingBottom(Landroid/view/View;F)V

    :cond_62
    const-wide/32 v4, 0xc00040

    and-long/2addr v4, v2

    cmp-long v0, v4, v10

    if-eqz v0, :cond_63

    iget-object v0, v1, Lud/a;->q:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    move/from16 v4, v83

    int-to-float v4, v4

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingStart(Landroid/view/View;F)V

    :cond_63
    const-wide/32 v4, 0xc08000

    and-long/2addr v4, v2

    cmp-long v0, v4, v10

    if-eqz v0, :cond_64

    iget-object v0, v1, Lud/a;->q:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    move/from16 v4, v85

    int-to-float v4, v4

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingEnd(Landroid/view/View;F)V

    :cond_64
    and-long v4, v2, v47

    cmp-long v0, v4, v10

    if-eqz v0, :cond_65

    iget-object v0, v1, Lud/a;->r:Landroid/view/View;

    const-string v4, "view"

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    move/from16 v9, v60

    iput v9, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_65
    and-long v2, v2, v51

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_66

    iget-object v0, v1, Lud/a;->s:Landroid/view/View;

    const-string v1, "view"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    move/from16 v1, v16

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_66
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
    iget-wide v0, p0, Lud/b;->x:J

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

    const-wide/32 v0, 0x800000

    :try_start_0
    iput-wide v0, p0, Lud/b;->x:J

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
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/32 v1, 0x200000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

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
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/32 v1, 0x100000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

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
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/32 v1, 0x80000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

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
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/32 v1, 0x40000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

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
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/32 v1, 0x20000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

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
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/32 v1, 0x10000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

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
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/32 v1, 0x8000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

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
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/16 v1, 0x4000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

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
    check-cast p2, Landroidx/databinding/ObservableField;

    if-nez p3, :cond_8

    monitor-enter p0

    :try_start_8
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/16 v1, 0x2000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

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
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/16 v1, 0x1000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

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
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_a

    monitor-enter p0

    :try_start_a
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/16 v1, 0x800

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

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
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/16 v1, 0x400

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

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
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_c

    monitor-enter p0

    :try_start_c
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/16 v1, 0x200

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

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

    :pswitch_d
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_d

    monitor-enter p0

    :try_start_d
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/16 v1, 0x100

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

    monitor-exit p0

    goto :goto_d

    :catchall_d
    move-exception p1

    monitor-exit p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_d

    throw p1

    :cond_d
    move v0, v1

    :goto_d
    return v0

    :pswitch_e
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_e

    monitor-enter p0

    :try_start_e
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/16 v1, 0x80

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

    monitor-exit p0

    goto :goto_e

    :catchall_e
    move-exception p1

    monitor-exit p0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_e

    throw p1

    :cond_e
    move v0, v1

    :goto_e
    return v0

    :pswitch_f
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_f

    monitor-enter p0

    :try_start_f
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/16 v1, 0x40

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

    monitor-exit p0

    goto :goto_f

    :catchall_f
    move-exception p1

    monitor-exit p0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_f

    throw p1

    :cond_f
    move v0, v1

    :goto_f
    return v0

    :pswitch_10
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_10

    monitor-enter p0

    :try_start_10
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/16 v1, 0x20

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

    monitor-exit p0

    goto :goto_10

    :catchall_10
    move-exception p1

    monitor-exit p0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_10

    throw p1

    :cond_10
    move v0, v1

    :goto_10
    return v0

    :pswitch_11
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_11

    monitor-enter p0

    :try_start_11
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/16 v1, 0x10

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

    monitor-exit p0

    goto :goto_11

    :catchall_11
    move-exception p1

    monitor-exit p0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_11

    throw p1

    :cond_11
    move v0, v1

    :goto_11
    return v0

    :pswitch_12
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_12

    monitor-enter p0

    :try_start_12
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/16 v1, 0x8

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

    monitor-exit p0

    goto :goto_12

    :catchall_12
    move-exception p1

    monitor-exit p0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_12

    throw p1

    :cond_12
    move v0, v1

    :goto_12
    return v0

    :pswitch_13
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_13

    monitor-enter p0

    :try_start_13
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/16 v1, 0x4

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

    monitor-exit p0

    goto :goto_13

    :catchall_13
    move-exception p1

    monitor-exit p0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_13

    throw p1

    :cond_13
    move v0, v1

    :goto_13
    return v0

    :pswitch_14
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_14

    monitor-enter p0

    :try_start_14
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/16 v1, 0x2

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

    monitor-exit p0

    goto :goto_14

    :catchall_14
    move-exception p1

    monitor-exit p0
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_14

    throw p1

    :cond_14
    move v0, v1

    :goto_14
    return v0

    :pswitch_15
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_15

    monitor-enter p0

    :try_start_15
    iget-wide p1, p0, Lud/b;->x:J

    const-wide/16 v1, 0x1

    or-long/2addr p1, v1

    iput-wide p1, p0, Lud/b;->x:J

    monitor-exit p0

    goto :goto_15

    :catchall_15
    move-exception p1

    monitor-exit p0
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_15

    throw p1

    :cond_15
    move v0, v1

    :goto_15
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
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

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x41

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    invoke-virtual {p0, p2}, Lud/b;->c(Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
