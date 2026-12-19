.class public final Lde/j;
.super Lde/i;
.source "SourceFile"


# static fields
.field public static final q:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

.field public static final r:Landroid/util/SparseIntArray;


# instance fields
.field public p:J


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    new-instance v0, Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;-><init>(I)V

    sput-object v0, Lde/j;->q:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const-string v1, "digital_well_being_layout"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [I

    const/4 v4, 0x4

    const/4 v5, 0x0

    aput v4, v3, v5

    new-array v4, v2, [I

    const v6, 0x7f0d0054

    aput v6, v4, v5

    invoke-virtual {v0, v5, v1, v3, v4}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;->setIncludes(I[Ljava/lang/String;[I[I)V

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lde/j;->r:Landroid/util/SparseIntArray;

    const v1, 0x7f0a05da

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a028e

    const/4 v3, 0x3

    invoke-virtual {v0, v1, v3}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a05d9

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 10

    sget-object v0, Lde/j;->q:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    sget-object v1, Lde/j;->r:Landroid/util/SparseIntArray;

    const/4 v2, 0x5

    invoke-static {p1, p2, v2, v0, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x4

    aget-object v1, v0, v1

    move-object v5, v1

    check-cast v5, Lde/c;

    const/4 v1, 0x3

    aget-object v1, v0, v1

    move-object v6, v1

    check-cast v6, Landroid/view/View;

    new-instance v7, Landroidx/databinding/ViewStubProxy;

    const/4 v1, 0x1

    aget-object v1, v0, v1

    check-cast v1, Landroid/view/ViewStub;

    invoke-direct {v7, v1}, Landroidx/databinding/ViewStubProxy;-><init>(Landroid/view/ViewStub;)V

    const/4 v1, 0x2

    aget-object v1, v0, v1

    move-object v8, v1

    check-cast v8, Landroid/view/View;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v2 .. v9}, Lde/i;-><init>(Ljava/lang/Object;Landroid/view/View;Lde/c;Landroid/view/View;Landroidx/databinding/ViewStubProxy;Landroid/view/View;Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lde/j;->p:J

    iget-object p1, p0, Lde/i;->e:Lde/c;

    invoke-virtual {p0, p1}, Landroidx/databinding/ViewDataBinding;->setContainedBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object p1, p0, Lde/i;->i:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {p1, p0}, Landroidx/databinding/ViewStubProxy;->setContainingBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object p1, p0, Lde/i;->k:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lde/j;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lee/b;)V
    .locals 4

    iput-object p1, p0, Lde/i;->n:Lee/b;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lde/j;->p:J

    const-wide/16 v2, 0x40

    or-long/2addr v0, v2

    iput-wide v0, p0, Lde/j;->p:J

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

    iput-object p1, p0, Lde/i;->m:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lde/j;->p:J

    const-wide/16 v2, 0x20

    or-long/2addr v0, v2

    iput-wide v0, p0, Lde/j;->p:J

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

    iput-object p1, p0, Lde/i;->l:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lde/j;->p:J

    const-wide/16 v2, 0x10

    or-long/2addr v0, v2

    iput-wide v0, p0, Lde/j;->p:J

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
    .locals 28

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lde/j;->p:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lde/j;->p:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lde/i;->l:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-object v6, v1, Lde/i;->m:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-object v7, v1, Lde/i;->n:Lee/b;

    const-wide/16 v8, 0xa4

    and-long v10, v2, v8

    cmp-long v10, v10, v4

    if-eqz v10, :cond_2

    if-eqz v6, :cond_0

    iget-object v10, v6, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->A:Landroidx/lifecycle/MutableLiveData;

    goto :goto_0

    :cond_0
    const/4 v10, 0x0

    :goto_0
    const/4 v12, 0x2

    invoke-virtual {v1, v12, v10}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v10, :cond_1

    invoke-virtual {v10}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Float;

    goto :goto_1

    :cond_1
    const/4 v10, 0x0

    :goto_1
    invoke-static {v10}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v10

    goto :goto_2

    :cond_2
    const/4 v10, 0x0

    :goto_2
    const-wide/16 v12, 0xc3

    and-long/2addr v12, v2

    cmp-long v12, v12, v4

    const-wide/16 v13, 0xc0

    const-wide/16 v15, 0x2000

    const-wide/16 v17, 0x400

    const/4 v11, 0x1

    const-wide/16 v19, 0xc2

    const-wide/16 v21, 0xc1

    const/4 v8, 0x0

    if-eqz v12, :cond_10

    and-long v23, v2, v13

    cmp-long v9, v23, v4

    if-eqz v9, :cond_7

    if-eqz v7, :cond_3

    iget-object v9, v7, Lee/b;->a:Ljava/util/List;

    goto :goto_3

    :cond_3
    const/4 v9, 0x0

    :goto_3
    if-eqz v9, :cond_4

    invoke-interface {v9, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/systemui/shared/recents/model/Task;

    goto :goto_4

    :cond_4
    const/4 v9, 0x0

    :goto_4
    if-eqz v9, :cond_5

    invoke-virtual {v9}, Lcom/android/systemui/shared/recents/model/Task;->getKey()Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    move-result-object v12

    invoke-virtual {v9}, Lcom/android/systemui/shared/recents/model/Task;->getTopComponent()Landroid/content/ComponentName;

    move-result-object v9

    goto :goto_5

    :cond_5
    const/4 v9, 0x0

    const/4 v12, 0x0

    :goto_5
    if-eqz v12, :cond_6

    iget v12, v12, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    goto :goto_6

    :cond_6
    move v12, v8

    :goto_6
    if-eqz v9, :cond_8

    invoke-virtual {v9}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v9

    goto :goto_7

    :cond_7
    move v12, v8

    :cond_8
    const/4 v9, 0x0

    :goto_7
    and-long v23, v2, v21

    cmp-long v23, v23, v4

    if-eqz v23, :cond_b

    if-eqz v7, :cond_9

    move/from16 v24, v11

    goto :goto_8

    :cond_9
    move/from16 v24, v8

    :goto_8
    if-eqz v23, :cond_c

    if-eqz v24, :cond_a

    or-long/2addr v2, v15

    goto :goto_9

    :cond_a
    const-wide/16 v25, 0x1000

    or-long v2, v2, v25

    goto :goto_9

    :cond_b
    move/from16 v24, v8

    :cond_c
    :goto_9
    and-long v25, v2, v19

    cmp-long v23, v25, v4

    if-eqz v23, :cond_f

    if-nez v7, :cond_d

    move/from16 v25, v11

    goto :goto_a

    :cond_d
    move/from16 v25, v8

    :goto_a
    if-eqz v23, :cond_11

    if-eqz v25, :cond_e

    const-wide/16 v26, 0x800

    or-long v2, v2, v26

    goto :goto_b

    :cond_e
    or-long v2, v2, v17

    goto :goto_b

    :cond_f
    move/from16 v25, v8

    goto :goto_b

    :cond_10
    move v12, v8

    move/from16 v24, v12

    move/from16 v25, v24

    const/4 v9, 0x0

    :cond_11
    :goto_b
    and-long v17, v2, v17

    cmp-long v17, v17, v4

    if-eqz v17, :cond_13

    if-eqz v7, :cond_12

    iget-object v13, v7, Lee/b;->f:Landroidx/lifecycle/MutableLiveData;

    goto :goto_c

    :cond_12
    const/4 v13, 0x0

    :goto_c
    invoke-virtual {v1, v11, v13}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v13, :cond_13

    invoke-virtual {v13}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/time/Duration;

    goto :goto_d

    :cond_13
    const/4 v11, 0x0

    :goto_d
    and-long v13, v15, v2

    cmp-long v13, v13, v4

    if-eqz v13, :cond_17

    if-eqz v7, :cond_14

    iget-object v13, v7, Lee/b;->c:Lw8/h0;

    goto :goto_e

    :cond_14
    const/4 v13, 0x0

    :goto_e
    if-eqz v13, :cond_15

    iget-object v13, v13, Lw8/h0;->a:Ljava/lang/Object;

    check-cast v13, Landroidx/lifecycle/MutableLiveData;

    goto :goto_f

    :cond_15
    const/4 v13, 0x0

    :goto_f
    invoke-virtual {v1, v8, v13}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v13, :cond_16

    invoke-virtual {v13}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Boolean;

    goto :goto_10

    :cond_16
    const/4 v13, 0x0

    :goto_10
    invoke-static {v13}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v13

    goto :goto_11

    :cond_17
    move v13, v8

    :goto_11
    and-long v14, v2, v19

    cmp-long v14, v14, v4

    if-eqz v14, :cond_18

    if-eqz v25, :cond_19

    sget-object v11, Ljava/time/Duration;->ZERO:Ljava/time/Duration;

    goto :goto_12

    :cond_18
    const/4 v11, 0x0

    :cond_19
    :goto_12
    and-long v14, v2, v21

    cmp-long v14, v14, v4

    if-eqz v14, :cond_1e

    if-eqz v24, :cond_1a

    goto :goto_13

    :cond_1a
    move v13, v8

    :goto_13
    if-eqz v14, :cond_1c

    if-eqz v13, :cond_1b

    const-wide/16 v14, 0x200

    goto :goto_14

    :cond_1b
    const-wide/16 v14, 0x100

    :goto_14
    or-long/2addr v2, v14

    :cond_1c
    if-eqz v13, :cond_1d

    goto :goto_15

    :cond_1d
    const/16 v8, 0x8

    :cond_1e
    :goto_15
    and-long v13, v2, v19

    cmp-long v13, v13, v4

    if-eqz v13, :cond_1f

    iget-object v13, v1, Lde/i;->e:Lde/c;

    invoke-virtual {v13, v11}, Lde/c;->c(Ljava/time/Duration;)V

    :cond_1f
    const-wide/16 v13, 0xc0

    and-long/2addr v13, v2

    cmp-long v11, v13, v4

    if-eqz v11, :cond_20

    iget-object v11, v1, Lde/i;->e:Lde/c;

    invoke-virtual {v11, v9}, Lde/c;->d(Ljava/lang/String;)V

    iget-object v9, v1, Lde/i;->e:Lde/c;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v9, v11}, Lde/c;->f(Ljava/lang/Integer;)V

    iget-object v9, v1, Lde/i;->i:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v9}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v9

    if-eqz v9, :cond_20

    iget-object v9, v1, Lde/i;->i:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v9}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v9

    const/16 v11, 0x38

    invoke-virtual {v9, v11, v7}, Landroidx/databinding/ViewDataBinding;->setVariable(ILjava/lang/Object;)Z

    :cond_20
    const-wide/16 v11, 0xa0

    and-long/2addr v11, v2

    cmp-long v7, v11, v4

    if-eqz v7, :cond_21

    iget-object v7, v1, Lde/i;->e:Lde/c;

    invoke-virtual {v7, v6}, Lde/c;->e(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;)V

    iget-object v7, v1, Lde/i;->i:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v7}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v7

    if-eqz v7, :cond_21

    iget-object v7, v1, Lde/i;->i:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v7}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v7

    const/16 v9, 0x39

    invoke-virtual {v7, v9, v6}, Landroidx/databinding/ViewDataBinding;->setVariable(ILjava/lang/Object;)Z

    :cond_21
    const-wide/16 v6, 0xa4

    and-long/2addr v6, v2

    cmp-long v6, v6, v4

    if-eqz v6, :cond_22

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v6

    const/16 v7, 0xb

    if-lt v6, v7, :cond_22

    iget-object v6, v1, Lde/i;->h:Landroid/view/View;

    invoke-virtual {v6, v10}, Landroid/view/View;->setScaleX(F)V

    iget-object v6, v1, Lde/i;->h:Landroid/view/View;

    invoke-virtual {v6, v10}, Landroid/view/View;->setScaleY(F)V

    :cond_22
    and-long v6, v2, v21

    cmp-long v6, v6, v4

    if-eqz v6, :cond_23

    iget-object v6, v1, Lde/i;->i:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v6}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v6

    if-nez v6, :cond_23

    iget-object v6, v1, Lde/i;->i:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v6}, Landroidx/databinding/ViewStubProxy;->getViewStub()Landroid/view/ViewStub;

    move-result-object v6

    invoke-virtual {v6, v8}, Landroid/view/ViewStub;->setVisibility(I)V

    :cond_23
    const-wide/16 v6, 0x90

    and-long/2addr v2, v6

    cmp-long v2, v2, v4

    if-eqz v2, :cond_24

    iget-object v2, v1, Lde/i;->k:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {v2, v0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setViewModel(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;)V

    :cond_24
    iget-object v0, v1, Lde/i;->e:Lde/c;

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v1, Lde/i;->i:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    if-eqz v0, :cond_25

    iget-object v0, v1, Lde/i;->i:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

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
    iget-wide v0, p0, Lde/j;->p:J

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

    iget-object p0, p0, Lde/i;->e:Lde/c;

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

    const-wide/16 v0, 0x80

    :try_start_0
    iput-wide v0, p0, Lde/j;->p:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lde/i;->e:Lde/c;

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

    if-eqz p1, :cond_6

    if-eq p1, v1, :cond_4

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    const/4 v2, 0x3

    if-eq p1, v2, :cond_0

    return v0

    :cond_0
    check-cast p2, Lde/c;

    if-nez p3, :cond_1

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lde/j;->p:J

    const-wide/16 v2, 0x8

    or-long/2addr p1, v2

    iput-wide p1, p0, Lde/j;->p:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_3

    monitor-enter p0

    :try_start_1
    iget-wide p1, p0, Lde/j;->p:J

    const-wide/16 v2, 0x4

    or-long/2addr p1, v2

    iput-wide p1, p0, Lde/j;->p:J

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
    check-cast p2, Landroidx/lifecycle/MutableLiveData;

    if-nez p3, :cond_5

    monitor-enter p0

    :try_start_2
    iget-wide p1, p0, Lde/j;->p:J

    const-wide/16 v2, 0x2

    or-long/2addr p1, v2

    iput-wide p1, p0, Lde/j;->p:J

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
    iget-wide p1, p0, Lde/j;->p:J

    const-wide/16 v2, 0x1

    or-long/2addr p1, v2

    iput-wide p1, p0, Lde/j;->p:J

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
.end method

.method public final setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object p0, p0, Lde/i;->e:Lde/c;

    invoke-virtual {p0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    return-void
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x3c

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    invoke-virtual {p0, p2}, Lde/j;->e(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x39

    if-ne v0, p1, :cond_1

    check-cast p2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    invoke-virtual {p0, p2}, Lde/j;->d(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;)V

    goto :goto_0

    :cond_1
    const/16 v0, 0x38

    if-ne v0, p1, :cond_2

    check-cast p2, Lee/b;

    invoke-virtual {p0, p2}, Lde/j;->c(Lee/b;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
