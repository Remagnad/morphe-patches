.class public final Lsc/k;
.super Lsc/j;
.source "SourceFile"


# static fields
.field public static final q:Landroidx/databinding/ViewDataBinding$IncludedLayouts;


# instance fields
.field public p:J


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    new-instance v0, Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;-><init>(I)V

    sput-object v0, Lsc/k;->q:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const-string v1, "hand_off_layout"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [I

    const/4 v4, 0x0

    const/4 v5, 0x7

    aput v5, v3, v4

    new-array v5, v2, [I

    const v6, 0x7f0d0078

    aput v6, v5, v4

    invoke-virtual {v0, v4, v1, v3, v5}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;->setIncludes(I[Ljava/lang/String;[I[I)V

    const-string v1, "search_layout_tablet"

    const-string v3, "more_option_layout"

    const-string v4, "search_layout"

    const-string v5, "more_option_layout_tablet"

    const-string v6, "fgs_button_layout"

    filled-new-array {v4, v1, v3, v5, v6}, [Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x5

    new-array v4, v3, [I

    fill-array-data v4, :array_0

    new-array v3, v3, [I

    fill-array-data v3, :array_1

    invoke-virtual {v0, v2, v1, v4, v3}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;->setIncludes(I[Ljava/lang/String;[I[I)V

    return-void

    nop

    :array_0
    .array-data 4
        0x2
        0x3
        0x4
        0x5
        0x6
    .end array-data

    :array_1
    .array-data 4
        0x7f0d015a
        0x7f0d015b
        0x7f0d00bf
        0x7f0d00c0
        0x7f0d0065
    .end array-data
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 14

    move-object v11, p0

    move-object/from16 v12, p2

    sget-object v0, Lsc/k;->q:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const/16 v1, 0x8

    const/4 v13, 0x0

    move-object v2, p1

    invoke-static {p1, v12, v1, v0, v13}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x6

    aget-object v1, v0, v1

    move-object v3, v1

    check-cast v3, Lsc/a;

    const/4 v1, 0x7

    aget-object v1, v0, v1

    move-object v4, v1

    check-cast v4, Lsc/c;

    const/4 v1, 0x4

    aget-object v1, v0, v1

    move-object v5, v1

    check-cast v5, Lsc/e;

    const/4 v1, 0x5

    aget-object v1, v0, v1

    move-object v6, v1

    check-cast v6, Lsc/h;

    const/4 v1, 0x0

    aget-object v1, v0, v1

    move-object v7, v1

    check-cast v7, Landroid/widget/FrameLayout;

    const/4 v1, 0x2

    aget-object v1, v0, v1

    move-object v8, v1

    check-cast v8, Lsc/l;

    const/4 v1, 0x3

    aget-object v1, v0, v1

    move-object v9, v1

    check-cast v9, Lsc/o;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    move-object v10, v0

    check-cast v10, Landroid/widget/FrameLayout;

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v10}, Lsc/j;-><init>(Ljava/lang/Object;Landroid/view/View;Lsc/a;Lsc/c;Lsc/e;Lsc/h;Landroid/widget/FrameLayout;Lsc/l;Lsc/o;Landroid/widget/FrameLayout;)V

    const-wide/16 v0, -0x1

    iput-wide v0, v11, Lsc/k;->p:J

    iget-object v0, v11, Lsc/j;->e:Lsc/a;

    invoke-virtual {p0, v0}, Landroidx/databinding/ViewDataBinding;->setContainedBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v11, Lsc/j;->h:Lsc/c;

    invoke-virtual {p0, v0}, Landroidx/databinding/ViewDataBinding;->setContainedBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v11, Lsc/j;->i:Lsc/e;

    invoke-virtual {p0, v0}, Landroidx/databinding/ViewDataBinding;->setContainedBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v11, Lsc/j;->j:Lsc/h;

    invoke-virtual {p0, v0}, Landroidx/databinding/ViewDataBinding;->setContainedBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v11, Lsc/j;->k:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Lsc/j;->l:Lsc/l;

    invoke-virtual {p0, v0}, Landroidx/databinding/ViewDataBinding;->setContainedBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v11, Lsc/j;->m:Lsc/o;

    invoke-virtual {p0, v0}, Landroidx/databinding/ViewDataBinding;->setContainedBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v11, Lsc/j;->n:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, v12}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lsc/k;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;)V
    .locals 4

    iput-object p1, p0, Lsc/j;->o:Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lsc/k;->p:J

    const-wide/32 v2, 0x100000

    or-long/2addr v0, v2

    iput-wide v0, p0, Lsc/k;->p:J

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
    .locals 70

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lsc/k;->p:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lsc/k;->p:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lsc/j;->o:Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    const-wide/32 v6, 0x3f4adf

    and-long/2addr v6, v2

    cmp-long v6, v6, v4

    const-wide/32 v17, 0x300200

    const/4 v15, 0x1

    const/4 v11, 0x0

    const-wide/32 v25, 0x300080

    const-wide/32 v27, 0x300040

    const-wide/32 v29, 0x300010

    const-wide/32 v31, 0x300008

    const-wide/32 v33, 0x800000

    const-wide/32 v35, 0x300001

    const-wide/32 v37, 0x314000

    const/16 v16, 0x0

    const/16 v39, 0x8

    const-wide/32 v40, 0x300002

    const-wide/32 v42, 0x300006

    if-eqz v6, :cond_35

    and-long v44, v2, v35

    cmp-long v6, v44, v4

    if-eqz v6, :cond_1

    if-eqz v0, :cond_0

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->Q:Landroidx/lifecycle/MutableLiveData;

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    invoke-virtual {v1, v11, v6}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Float;

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    :goto_1
    and-long v44, v2, v40

    cmp-long v44, v44, v4

    if-eqz v44, :cond_3

    if-eqz v0, :cond_2

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->K:Landroidx/lifecycle/MutableLiveData;

    goto :goto_2

    :cond_2
    const/4 v7, 0x0

    :goto_2
    invoke-virtual {v1, v15, v7}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v7, :cond_4

    invoke-virtual {v7}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v45

    check-cast v45, Ljava/lang/Boolean;

    goto :goto_3

    :cond_3
    const/4 v7, 0x0

    :cond_4
    const/16 v45, 0x0

    :goto_3
    and-long v46, v2, v31

    cmp-long v46, v46, v4

    if-eqz v46, :cond_6

    if-eqz v0, :cond_5

    iget-object v9, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->E:Landroidx/lifecycle/MutableLiveData;

    goto :goto_4

    :cond_5
    const/4 v9, 0x0

    :goto_4
    const/4 v10, 0x3

    invoke-virtual {v1, v10, v9}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v9, :cond_6

    invoke-virtual {v9}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    goto :goto_5

    :cond_6
    const/4 v9, 0x0

    :goto_5
    and-long v48, v2, v29

    cmp-long v10, v48, v4

    if-eqz v10, :cond_9

    if-eqz v0, :cond_7

    iget-object v10, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->Y:Landroidx/lifecycle/MutableLiveData;

    goto :goto_6

    :cond_7
    const/4 v10, 0x0

    :goto_6
    const/4 v11, 0x4

    invoke-virtual {v1, v11, v10}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v10, :cond_8

    invoke-virtual {v10}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/graphics/Insets;

    goto :goto_7

    :cond_8
    const/4 v10, 0x0

    :goto_7
    if-eqz v10, :cond_9

    iget v11, v10, Landroid/graphics/Insets;->right:I

    iget v12, v10, Landroid/graphics/Insets;->top:I

    iget v8, v10, Landroid/graphics/Insets;->bottom:I

    iget v10, v10, Landroid/graphics/Insets;->left:I

    goto :goto_8

    :cond_9
    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_8
    and-long v51, v2, v27

    cmp-long v51, v51, v4

    if-eqz v51, :cond_b

    if-eqz v0, :cond_a

    iget-object v15, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->S:Landroidx/lifecycle/MutableLiveData;

    goto :goto_9

    :cond_a
    const/4 v15, 0x0

    :goto_9
    const/4 v13, 0x6

    invoke-virtual {v1, v13, v15}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v15, :cond_b

    invoke-virtual {v15}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Float;

    goto :goto_a

    :cond_b
    const/4 v13, 0x0

    :goto_a
    and-long v14, v2, v25

    cmp-long v14, v14, v4

    if-eqz v14, :cond_e

    if-eqz v0, :cond_c

    iget-object v14, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->u:Landroidx/lifecycle/MutableLiveData;

    goto :goto_b

    :cond_c
    const/4 v14, 0x0

    :goto_b
    const/4 v15, 0x7

    invoke-virtual {v1, v15, v14}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v14, :cond_d

    invoke-virtual {v14}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Float;

    goto :goto_c

    :cond_d
    const/4 v14, 0x0

    :goto_c
    invoke-static {v14}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v14

    goto :goto_d

    :cond_e
    move/from16 v14, v16

    :goto_d
    and-long v54, v2, v17

    cmp-long v15, v54, v4

    if-eqz v15, :cond_14

    if-eqz v0, :cond_f

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->U:Landroidx/lifecycle/MutableLiveData;

    goto :goto_e

    :cond_f
    const/4 v4, 0x0

    :goto_e
    const/16 v5, 0x9

    invoke-virtual {v1, v5, v4}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v4, :cond_10

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    goto :goto_f

    :cond_10
    const/4 v4, 0x0

    :goto_f
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v4

    if-eqz v15, :cond_12

    if-eqz v4, :cond_11

    const-wide v56, 0x800000000L

    goto :goto_10

    :cond_11
    const-wide v56, 0x400000000L

    :goto_10
    or-long v2, v2, v56

    :cond_12
    if-eqz v4, :cond_13

    goto :goto_11

    :cond_13
    move/from16 v4, v39

    goto :goto_12

    :cond_14
    :goto_11
    const/4 v4, 0x0

    :goto_12
    const-wide/32 v52, 0x300000

    and-long v56, v2, v52

    const-wide/16 v54, 0x0

    cmp-long v5, v56, v54

    if-eqz v5, :cond_1d

    if-eqz v0, :cond_1c

    invoke-virtual/range {p0 .. p0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v15, "context"

    invoke-static {v5, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->c()Z

    move-result v56

    if-nez v56, :cond_16

    move/from16 v56, v4

    invoke-virtual {v15}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->orientation:I

    move-object/from16 v57, v6

    const/4 v6, 0x1

    if-ne v4, v6, :cond_15

    goto :goto_13

    :cond_15
    new-instance v4, Landroid/util/TypedValue;

    invoke-direct {v4}, Landroid/util/TypedValue;-><init>()V

    const v5, 0x7f0b004c

    invoke-virtual {v15, v5, v4, v6}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    invoke-virtual {v4}, Landroid/util/TypedValue;->getFloat()F

    move-result v4

    move-object/from16 v58, v7

    goto :goto_14

    :cond_16
    move/from16 v56, v4

    move-object/from16 v57, v6

    :goto_13
    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->m:Lcom/honeyspace/common/utils/HoneySpaceUtility;

    invoke-interface {v4, v5}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v4

    iput-object v4, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->Z:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v4, v5}, Lcom/honeyspace/common/ui/window/WindowBounds;->update(Landroid/content/Context;)V

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->s:Lmm/j;

    invoke-virtual {v4}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v6

    move-object/from16 v58, v7

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    invoke-virtual {v4, v6, v7, v5}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->setRecentStyleData(Lkotlinx/coroutines/flow/MutableStateFlow;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;)V

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->Z:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v4

    invoke-static {v4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->toRectF(Landroid/graphics/Insets;)Landroid/graphics/RectF;

    move-result-object v4

    iget-object v5, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->Z:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v5}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v5

    int-to-float v5, v5

    iget v6, v4, Landroid/graphics/RectF;->left:F

    sub-float/2addr v5, v6

    iget v4, v4, Landroid/graphics/RectF;->right:F

    sub-float/2addr v5, v4

    const v4, 0x7f0701ea

    invoke-virtual {v15, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v5, v4

    div-float/2addr v4, v5

    :goto_14
    iget-boolean v5, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->a0:Z

    invoke-virtual/range {p0 .. p0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "context"

    invoke-static {v6, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->c()Z

    move-result v7

    if-nez v7, :cond_18

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    iget v6, v6, Landroid/content/res/Configuration;->orientation:I

    const/4 v7, 0x2

    if-ne v6, v7, :cond_17

    goto :goto_15

    :cond_17
    const/4 v6, 0x2

    goto :goto_16

    :cond_18
    :goto_15
    const/4 v6, 0x1

    :goto_16
    sget-object v7, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v15

    if-eqz v15, :cond_19

    new-instance v7, Lmm/f;

    const v15, 0x7f0b0056

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const v59, 0x7f0b0053

    move/from16 v60, v4

    invoke-static/range {v59 .. v59}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v7, v15, v4}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move/from16 v48, v5

    const/4 v15, 0x0

    goto :goto_17

    :cond_19
    move/from16 v60, v4

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v4

    if-eqz v4, :cond_1a

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->k:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move/from16 v48, v5

    const/4 v5, 0x0

    const/4 v7, 0x1

    const/4 v15, 0x0

    invoke-static {v4, v15, v7, v5}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isMainState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b

    new-instance v7, Lmm/f;

    const v4, 0x7f0b0055

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const v49, 0x7f0b0052

    invoke-static/range {v49 .. v49}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v7, v4, v5}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_17

    :cond_1a
    move/from16 v48, v5

    const/4 v15, 0x0

    :cond_1b
    new-instance v7, Lmm/f;

    const v4, 0x7f0b0054

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const v5, 0x7f0b0051

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v7, v4, v5}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_17
    move/from16 v5, v48

    move/from16 v4, v60

    goto :goto_18

    :cond_1c
    move/from16 v56, v4

    move-object/from16 v57, v6

    move-object/from16 v58, v7

    const/4 v15, 0x0

    move v5, v15

    move v6, v5

    move/from16 v4, v16

    const/4 v7, 0x0

    :goto_18
    if-eqz v7, :cond_1e

    iget-object v15, v7, Lmm/f;->e:Ljava/lang/Object;

    check-cast v15, Ljava/lang/Integer;

    iget-object v7, v7, Lmm/f;->h:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Integer;

    goto :goto_19

    :cond_1d
    move/from16 v56, v4

    move-object/from16 v57, v6

    move-object/from16 v58, v7

    move/from16 v4, v16

    const/4 v5, 0x0

    const/4 v6, 0x0

    :cond_1e
    const/4 v7, 0x0

    const/4 v15, 0x0

    :goto_19
    and-long v60, v2, v42

    const-wide/16 v54, 0x0

    cmp-long v49, v60, v54

    if-eqz v49, :cond_24

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->c()Z

    move-result v60

    goto :goto_1a

    :cond_1f
    const/16 v60, 0x0

    :goto_1a
    if-eqz v49, :cond_21

    if-eqz v60, :cond_20

    const-wide v61, 0x20000000000L

    goto :goto_1b

    :cond_20
    const-wide v61, 0x10000000000L

    :goto_1b
    or-long v2, v2, v61

    :cond_21
    xor-int/lit8 v49, v60, 0x1

    and-long v61, v2, v42

    const-wide/16 v54, 0x0

    cmp-long v61, v61, v54

    if-eqz v61, :cond_23

    if-eqz v49, :cond_22

    const-wide/32 v61, 0x2000000

    goto :goto_1c

    :cond_22
    const-wide/32 v61, 0x1000000

    :goto_1c
    or-long v2, v2, v61

    :cond_23
    const-wide/32 v46, 0x300800

    goto :goto_1d

    :cond_24
    const-wide/32 v46, 0x300800

    const/16 v49, 0x0

    const/16 v60, 0x0

    :goto_1d
    and-long v61, v2, v46

    const-wide/16 v54, 0x0

    cmp-long v61, v61, v54

    if-eqz v61, :cond_27

    if-eqz v0, :cond_25

    move/from16 v61, v4

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->w:Landroidx/lifecycle/MutableLiveData;

    move/from16 v62, v5

    goto :goto_1e

    :cond_25
    move/from16 v61, v4

    move/from16 v62, v5

    const/4 v4, 0x0

    :goto_1e
    const/16 v5, 0xb

    invoke-virtual {v1, v5, v4}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v4, :cond_26

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    goto :goto_1f

    :cond_26
    const/4 v4, 0x0

    :goto_1f
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v4

    move/from16 v16, v4

    goto :goto_20

    :cond_27
    move/from16 v61, v4

    move/from16 v62, v5

    :goto_20
    and-long v4, v2, v37

    const-wide/16 v54, 0x0

    cmp-long v4, v4, v54

    if-eqz v4, :cond_2b

    if-eqz v0, :cond_28

    iget-object v5, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->I:Landroidx/lifecycle/MutableLiveData;

    move/from16 v63, v6

    goto :goto_21

    :cond_28
    move/from16 v63, v6

    const/4 v5, 0x0

    :goto_21
    const/16 v6, 0xe

    invoke-virtual {v1, v6, v5}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v5, :cond_29

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    goto :goto_22

    :cond_29
    const/4 v5, 0x0

    :goto_22
    invoke-static {v5}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v5

    if-eqz v4, :cond_2c

    if-eqz v5, :cond_2a

    or-long v2, v2, v33

    goto :goto_23

    :cond_2a
    const-wide/32 v64, 0x400000

    or-long v2, v2, v64

    goto :goto_23

    :cond_2b
    move/from16 v63, v6

    const/4 v5, 0x0

    :cond_2c
    :goto_23
    const-wide/32 v23, 0x320000

    and-long v64, v2, v23

    const-wide/16 v54, 0x0

    cmp-long v4, v64, v54

    if-eqz v4, :cond_2e

    if-eqz v0, :cond_2d

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->C:Landroidx/lifecycle/MutableLiveData;

    goto :goto_24

    :cond_2d
    const/4 v4, 0x0

    :goto_24
    const/16 v6, 0x11

    invoke-virtual {v1, v6, v4}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v4, :cond_2e

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ltc/a;

    goto :goto_25

    :cond_2e
    const/4 v4, 0x0

    :goto_25
    const-wide/32 v21, 0x340000

    and-long v64, v2, v21

    const-wide/16 v54, 0x0

    cmp-long v6, v64, v54

    if-eqz v6, :cond_30

    if-eqz v0, :cond_2f

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    move-object/from16 v64, v4

    goto :goto_26

    :cond_2f
    move-object/from16 v64, v4

    const/4 v6, 0x0

    :goto_26
    const/16 v4, 0x12

    invoke-virtual {v1, v4, v6}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v6, :cond_31

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    goto :goto_27

    :cond_30
    move-object/from16 v64, v4

    :cond_31
    const/4 v4, 0x0

    :goto_27
    const-wide/32 v19, 0x380000

    and-long v65, v2, v19

    const-wide/16 v54, 0x0

    cmp-long v6, v65, v54

    if-eqz v6, :cond_33

    if-eqz v0, :cond_32

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->O:Landroidx/lifecycle/MutableLiveData;

    move-wide/from16 v65, v2

    goto :goto_28

    :cond_32
    move-wide/from16 v65, v2

    const/4 v6, 0x0

    :goto_28
    const/16 v2, 0x13

    invoke-virtual {v1, v2, v6}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v6, :cond_34

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    goto :goto_29

    :cond_33
    move-wide/from16 v65, v2

    :cond_34
    const/4 v2, 0x0

    :goto_29
    move-object v6, v4

    move/from16 v67, v16

    move-object v4, v2

    move/from16 v16, v8

    move-wide/from16 v2, v65

    move v8, v5

    move/from16 v5, v56

    move-object/from16 v56, v45

    move/from16 v45, v11

    move-object v11, v13

    move v13, v10

    move-object v10, v7

    move-object/from16 v7, v64

    move/from16 v68, v12

    move-object v12, v9

    move-object/from16 v9, v57

    move/from16 v57, v49

    move/from16 v49, v68

    move-object/from16 v69, v15

    move v15, v14

    move-object/from16 v14, v69

    goto :goto_2a

    :cond_35
    move/from16 v15, v16

    move/from16 v61, v15

    move/from16 v67, v61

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

    const/16 v16, 0x0

    const/16 v45, 0x0

    const/16 v49, 0x0

    const/16 v56, 0x0

    const/16 v57, 0x0

    const/16 v58, 0x0

    const/16 v60, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x0

    :goto_2a
    const-wide v64, 0x20002000000L

    and-long v64, v2, v64

    const-wide/16 v54, 0x0

    cmp-long v64, v64, v54

    if-eqz v64, :cond_38

    if-eqz v0, :cond_36

    move/from16 v64, v13

    iget-object v13, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->K:Landroidx/lifecycle/MutableLiveData;

    goto :goto_2b

    :cond_36
    move/from16 v64, v13

    move-object/from16 v13, v58

    :goto_2b
    move-object/from16 v58, v4

    const/4 v4, 0x1

    invoke-virtual {v1, v4, v13}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v13, :cond_37

    invoke-virtual {v13}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v56, v4

    check-cast v56, Ljava/lang/Boolean;

    :cond_37
    invoke-static/range {v56 .. v56}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v4

    move-object/from16 v13, v56

    goto :goto_2c

    :cond_38
    move-object/from16 v58, v4

    move/from16 v64, v13

    move-object/from16 v13, v56

    const/4 v4, 0x0

    :goto_2c
    and-long v33, v2, v33

    const-wide/16 v54, 0x0

    cmp-long v33, v33, v54

    if-eqz v33, :cond_3b

    if-eqz v0, :cond_39

    move/from16 v33, v4

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->G:Landroidx/lifecycle/MutableLiveData;

    move/from16 v34, v5

    goto :goto_2d

    :cond_39
    move/from16 v33, v4

    move/from16 v34, v5

    const/4 v4, 0x0

    :goto_2d
    const/16 v5, 0x10

    invoke-virtual {v1, v5, v4}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v4, :cond_3a

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    goto :goto_2e

    :cond_3a
    const/4 v4, 0x0

    :goto_2e
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v4

    goto :goto_2f

    :cond_3b
    move/from16 v33, v4

    move/from16 v34, v5

    const/4 v4, 0x0

    :goto_2f
    and-long v65, v2, v37

    const-wide/16 v54, 0x0

    cmp-long v5, v65, v54

    if-eqz v5, :cond_3c

    if-eqz v8, :cond_3c

    goto :goto_30

    :cond_3c
    const/4 v4, 0x0

    :goto_30
    and-long v65, v2, v42

    cmp-long v5, v65, v54

    if-eqz v5, :cond_4a

    if-eqz v57, :cond_3d

    move/from16 v5, v33

    goto :goto_31

    :cond_3d
    const/4 v5, 0x0

    :goto_31
    if-eqz v60, :cond_3e

    goto :goto_32

    :cond_3e
    const/16 v33, 0x0

    :goto_32
    and-long v56, v2, v40

    cmp-long v8, v56, v54

    if-eqz v8, :cond_40

    if-eqz v5, :cond_3f

    const-wide/32 v56, 0x8000000

    goto :goto_33

    :cond_3f
    const-wide/32 v56, 0x4000000

    :goto_33
    or-long v2, v2, v56

    :cond_40
    and-long v56, v2, v42

    cmp-long v8, v56, v54

    if-eqz v8, :cond_42

    if-eqz v5, :cond_41

    const-wide v56, 0x80000000L

    goto :goto_34

    :cond_41
    const-wide/32 v56, 0x40000000

    :goto_34
    or-long v2, v2, v56

    :cond_42
    and-long v56, v2, v40

    cmp-long v8, v56, v54

    if-eqz v8, :cond_44

    if-eqz v33, :cond_43

    const-wide v56, 0x2000000000L

    goto :goto_35

    :cond_43
    const-wide v56, 0x1000000000L

    :goto_35
    or-long v2, v2, v56

    :cond_44
    and-long v56, v2, v42

    cmp-long v8, v56, v54

    if-eqz v8, :cond_46

    if-eqz v33, :cond_45

    const-wide v56, 0x8000000000L

    goto :goto_36

    :cond_45
    const-wide v56, 0x4000000000L

    :goto_36
    or-long v2, v2, v56

    :cond_46
    and-long v56, v2, v40

    cmp-long v8, v56, v54

    if-eqz v8, :cond_49

    if-eqz v5, :cond_47

    const/4 v8, 0x0

    goto :goto_37

    :cond_47
    move/from16 v8, v39

    :goto_37
    if-eqz v33, :cond_48

    goto :goto_38

    :cond_48
    move/from16 v56, v39

    goto :goto_39

    :cond_49
    const/4 v8, 0x0

    goto :goto_38

    :cond_4a
    const/4 v5, 0x0

    const/4 v8, 0x0

    const/16 v33, 0x0

    :goto_38
    const/16 v56, 0x0

    :goto_39
    const-wide v65, 0x8080000000L

    and-long v65, v2, v65

    const-wide/16 v54, 0x0

    cmp-long v57, v65, v54

    if-eqz v57, :cond_4d

    if-eqz v0, :cond_4b

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;->W:Landroidx/lifecycle/MutableLiveData;

    move/from16 v50, v15

    goto :goto_3a

    :cond_4b
    move/from16 v50, v15

    const/4 v0, 0x0

    :goto_3a
    const/4 v15, 0x2

    invoke-virtual {v1, v15, v0}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v0, :cond_4c

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    goto :goto_3b

    :cond_4c
    const/4 v0, 0x0

    :goto_3b
    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v0

    const/4 v15, 0x1

    xor-int/2addr v0, v15

    goto :goto_3c

    :cond_4d
    move/from16 v50, v15

    const/4 v0, 0x0

    :goto_3c
    and-long v65, v2, v42

    const-wide/16 v54, 0x0

    cmp-long v15, v65, v54

    if-eqz v15, :cond_56

    if-eqz v5, :cond_4e

    move v5, v0

    goto :goto_3d

    :cond_4e
    const/4 v5, 0x0

    :goto_3d
    if-eqz v33, :cond_4f

    goto :goto_3e

    :cond_4f
    const/4 v0, 0x0

    :goto_3e
    if-eqz v15, :cond_51

    if-eqz v5, :cond_50

    const-wide v65, 0x200000000L

    goto :goto_3f

    :cond_50
    const-wide v65, 0x100000000L

    :goto_3f
    or-long v2, v2, v65

    :cond_51
    and-long v65, v2, v42

    const-wide/16 v54, 0x0

    cmp-long v15, v65, v54

    if-eqz v15, :cond_53

    if-eqz v0, :cond_52

    const-wide/32 v65, 0x20000000

    goto :goto_40

    :cond_52
    const-wide/32 v65, 0x10000000

    :goto_40
    or-long v2, v2, v65

    :cond_53
    if-eqz v5, :cond_54

    const/4 v5, 0x0

    goto :goto_41

    :cond_54
    move/from16 v5, v39

    :goto_41
    if-eqz v0, :cond_55

    goto :goto_42

    :cond_55
    move/from16 v48, v39

    goto :goto_43

    :cond_56
    const/4 v5, 0x0

    :goto_42
    const/16 v48, 0x0

    :goto_43
    and-long v31, v2, v31

    const-wide/16 v54, 0x0

    cmp-long v0, v31, v54

    if-eqz v0, :cond_57

    iget-object v0, v1, Lsc/j;->e:Lsc/a;

    invoke-virtual {v0, v12}, Lsc/a;->c(Ljava/lang/Boolean;)V

    iget-object v0, v1, Lsc/j;->i:Lsc/e;

    invoke-virtual {v0, v12}, Lsc/e;->c(Ljava/lang/Boolean;)V

    iget-object v0, v1, Lsc/j;->j:Lsc/h;

    invoke-virtual {v0, v12}, Lsc/h;->c(Ljava/lang/Boolean;)V

    iget-object v0, v1, Lsc/j;->l:Lsc/l;

    invoke-virtual {v0, v12}, Lsc/l;->c(Ljava/lang/Boolean;)V

    iget-object v0, v1, Lsc/j;->m:Lsc/o;

    invoke-virtual {v0, v12}, Lsc/o;->c(Ljava/lang/Boolean;)V

    :cond_57
    const-wide/32 v21, 0x340000

    and-long v21, v2, v21

    const-wide/16 v31, 0x0

    cmp-long v0, v21, v31

    if-eqz v0, :cond_58

    iget-object v0, v1, Lsc/j;->e:Lsc/a;

    invoke-virtual {v0, v6}, Lsc/a;->d(Ljava/lang/Integer;)V

    :cond_58
    and-long v21, v2, v40

    cmp-long v0, v21, v31

    if-eqz v0, :cond_59

    iget-object v0, v1, Lsc/j;->e:Lsc/a;

    invoke-virtual {v0, v13}, Lsc/a;->h(Ljava/lang/Boolean;)V

    iget-object v0, v1, Lsc/j;->i:Lsc/e;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v6}, Lsc/e;->e(Ljava/lang/Integer;)V

    iget-object v0, v1, Lsc/j;->j:Lsc/h;

    invoke-static/range {v56 .. v56}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v6}, Lsc/h;->e(Ljava/lang/Integer;)V

    :cond_59
    and-long v12, v2, v37

    const-wide/16 v21, 0x0

    cmp-long v0, v12, v21

    if-eqz v0, :cond_5a

    iget-object v0, v1, Lsc/j;->e:Lsc/a;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Lsc/a;->i(Ljava/lang/Boolean;)V

    :cond_5a
    const-wide/32 v12, 0x300000

    and-long/2addr v12, v2

    cmp-long v0, v12, v21

    if-eqz v0, :cond_5b

    iget-object v0, v1, Lsc/j;->e:Lsc/a;

    invoke-static/range {v61 .. v61}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v0, v4}, Lsc/a;->k(Ljava/lang/Float;)V

    iget-object v0, v1, Lsc/j;->e:Lsc/a;

    invoke-static/range {v63 .. v63}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Lsc/a;->g(Ljava/lang/Integer;)V

    iget-object v0, v1, Lsc/j;->e:Lsc/a;

    invoke-static/range {v60 .. v60}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Lsc/a;->e(Ljava/lang/Boolean;)V

    iget-object v0, v1, Lsc/j;->e:Lsc/a;

    invoke-static/range {v62 .. v62}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Lsc/a;->f(Ljava/lang/Boolean;)V

    iget-object v0, v1, Lsc/j;->h:Lsc/c;

    invoke-virtual {v0, v14}, Lsc/c;->e(Ljava/lang/Integer;)V

    iget-object v0, v1, Lsc/j;->h:Lsc/c;

    invoke-virtual {v0, v10}, Lsc/c;->d(Ljava/lang/Integer;)V

    :cond_5b
    and-long v12, v2, v27

    const-wide/16 v14, 0x0

    cmp-long v0, v12, v14

    if-eqz v0, :cond_5c

    iget-object v0, v1, Lsc/j;->e:Lsc/a;

    invoke-virtual {v0, v11}, Lsc/a;->j(Ljava/lang/Float;)V

    :cond_5c
    const-wide/32 v10, 0x320000

    and-long/2addr v10, v2

    cmp-long v0, v10, v14

    if-eqz v0, :cond_5d

    iget-object v0, v1, Lsc/j;->h:Lsc/c;

    invoke-virtual {v0, v7}, Lsc/c;->c(Ltc/a;)V

    :cond_5d
    and-long v6, v2, v35

    cmp-long v0, v6, v14

    if-eqz v0, :cond_5e

    iget-object v0, v1, Lsc/j;->i:Lsc/e;

    invoke-virtual {v0, v9}, Lsc/e;->d(Ljava/lang/Float;)V

    iget-object v0, v1, Lsc/j;->j:Lsc/h;

    invoke-virtual {v0, v9}, Lsc/h;->d(Ljava/lang/Float;)V

    :cond_5e
    and-long v6, v2, v25

    cmp-long v0, v6, v14

    if-eqz v0, :cond_5f

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    const/16 v4, 0xb

    if-lt v0, v4, :cond_5f

    iget-object v0, v1, Lsc/j;->k:Landroid/widget/FrameLayout;

    move/from16 v4, v50

    invoke-virtual {v0, v4}, Landroid/view/View;->setAlpha(F)V

    :cond_5f
    and-long v6, v2, v17

    cmp-long v0, v6, v14

    if-eqz v0, :cond_60

    iget-object v0, v1, Lsc/j;->k:Landroid/widget/FrameLayout;

    move/from16 v4, v34

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_60
    and-long v6, v2, v42

    cmp-long v0, v6, v14

    if-eqz v0, :cond_61

    iget-object v0, v1, Lsc/j;->l:Lsc/l;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Lsc/l;->e(Ljava/lang/Integer;)V

    iget-object v0, v1, Lsc/j;->m:Lsc/o;

    invoke-static/range {v48 .. v48}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Lsc/o;->e(Ljava/lang/Integer;)V

    :cond_61
    const-wide/32 v4, 0x380000

    and-long/2addr v4, v2

    cmp-long v0, v4, v14

    if-eqz v0, :cond_62

    iget-object v0, v1, Lsc/j;->l:Lsc/l;

    move-object/from16 v4, v58

    invoke-virtual {v0, v4}, Lsc/l;->d(Ljava/lang/Float;)V

    iget-object v0, v1, Lsc/j;->m:Lsc/o;

    invoke-virtual {v0, v4}, Lsc/o;->d(Ljava/lang/Float;)V

    :cond_62
    and-long v4, v2, v29

    cmp-long v0, v4, v14

    if-eqz v0, :cond_63

    iget-object v0, v1, Lsc/j;->n:Landroid/widget/FrameLayout;

    move/from16 v10, v64

    int-to-float v4, v10

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingStart(Landroid/view/View;F)V

    iget-object v0, v1, Lsc/j;->n:Landroid/widget/FrameLayout;

    move/from16 v12, v49

    int-to-float v4, v12

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    iget-object v0, v1, Lsc/j;->n:Landroid/widget/FrameLayout;

    move/from16 v11, v45

    int-to-float v4, v11

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingEnd(Landroid/view/View;F)V

    iget-object v0, v1, Lsc/j;->n:Landroid/widget/FrameLayout;

    move/from16 v8, v16

    int-to-float v4, v8

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingBottom(Landroid/view/View;F)V

    :cond_63
    const-wide/32 v4, 0x300800

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_64

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    const/16 v2, 0xb

    if-lt v0, v2, :cond_64

    iget-object v0, v1, Lsc/j;->n:Landroid/widget/FrameLayout;

    move/from16 v2, v67

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    :cond_64
    iget-object v0, v1, Lsc/j;->l:Lsc/l;

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v1, Lsc/j;->m:Lsc/o;

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v1, Lsc/j;->i:Lsc/e;

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v1, Lsc/j;->j:Lsc/h;

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v1, Lsc/j;->e:Lsc/a;

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v1, Lsc/j;->h:Lsc/c;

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
    iget-wide v0, p0, Lsc/k;->p:J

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

    iget-object v0, p0, Lsc/j;->l:Lsc/l;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->hasPendingBindings()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    iget-object v0, p0, Lsc/j;->m:Lsc/o;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->hasPendingBindings()Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    :cond_2
    iget-object v0, p0, Lsc/j;->i:Lsc/e;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->hasPendingBindings()Z

    move-result v0

    if-eqz v0, :cond_3

    return v1

    :cond_3
    iget-object v0, p0, Lsc/j;->j:Lsc/h;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->hasPendingBindings()Z

    move-result v0

    if-eqz v0, :cond_4

    return v1

    :cond_4
    iget-object v0, p0, Lsc/j;->e:Lsc/a;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->hasPendingBindings()Z

    move-result v0

    if-eqz v0, :cond_5

    return v1

    :cond_5
    iget-object p0, p0, Lsc/j;->h:Lsc/c;

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->hasPendingBindings()Z

    move-result p0

    if-eqz p0, :cond_6

    return v1

    :cond_6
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

    const-wide/32 v0, 0x200000

    :try_start_0
    iput-wide v0, p0, Lsc/k;->p:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lsc/j;->l:Lsc/l;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->invalidateAll()V

    iget-object v0, p0, Lsc/j;->m:Lsc/o;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->invalidateAll()V

    iget-object v0, p0, Lsc/j;->i:Lsc/e;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->invalidateAll()V

    iget-object v0, p0, Lsc/j;->j:Lsc/h;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->invalidateAll()V

    iget-object v0, p0, Lsc/j;->e:Lsc/a;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->invalidateAll()V

    iget-object v0, p0, Lsc/j;->h:Lsc/c;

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
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/32 v1, 0x80000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/32 v1, 0x40000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/32 v1, 0x20000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/32 v1, 0x10000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    check-cast p2, Lsc/h;

    if-nez p3, :cond_4

    monitor-enter p0

    :try_start_4
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/32 v1, 0x8000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/16 v1, 0x4000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    check-cast p2, Lsc/e;

    if-nez p3, :cond_6

    monitor-enter p0

    :try_start_6
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/16 v1, 0x2000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    check-cast p2, Lsc/c;

    if-nez p3, :cond_7

    monitor-enter p0

    :try_start_7
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/16 v1, 0x1000

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/16 v1, 0x800

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    check-cast p2, Lsc/l;

    if-nez p3, :cond_9

    monitor-enter p0

    :try_start_9
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/16 v1, 0x400

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/16 v1, 0x200

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    check-cast p2, Lsc/o;

    if-nez p3, :cond_b

    monitor-enter p0

    :try_start_b
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/16 v1, 0x100

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_c

    monitor-enter p0

    :try_start_c
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/16 v1, 0x80

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_d

    monitor-enter p0

    :try_start_d
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/16 v1, 0x40

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    check-cast p2, Lsc/a;

    if-nez p3, :cond_e

    monitor-enter p0

    :try_start_e
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/16 v1, 0x20

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_f

    monitor-enter p0

    :try_start_f
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/16 v1, 0x10

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/16 v1, 0x8

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_11

    monitor-enter p0

    :try_start_11
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/16 v1, 0x4

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_12

    monitor-enter p0

    :try_start_12
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/16 v1, 0x2

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_13

    monitor-enter p0

    :try_start_13
    iget-wide p1, p0, Lsc/k;->p:J

    const-wide/16 v1, 0x1

    or-long/2addr p1, v1

    iput-wide p1, p0, Lsc/k;->p:J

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

    nop

    :pswitch_data_0
    .packed-switch 0x0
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

.method public final setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1

    invoke-super {p0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v0, p0, Lsc/j;->l:Lsc/l;

    invoke-virtual {v0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v0, p0, Lsc/j;->m:Lsc/o;

    invoke-virtual {v0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v0, p0, Lsc/j;->i:Lsc/e;

    invoke-virtual {v0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v0, p0, Lsc/j;->j:Lsc/h;

    invoke-virtual {v0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v0, p0, Lsc/j;->e:Lsc/a;

    invoke-virtual {v0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object p0, p0, Lsc/j;->h:Lsc/c;

    invoke-virtual {p0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    return-void
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x43

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;

    invoke-virtual {p0, p2}, Lsc/k;->c(Lcom/honeyspace/ui/honeypots/recentscreen/viewmodel/RecentscreenViewModel;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
