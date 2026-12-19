.class public final Lde/h;
.super Lde/g;
.source "SourceFile"


# static fields
.field public static final r:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

.field public static final s:Landroid/util/SparseIntArray;


# instance fields
.field public q:J


# direct methods
.method public static constructor <clinit>()V
    .locals 6

    new-instance v0, Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;-><init>(I)V

    sput-object v0, Lde/h;->r:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const-string v1, "digital_well_being_layout"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [I

    const/4 v4, 0x5

    const/4 v5, 0x0

    aput v4, v3, v5

    new-array v2, v2, [I

    const v4, 0x7f0d0054

    aput v4, v2, v5

    invoke-virtual {v0, v5, v1, v3, v2}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;->setIncludes(I[Ljava/lang/String;[I[I)V

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lde/h;->s:Landroid/util/SparseIntArray;

    const v1, 0x7f0a028e

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a05d9

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a05da

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 11

    sget-object v0, Lde/h;->r:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    sget-object v1, Lde/h;->s:Landroid/util/SparseIntArray;

    const/4 v2, 0x7

    invoke-static {p1, p2, v2, v0, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x5

    aget-object v1, v0, v1

    move-object v5, v1

    check-cast v5, Lde/c;

    const/4 v1, 0x4

    aget-object v1, v0, v1

    move-object v6, v1

    check-cast v6, Landroid/view/View;

    const/4 v1, 0x2

    aget-object v1, v0, v1

    move-object v7, v1

    check-cast v7, Landroid/widget/TextView;

    new-instance v8, Landroidx/databinding/ViewStubProxy;

    const/4 v1, 0x3

    aget-object v1, v0, v1

    check-cast v1, Landroid/view/ViewStub;

    invoke-direct {v8, v1}, Landroidx/databinding/ViewStubProxy;-><init>(Landroid/view/ViewStub;)V

    const/4 v1, 0x6

    aget-object v1, v0, v1

    move-object v9, v1

    check-cast v9, Lcom/honeyspace/ui/common/taskScene/SlimTaskSceneView;

    const/4 v1, 0x0

    aget-object v1, v0, v1

    move-object v10, v1

    check-cast v10, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v2 .. v10}, Lde/g;-><init>(Ljava/lang/Object;Landroid/view/View;Lde/c;Landroid/view/View;Landroid/widget/TextView;Landroidx/databinding/ViewStubProxy;Lcom/honeyspace/ui/common/taskScene/SlimTaskSceneView;Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lde/h;->q:J

    iget-object p1, p0, Lde/g;->e:Lde/c;

    invoke-virtual {p0, p1}, Landroidx/databinding/ViewDataBinding;->setContainedBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object p1, p0, Lde/g;->i:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x1

    aget-object p1, v0, p1

    check-cast p1, Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lde/g;->j:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {p1, p0}, Landroidx/databinding/ViewStubProxy;->setContainingBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object p1, p0, Lde/g;->l:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lde/h;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lee/b;)V
    .locals 4

    iput-object p1, p0, Lde/g;->o:Lee/b;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lde/h;->q:J

    const-wide/16 v2, 0x80

    or-long/2addr v0, v2

    iput-wide v0, p0, Lde/h;->q:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x38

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

.method public final d(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;)V
    .locals 4

    iput-object p1, p0, Lde/g;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lde/h;->q:J

    const-wide/16 v2, 0x40

    or-long/2addr v0, v2

    iput-wide v0, p0, Lde/h;->q:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x39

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

.method public final e(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;)V
    .locals 4

    iput-object p1, p0, Lde/g;->m:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lde/h;->q:J

    const-wide/16 v2, 0x20

    or-long/2addr v0, v2

    iput-wide v0, p0, Lde/h;->q:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x3c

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
    .locals 31

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lde/h;->q:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lde/h;->q:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lde/g;->m:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-object v6, v1, Lde/g;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-object v7, v1, Lde/g;->o:Lee/b;

    const-wide/16 v8, 0x154

    and-long/2addr v8, v2

    cmp-long v8, v8, v4

    const-wide/16 v9, 0x144

    const-wide/16 v11, 0x150

    const/4 v14, 0x0

    if-eqz v8, :cond_5

    and-long v15, v2, v9

    cmp-long v8, v15, v4

    if-eqz v8, :cond_2

    if-eqz v6, :cond_0

    iget-object v8, v6, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->A:Landroidx/lifecycle/MutableLiveData;

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    :goto_0
    const/4 v15, 0x2

    invoke-virtual {v1, v15, v8}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v8, :cond_1

    invoke-virtual {v8}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Float;

    goto :goto_1

    :cond_1
    const/4 v8, 0x0

    :goto_1
    invoke-static {v8}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v8

    goto :goto_2

    :cond_2
    move v8, v14

    :goto_2
    and-long v15, v2, v11

    cmp-long v15, v15, v4

    if-eqz v15, :cond_6

    if-eqz v6, :cond_3

    iget-object v14, v6, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    goto :goto_3

    :cond_3
    const/4 v14, 0x0

    :goto_3
    const/4 v15, 0x4

    invoke-virtual {v1, v15, v14}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v14, :cond_4

    invoke-virtual {v14}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Float;

    goto :goto_4

    :cond_4
    const/4 v14, 0x0

    :goto_4
    invoke-static {v14}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v14

    goto :goto_5

    :cond_5
    move v8, v14

    :cond_6
    :goto_5
    const-wide/16 v15, 0x183

    and-long/2addr v15, v2

    cmp-long v15, v15, v4

    const-wide/16 v16, 0x4000

    const-wide/16 v18, 0x180

    const-wide/16 v20, 0x800

    const/4 v13, 0x1

    const-wide/16 v22, 0x182

    const-wide/16 v24, 0x181

    const/4 v9, 0x0

    if-eqz v15, :cond_14

    and-long v26, v2, v18

    cmp-long v10, v26, v4

    if-eqz v10, :cond_b

    if-eqz v7, :cond_7

    iget-object v10, v7, Lee/b;->a:Ljava/util/List;

    goto :goto_6

    :cond_7
    const/4 v10, 0x0

    :goto_6
    if-eqz v10, :cond_8

    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/systemui/shared/recents/model/Task;

    goto :goto_7

    :cond_8
    const/4 v10, 0x0

    :goto_7
    if-eqz v10, :cond_9

    invoke-virtual {v10}, Lcom/android/systemui/shared/recents/model/Task;->getKey()Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    move-result-object v15

    invoke-virtual {v10}, Lcom/android/systemui/shared/recents/model/Task;->getTopComponent()Landroid/content/ComponentName;

    move-result-object v10

    goto :goto_8

    :cond_9
    const/4 v10, 0x0

    const/4 v15, 0x0

    :goto_8
    if-eqz v15, :cond_a

    iget v15, v15, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    goto :goto_9

    :cond_a
    move v15, v9

    :goto_9
    if-eqz v10, :cond_c

    invoke-virtual {v10}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v10

    goto :goto_a

    :cond_b
    move v15, v9

    :cond_c
    const/4 v10, 0x0

    :goto_a
    and-long v26, v2, v24

    cmp-long v26, v26, v4

    if-eqz v26, :cond_f

    if-eqz v7, :cond_d

    move/from16 v27, v13

    goto :goto_b

    :cond_d
    move/from16 v27, v9

    :goto_b
    if-eqz v26, :cond_10

    if-eqz v27, :cond_e

    or-long v2, v2, v16

    goto :goto_c

    :cond_e
    const-wide/16 v28, 0x2000

    or-long v2, v2, v28

    goto :goto_c

    :cond_f
    move/from16 v27, v9

    :cond_10
    :goto_c
    and-long v28, v2, v22

    cmp-long v26, v28, v4

    if-eqz v26, :cond_13

    if-nez v7, :cond_11

    move/from16 v28, v13

    goto :goto_d

    :cond_11
    move/from16 v28, v9

    :goto_d
    if-eqz v26, :cond_15

    if-eqz v28, :cond_12

    const-wide/16 v29, 0x1000

    or-long v2, v2, v29

    goto :goto_e

    :cond_12
    or-long v2, v2, v20

    goto :goto_e

    :cond_13
    move/from16 v28, v9

    goto :goto_e

    :cond_14
    move v15, v9

    move/from16 v27, v15

    move/from16 v28, v27

    const/4 v10, 0x0

    :cond_15
    :goto_e
    and-long v20, v2, v20

    cmp-long v20, v20, v4

    if-eqz v20, :cond_17

    if-eqz v7, :cond_16

    iget-object v11, v7, Lee/b;->f:Landroidx/lifecycle/MutableLiveData;

    goto :goto_f

    :cond_16
    const/4 v11, 0x0

    :goto_f
    invoke-virtual {v1, v13, v11}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v11, :cond_17

    invoke-virtual {v11}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/time/Duration;

    goto :goto_10

    :cond_17
    const/4 v11, 0x0

    :goto_10
    and-long v12, v2, v16

    cmp-long v12, v12, v4

    if-eqz v12, :cond_1b

    if-eqz v7, :cond_18

    iget-object v12, v7, Lee/b;->c:Lw8/h0;

    goto :goto_11

    :cond_18
    const/4 v12, 0x0

    :goto_11
    if-eqz v12, :cond_19

    iget-object v12, v12, Lw8/h0;->a:Ljava/lang/Object;

    check-cast v12, Landroidx/lifecycle/MutableLiveData;

    goto :goto_12

    :cond_19
    const/4 v12, 0x0

    :goto_12
    invoke-virtual {v1, v9, v12}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v12, :cond_1a

    invoke-virtual {v12}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Boolean;

    goto :goto_13

    :cond_1a
    const/4 v12, 0x0

    :goto_13
    invoke-static {v12}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v12

    goto :goto_14

    :cond_1b
    move v12, v9

    :goto_14
    and-long v16, v2, v22

    cmp-long v13, v16, v4

    if-eqz v13, :cond_1d

    if-eqz v28, :cond_1c

    sget-object v11, Ljava/time/Duration;->ZERO:Ljava/time/Duration;

    :cond_1c
    move-object v13, v11

    goto :goto_15

    :cond_1d
    const/4 v13, 0x0

    :goto_15
    and-long v16, v2, v24

    cmp-long v11, v16, v4

    if-eqz v11, :cond_22

    if-eqz v27, :cond_1e

    goto :goto_16

    :cond_1e
    move v12, v9

    :goto_16
    if-eqz v11, :cond_20

    if-eqz v12, :cond_1f

    const-wide/16 v16, 0x400

    goto :goto_17

    :cond_1f
    const-wide/16 v16, 0x200

    :goto_17
    or-long v2, v2, v16

    :cond_20
    if-eqz v12, :cond_21

    goto :goto_18

    :cond_21
    const/16 v9, 0x8

    :cond_22
    :goto_18
    and-long v11, v2, v22

    cmp-long v11, v11, v4

    if-eqz v11, :cond_23

    iget-object v11, v1, Lde/g;->e:Lde/c;

    invoke-virtual {v11, v13}, Lde/c;->c(Ljava/time/Duration;)V

    :cond_23
    and-long v11, v2, v18

    cmp-long v11, v11, v4

    if-eqz v11, :cond_24

    iget-object v11, v1, Lde/g;->e:Lde/c;

    invoke-virtual {v11, v10}, Lde/c;->d(Ljava/lang/String;)V

    iget-object v10, v1, Lde/g;->e:Lde/c;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v11}, Lde/c;->f(Ljava/lang/Integer;)V

    iget-object v10, v1, Lde/g;->j:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v10}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v10

    if-eqz v10, :cond_24

    iget-object v10, v1, Lde/g;->j:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v10}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v10

    const/16 v11, 0x38

    invoke-virtual {v10, v11, v7}, Landroidx/databinding/ViewDataBinding;->setVariable(ILjava/lang/Object;)Z

    :cond_24
    const-wide/16 v10, 0x150

    and-long/2addr v10, v2

    cmp-long v7, v10, v4

    const/16 v10, 0xb

    if-eqz v7, :cond_25

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v7

    if-lt v7, v10, :cond_25

    iget-object v7, v1, Lde/g;->h:Landroid/view/View;

    invoke-virtual {v7, v14}, Landroid/view/View;->setAlpha(F)V

    iget-object v7, v1, Lde/g;->i:Landroid/widget/TextView;

    invoke-virtual {v7, v14}, Landroid/view/View;->setAlpha(F)V

    :cond_25
    const-wide/16 v11, 0x144

    and-long/2addr v11, v2

    cmp-long v7, v11, v4

    if-eqz v7, :cond_26

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v7

    if-lt v7, v10, :cond_26

    iget-object v7, v1, Lde/g;->h:Landroid/view/View;

    invoke-virtual {v7, v8}, Landroid/view/View;->setScaleX(F)V

    iget-object v7, v1, Lde/g;->h:Landroid/view/View;

    invoke-virtual {v7, v8}, Landroid/view/View;->setScaleY(F)V

    iget-object v7, v1, Lde/g;->i:Landroid/widget/TextView;

    invoke-virtual {v7, v8}, Landroid/view/View;->setScaleX(F)V

    iget-object v7, v1, Lde/g;->i:Landroid/widget/TextView;

    invoke-virtual {v7, v8}, Landroid/view/View;->setScaleY(F)V

    :cond_26
    and-long v7, v2, v24

    cmp-long v7, v7, v4

    if-eqz v7, :cond_27

    iget-object v7, v1, Lde/g;->j:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v7}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v7

    if-nez v7, :cond_27

    iget-object v7, v1, Lde/g;->j:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v7}, Landroidx/databinding/ViewStubProxy;->getViewStub()Landroid/view/ViewStub;

    move-result-object v7

    invoke-virtual {v7, v9}, Landroid/view/ViewStub;->setVisibility(I)V

    :cond_27
    const-wide/16 v7, 0x140

    and-long/2addr v7, v2

    cmp-long v7, v7, v4

    if-eqz v7, :cond_28

    iget-object v7, v1, Lde/g;->j:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v7}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v7

    if-eqz v7, :cond_28

    iget-object v7, v1, Lde/g;->j:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v7}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v7

    const/16 v8, 0x39

    invoke-virtual {v7, v8, v6}, Landroidx/databinding/ViewDataBinding;->setVariable(ILjava/lang/Object;)Z

    :cond_28
    const-wide/16 v6, 0x120

    and-long/2addr v2, v6

    cmp-long v2, v2, v4

    if-eqz v2, :cond_29

    iget-object v2, v1, Lde/g;->l:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {v2, v0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setViewModel(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;)V

    :cond_29
    iget-object v0, v1, Lde/g;->e:Lde/c;

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v1, Lde/g;->j:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    if-eqz v0, :cond_2a

    iget-object v0, v1, Lde/g;->j:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    :cond_2a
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
    iget-wide v0, p0, Lde/h;->q:J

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

    iget-object p0, p0, Lde/g;->e:Lde/c;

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

    const-wide/16 v0, 0x100

    :try_start_0
    iput-wide v0, p0, Lde/h;->q:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lde/g;->e:Lde/c;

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
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_8

    if-eq p1, v1, :cond_6

    const/4 v2, 0x2

    if-eq p1, v2, :cond_4

    const/4 v2, 0x3

    if-eq p1, v2, :cond_2

    const/4 v2, 0x4

    if-eq p1, v2, :cond_0

    return v0

    :cond_0
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_1

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lde/h;->q:J

    const-wide/16 v2, 0x10

    or-long/2addr p1, v2

    iput-wide p1, p0, Lde/h;->q:J

    monitor-exit p0

    move v0, v1

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    :goto_0
    return v0

    :cond_2
    check-cast p2, Lde/c;

    if-nez p3, :cond_3

    monitor-enter p0

    :try_start_1
    iget-wide p1, p0, Lde/h;->q:J

    const-wide/16 v2, 0x8

    or-long/2addr p1, v2

    iput-wide p1, p0, Lde/h;->q:J

    monitor-exit p0

    move v0, v1

    goto :goto_1

    :catchall_1
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p1

    :cond_3
    :goto_1
    return v0

    :cond_4
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_5

    monitor-enter p0

    :try_start_2
    iget-wide p1, p0, Lde/h;->q:J

    const-wide/16 v2, 0x4

    or-long/2addr p1, v2

    iput-wide p1, p0, Lde/h;->q:J

    monitor-exit p0

    move v0, v1

    goto :goto_2

    :catchall_2
    move-exception p1

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    throw p1

    :cond_5
    :goto_2
    return v0

    :cond_6
    check-cast p2, Landroidx/lifecycle/MutableLiveData;

    if-nez p3, :cond_7

    monitor-enter p0

    :try_start_3
    iget-wide p1, p0, Lde/h;->q:J

    const-wide/16 v2, 0x2

    or-long/2addr p1, v2

    iput-wide p1, p0, Lde/h;->q:J

    monitor-exit p0

    move v0, v1

    goto :goto_3

    :catchall_3
    move-exception p1

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    throw p1

    :cond_7
    :goto_3
    return v0

    :cond_8
    check-cast p2, Landroidx/lifecycle/MutableLiveData;

    if-nez p3, :cond_9

    monitor-enter p0

    :try_start_4
    iget-wide p1, p0, Lde/h;->q:J

    const-wide/16 v2, 0x1

    or-long/2addr p1, v2

    iput-wide p1, p0, Lde/h;->q:J

    monitor-exit p0

    move v0, v1

    goto :goto_4

    :catchall_4
    move-exception p1

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    throw p1

    :cond_9
    :goto_4
    return v0
.end method

.method public final setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object p0, p0, Lde/g;->e:Lde/c;

    invoke-virtual {p0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    return-void
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x3c

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    invoke-virtual {p0, p2}, Lde/h;->e(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x39

    if-ne v0, p1, :cond_1

    check-cast p2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    invoke-virtual {p0, p2}, Lde/h;->d(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;)V

    goto :goto_0

    :cond_1
    const/16 v0, 0x38

    if-ne v0, p1, :cond_2

    check-cast p2, Lee/b;

    invoke-virtual {p0, p2}, Lde/h;->c(Lee/b;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
