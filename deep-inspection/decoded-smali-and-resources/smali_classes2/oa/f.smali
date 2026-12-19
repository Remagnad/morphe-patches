.class public final Loa/f;
.super Loa/e;
.source "SourceFile"


# static fields
.field public static final l:Landroidx/databinding/ViewDataBinding$IncludedLayouts;


# instance fields
.field public k:J


# direct methods
.method public static constructor <clinit>()V
    .locals 6

    new-instance v0, Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;-><init>(I)V

    sput-object v0, Loa/f;->l:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const-string v1, "search_bar"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [I

    const/4 v4, 0x0

    aput v2, v3, v4

    new-array v2, v2, [I

    const v5, 0x7f0d0155

    aput v5, v2, v4

    invoke-virtual {v0, v4, v1, v3, v2}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;->setIncludes(I[Ljava/lang/String;[I[I)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 4

    sget-object v0, Loa/f;->l:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v0, v2}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v1, v0, v1

    check-cast v1, Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;

    const/4 v3, 0x1

    aget-object v0, v0, v3

    check-cast v0, Loa/u;

    invoke-direct {p0, p1, p2, v1, v0}, Loa/e;-><init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;Loa/u;)V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Loa/f;->k:J

    iget-object p1, p0, Loa/e;->e:Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Loa/e;->h:Loa/u;

    invoke-virtual {p0, p1}, Landroidx/databinding/ViewDataBinding;->setContainedBinding(Landroidx/databinding/ViewDataBinding;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Loa/f;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;)V
    .locals 4

    iput-object p1, p0, Loa/e;->i:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Loa/f;->k:J

    const-wide/16 v2, 0x400

    or-long/2addr v0, v2

    iput-wide v0, p0, Loa/f;->k:J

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
    .locals 42

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Loa/f;->k:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Loa/f;->k:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Loa/e;->i:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;

    const-wide/16 v6, 0xff7

    and-long/2addr v6, v2

    cmp-long v6, v6, v4

    const-wide/16 v7, 0xc20

    const/4 v13, 0x4

    const-wide/16 v14, 0xc90

    const-wide/16 v16, 0xc80

    const/4 v12, 0x0

    const-wide/16 v20, 0xc04

    const-wide/16 v22, 0xe00

    const-wide/16 v24, 0xc02

    const-wide/16 v26, 0xc01

    const-wide/16 v28, 0x4000

    if-eqz v6, :cond_21

    and-long v30, v2, v26

    cmp-long v6, v30, v4

    const/16 v30, 0x0

    if-eqz v6, :cond_3

    if-eqz v0, :cond_0

    iget-object v11, v0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;->l:Landroidx/lifecycle/MutableLiveData;

    goto :goto_0

    :cond_0
    move-object/from16 v11, v30

    :goto_0
    invoke-virtual {v1, v12, v11}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v11, :cond_1

    invoke-virtual {v11}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Boolean;

    goto :goto_1

    :cond_1
    move-object/from16 v11, v30

    :goto_1
    invoke-static {v11}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v11

    if-eqz v6, :cond_4

    if-eqz v11, :cond_2

    const-wide/32 v32, 0x8000

    or-long v2, v2, v32

    goto :goto_2

    :cond_2
    or-long v2, v2, v28

    goto :goto_2

    :cond_3
    move v11, v12

    :cond_4
    :goto_2
    and-long v32, v2, v24

    cmp-long v6, v32, v4

    if-eqz v6, :cond_7

    if-eqz v0, :cond_5

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;->H:Landroidx/lifecycle/MutableLiveData;

    goto :goto_3

    :cond_5
    move-object/from16 v6, v30

    :goto_3
    const/4 v12, 0x1

    invoke-virtual {v1, v12, v6}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v6, :cond_6

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    goto :goto_4

    :cond_6
    move-object/from16 v6, v30

    :goto_4
    invoke-static {v6}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v6

    goto :goto_5

    :cond_7
    const/4 v6, 0x0

    :goto_5
    and-long v33, v2, v20

    cmp-long v12, v33, v4

    if-eqz v12, :cond_a

    if-eqz v0, :cond_8

    iget-object v12, v0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;->v:Landroidx/lifecycle/MutableLiveData;

    goto :goto_6

    :cond_8
    move-object/from16 v12, v30

    :goto_6
    const/4 v9, 0x2

    invoke-virtual {v1, v9, v12}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v12, :cond_9

    invoke-virtual {v12}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Float;

    goto :goto_7

    :cond_9
    move-object/from16 v9, v30

    :goto_7
    invoke-static {v9}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v9

    goto :goto_8

    :cond_a
    const/4 v9, 0x0

    :goto_8
    and-long v35, v2, v14

    cmp-long v10, v35, v4

    if-eqz v10, :cond_11

    if-eqz v0, :cond_b

    iget-object v10, v0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;->B:Landroidx/lifecycle/MutableLiveData;

    iget-object v12, v0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;->z:Landroidx/lifecycle/MutableLiveData;

    goto :goto_9

    :cond_b
    move-object/from16 v10, v30

    move-object v12, v10

    :goto_9
    invoke-virtual {v1, v13, v10}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    const/4 v13, 0x7

    invoke-virtual {v1, v13, v12}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v10, :cond_c

    invoke-virtual {v10}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/graphics/Rect;

    goto :goto_a

    :cond_c
    move-object/from16 v10, v30

    :goto_a
    if-eqz v12, :cond_d

    invoke-virtual {v12}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/Insets;

    goto :goto_b

    :cond_d
    move-object/from16 v12, v30

    :goto_b
    if-eqz v10, :cond_e

    iget v13, v10, Landroid/graphics/Rect;->right:I

    iget v10, v10, Landroid/graphics/Rect;->left:I

    goto :goto_c

    :cond_e
    const/4 v10, 0x0

    const/4 v13, 0x0

    :goto_c
    if-eqz v12, :cond_f

    iget v14, v12, Landroid/graphics/Insets;->left:I

    iget v15, v12, Landroid/graphics/Insets;->right:I

    goto :goto_d

    :cond_f
    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_d
    add-int/2addr v14, v10

    add-int/2addr v15, v13

    and-long v37, v2, v16

    cmp-long v10, v37, v4

    if-eqz v10, :cond_10

    if-eqz v12, :cond_10

    iget v10, v12, Landroid/graphics/Insets;->top:I

    goto :goto_e

    :cond_10
    const/4 v10, 0x0

    goto :goto_e

    :cond_11
    const/4 v10, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_e
    and-long v12, v2, v7

    cmp-long v12, v12, v4

    if-eqz v12, :cond_17

    if-eqz v0, :cond_12

    iget-object v13, v0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;->n:Landroidx/lifecycle/MutableLiveData;

    goto :goto_f

    :cond_12
    move-object/from16 v13, v30

    :goto_f
    const/4 v7, 0x5

    invoke-virtual {v1, v7, v13}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v13, :cond_13

    invoke-virtual {v13}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    goto :goto_10

    :cond_13
    move-object/from16 v7, v30

    :goto_10
    invoke-static {v7}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v7

    if-eqz v12, :cond_15

    if-eqz v7, :cond_14

    const-wide/16 v12, 0x2000

    goto :goto_11

    :cond_14
    const-wide/16 v12, 0x1000

    :goto_11
    or-long/2addr v2, v12

    :cond_15
    if-eqz v7, :cond_16

    goto :goto_12

    :cond_16
    const/16 v7, 0x8

    goto :goto_13

    :cond_17
    :goto_12
    const/4 v7, 0x0

    :goto_13
    const-wide/16 v12, 0xc40

    and-long v39, v2, v12

    cmp-long v8, v39, v4

    if-eqz v8, :cond_1a

    if-eqz v0, :cond_18

    iget-object v8, v0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;->r:Landroidx/lifecycle/MutableLiveData;

    goto :goto_14

    :cond_18
    move-object/from16 v8, v30

    :goto_14
    const/4 v12, 0x6

    invoke-virtual {v1, v12, v8}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v8, :cond_19

    invoke-virtual {v8}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Float;

    goto :goto_15

    :cond_19
    move-object/from16 v8, v30

    :goto_15
    invoke-static {v8}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v8

    goto :goto_16

    :cond_1a
    const/4 v8, 0x0

    :goto_16
    const-wide/16 v12, 0xd00

    and-long v39, v2, v12

    cmp-long v12, v39, v4

    if-eqz v12, :cond_1d

    if-eqz v0, :cond_1b

    iget-object v12, v0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;->p:Landroidx/lifecycle/MutableLiveData;

    goto :goto_17

    :cond_1b
    move-object/from16 v12, v30

    :goto_17
    const/16 v13, 0x8

    invoke-virtual {v1, v13, v12}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v12, :cond_1c

    invoke-virtual {v12}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Float;

    goto :goto_18

    :cond_1c
    move-object/from16 v12, v30

    :goto_18
    invoke-static {v12}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v12

    goto :goto_19

    :cond_1d
    const/16 v13, 0x8

    const/4 v12, 0x0

    :goto_19
    and-long v39, v2, v22

    cmp-long v31, v39, v4

    if-eqz v31, :cond_20

    if-eqz v0, :cond_1e

    iget-object v13, v0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;->t:Landroidx/lifecycle/MutableLiveData;

    goto :goto_1a

    :cond_1e
    move-object/from16 v13, v30

    :goto_1a
    const/16 v4, 0x9

    invoke-virtual {v1, v4, v13}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v13, :cond_1f

    invoke-virtual {v13}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v30, v4

    check-cast v30, Ljava/lang/Float;

    :cond_1f
    invoke-static/range {v30 .. v30}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v4

    move/from16 v41, v12

    move v12, v4

    move/from16 v4, v41

    goto :goto_1b

    :cond_20
    move v4, v12

    const/4 v12, 0x0

    goto :goto_1b

    :cond_21
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_1b
    and-long v28, v2, v28

    const-wide/16 v39, 0x0

    cmp-long v5, v28, v39

    if-eqz v5, :cond_23

    if-eqz v0, :cond_23

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;->O:Z

    if-eqz v0, :cond_22

    const/4 v13, 0x4

    goto :goto_1c

    :cond_22
    const/16 v13, 0x8

    goto :goto_1c

    :cond_23
    const/4 v13, 0x0

    :goto_1c
    and-long v26, v2, v26

    cmp-long v0, v26, v39

    if-eqz v0, :cond_24

    if-eqz v11, :cond_25

    :cond_24
    const/4 v13, 0x0

    :cond_25
    and-long v22, v2, v22

    cmp-long v5, v22, v39

    const/16 v11, 0xb

    if-eqz v5, :cond_26

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v5

    if-lt v5, v11, :cond_26

    iget-object v5, v1, Loa/e;->e:Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;

    invoke-virtual {v5, v12}, Landroid/view/View;->setAlpha(F)V

    :cond_26
    const-wide/16 v18, 0xd00

    and-long v18, v2, v18

    cmp-long v5, v18, v39

    if-eqz v5, :cond_27

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v5

    if-lt v5, v11, :cond_27

    iget-object v5, v1, Loa/e;->e:Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;

    invoke-virtual {v5, v4}, Landroid/view/View;->setScaleX(F)V

    :cond_27
    const-wide/16 v4, 0xc40

    and-long/2addr v4, v2

    cmp-long v4, v4, v39

    if-eqz v4, :cond_28

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v4

    if-lt v4, v11, :cond_28

    iget-object v4, v1, Loa/e;->e:Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;

    invoke-virtual {v4, v8}, Landroid/view/View;->setScaleY(F)V

    :cond_28
    and-long v4, v2, v24

    cmp-long v4, v4, v39

    if-eqz v4, :cond_29

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v4

    if-lt v4, v11, :cond_29

    iget-object v4, v1, Loa/e;->e:Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;

    int-to-float v5, v6

    invoke-virtual {v4, v5}, Landroid/view/View;->setTranslationY(F)V

    :cond_29
    if-eqz v0, :cond_2a

    iget-object v0, v1, Loa/e;->e:Lcom/honeyspace/ui/honeypots/appscreen/presentation/AppscreenContainerView;

    invoke-virtual {v0, v13}, Landroid/view/View;->setVisibility(I)V

    :cond_2a
    and-long v4, v2, v20

    const-wide/16 v12, 0x0

    cmp-long v0, v4, v12

    if-eqz v0, :cond_2b

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    if-lt v0, v11, :cond_2b

    iget-object v0, v1, Loa/e;->h:Loa/u;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/view/View;->setAlpha(F)V

    :cond_2b
    const-wide/16 v4, 0xc90

    and-long/2addr v4, v2

    cmp-long v0, v4, v12

    if-eqz v0, :cond_2c

    iget-object v0, v1, Loa/e;->h:Loa/u;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    int-to-float v4, v14

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingLeft(Landroid/view/View;F)V

    iget-object v0, v1, Loa/e;->h:Loa/u;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    int-to-float v4, v15

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingRight(Landroid/view/View;F)V

    :cond_2c
    and-long v4, v2, v16

    const-wide/16 v8, 0x0

    cmp-long v0, v4, v8

    if-eqz v0, :cond_2d

    iget-object v0, v1, Loa/e;->h:Loa/u;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    int-to-float v4, v10

    invoke-static {v0, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    :cond_2d
    const-wide/16 v4, 0xc20

    and-long/2addr v2, v4

    cmp-long v0, v2, v8

    if-eqz v0, :cond_2e

    iget-object v0, v1, Loa/e;->h:Loa/u;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_2e
    iget-object v0, v1, Loa/e;->h:Loa/u;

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
    iget-wide v0, p0, Loa/f;->k:J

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

    iget-object p0, p0, Loa/e;->h:Loa/u;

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
    iput-wide v0, p0, Loa/f;->k:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Loa/e;->h:Loa/u;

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
    iget-wide p1, p0, Loa/f;->k:J

    const-wide/16 v1, 0x200

    or-long/2addr p1, v1

    iput-wide p1, p0, Loa/f;->k:J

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
    iget-wide p1, p0, Loa/f;->k:J

    const-wide/16 v1, 0x100

    or-long/2addr p1, v1

    iput-wide p1, p0, Loa/f;->k:J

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
    iget-wide p1, p0, Loa/f;->k:J

    const-wide/16 v1, 0x80

    or-long/2addr p1, v1

    iput-wide p1, p0, Loa/f;->k:J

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
    iget-wide p1, p0, Loa/f;->k:J

    const-wide/16 v1, 0x40

    or-long/2addr p1, v1

    iput-wide p1, p0, Loa/f;->k:J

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
    iget-wide p1, p0, Loa/f;->k:J

    const-wide/16 v1, 0x20

    or-long/2addr p1, v1

    iput-wide p1, p0, Loa/f;->k:J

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
    iget-wide p1, p0, Loa/f;->k:J

    const-wide/16 v1, 0x10

    or-long/2addr p1, v1

    iput-wide p1, p0, Loa/f;->k:J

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
    check-cast p2, Loa/u;

    if-nez p3, :cond_6

    monitor-enter p0

    :try_start_6
    iget-wide p1, p0, Loa/f;->k:J

    const-wide/16 v1, 0x8

    or-long/2addr p1, v1

    iput-wide p1, p0, Loa/f;->k:J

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
    iget-wide p1, p0, Loa/f;->k:J

    const-wide/16 v1, 0x4

    or-long/2addr p1, v1

    iput-wide p1, p0, Loa/f;->k:J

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
    iget-wide p1, p0, Loa/f;->k:J

    const-wide/16 v1, 0x2

    or-long/2addr p1, v1

    iput-wide p1, p0, Loa/f;->k:J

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
    iget-wide p1, p0, Loa/f;->k:J

    const-wide/16 v1, 0x1

    or-long/2addr p1, v1

    iput-wide p1, p0, Loa/f;->k:J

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

    :pswitch_data_0
    .packed-switch 0x0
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

    iget-object p0, p0, Loa/e;->h:Loa/u;

    invoke-virtual {p0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    return-void
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x43

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;

    invoke-virtual {p0, p2}, Loa/f;->c(Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
