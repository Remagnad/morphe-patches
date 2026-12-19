.class public final Lde/n;
.super Lde/m;
.source "SourceFile"

# interfaces
.implements Lhe/a;


# instance fields
.field public final j:Lcom/google/android/material/datepicker/s;

.field public k:J


# direct methods
.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    check-cast v2, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-direct {p0, p1, p2, v2}, Lde/m;-><init>(Ljava/lang/Object;Landroid/view/View;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;)V

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lde/n;->k:J

    iget-object p1, p0, Lde/m;->e:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    new-instance p1, Lcom/google/android/material/datepicker/s;

    const/4 p2, 0x6

    invoke-direct {p1, v0, p2, p0}, Lcom/google/android/material/datepicker/s;-><init>(IILjava/lang/Object;)V

    iput-object p1, p0, Lde/n;->j:Lcom/google/android/material/datepicker/s;

    invoke-virtual {p0}, Lde/n;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final executeBindings()V
    .locals 27

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lde/n;->k:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lde/n;->k:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lde/m;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-object v6, v1, Lde/m;->h:Lee/b;

    const-wide/16 v7, 0xb8

    and-long/2addr v7, v2

    cmp-long v7, v7, v4

    const-wide/16 v8, 0xa8

    const/4 v10, 0x4

    const-wide/16 v12, 0xb0

    const/4 v14, 0x0

    if-eqz v7, :cond_6

    and-long v15, v2, v8

    cmp-long v7, v15, v4

    if-eqz v7, :cond_2

    if-eqz v0, :cond_0

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->A:Landroidx/lifecycle/MutableLiveData;

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    :goto_0
    const/4 v15, 0x3

    invoke-virtual {v1, v15, v7}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v7, :cond_1

    invoke-virtual {v7}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    goto :goto_1

    :cond_1
    const/4 v7, 0x0

    :goto_1
    invoke-static {v7}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v7

    goto :goto_2

    :cond_2
    move v7, v14

    :goto_2
    and-long v15, v2, v12

    cmp-long v15, v15, v4

    if-eqz v15, :cond_5

    if-eqz v0, :cond_3

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    invoke-virtual {v1, v10, v0}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    goto :goto_4

    :cond_4
    const/4 v0, 0x0

    :goto_4
    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v14

    :cond_5
    move v0, v14

    move v14, v7

    goto :goto_5

    :cond_6
    move v0, v14

    :goto_5
    const-wide/16 v15, 0xc7

    and-long/2addr v15, v2

    cmp-long v7, v15, v4

    const-wide/16 v15, 0xc4

    const-wide/16 v17, 0xc2

    const-wide/16 v19, 0x800

    const-wide/16 v21, 0xc1

    const/4 v11, 0x0

    if-eqz v7, :cond_11

    and-long v23, v2, v21

    cmp-long v7, v23, v4

    const/4 v10, 0x1

    if-eqz v7, :cond_9

    if-eqz v6, :cond_7

    move/from16 v24, v10

    goto :goto_6

    :cond_7
    move/from16 v24, v11

    :goto_6
    if-eqz v7, :cond_a

    if-eqz v24, :cond_8

    or-long v2, v2, v19

    goto :goto_7

    :cond_8
    const-wide/16 v25, 0x400

    or-long v2, v2, v25

    goto :goto_7

    :cond_9
    move/from16 v24, v11

    :cond_a
    :goto_7
    const-wide/16 v25, 0xc6

    and-long v25, v2, v25

    cmp-long v7, v25, v4

    if-eqz v7, :cond_12

    if-eqz v6, :cond_b

    iget-object v7, v6, Lee/b;->c:Lw8/h0;

    goto :goto_8

    :cond_b
    const/4 v7, 0x0

    :goto_8
    and-long v25, v2, v17

    cmp-long v25, v25, v4

    if-eqz v25, :cond_d

    if-eqz v7, :cond_c

    iget-object v8, v7, Lw8/h0;->d:Ljava/lang/Object;

    check-cast v8, Landroidx/lifecycle/MutableLiveData;

    goto :goto_9

    :cond_c
    const/4 v8, 0x0

    :goto_9
    invoke-virtual {v1, v10, v8}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v8, :cond_d

    invoke-virtual {v8}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    goto :goto_a

    :cond_d
    const/4 v8, 0x0

    :goto_a
    and-long v9, v2, v15

    cmp-long v9, v9, v4

    if-eqz v9, :cond_10

    if-eqz v7, :cond_e

    iget-object v9, v7, Lw8/h0;->b:Ljava/lang/Object;

    check-cast v9, Landroidx/lifecycle/MutableLiveData;

    goto :goto_b

    :cond_e
    const/4 v9, 0x0

    :goto_b
    const/4 v10, 0x2

    invoke-virtual {v1, v10, v9}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v9, :cond_f

    invoke-virtual {v9}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    goto :goto_c

    :cond_f
    const/4 v9, 0x0

    :goto_c
    invoke-static {v9}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v9

    goto :goto_d

    :cond_10
    move v9, v11

    goto :goto_d

    :cond_11
    move/from16 v24, v11

    :cond_12
    move v9, v11

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_d
    and-long v19, v2, v19

    cmp-long v10, v19, v4

    if-eqz v10, :cond_16

    if-eqz v6, :cond_13

    iget-object v7, v6, Lee/b;->c:Lw8/h0;

    :cond_13
    if-eqz v7, :cond_14

    iget-object v6, v7, Lw8/h0;->a:Ljava/lang/Object;

    check-cast v6, Landroidx/lifecycle/MutableLiveData;

    goto :goto_e

    :cond_14
    const/4 v6, 0x0

    :goto_e
    invoke-virtual {v1, v11, v6}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v6, :cond_15

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    goto :goto_f

    :cond_15
    const/4 v6, 0x0

    :goto_f
    invoke-static {v6}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v6

    goto :goto_10

    :cond_16
    move v6, v11

    :goto_10
    and-long v19, v2, v21

    cmp-long v7, v19, v4

    const/16 v10, 0x8

    if-eqz v7, :cond_1b

    if-eqz v24, :cond_17

    goto :goto_11

    :cond_17
    move v6, v11

    :goto_11
    if-eqz v7, :cond_19

    if-eqz v6, :cond_18

    const-wide/16 v19, 0x200

    goto :goto_12

    :cond_18
    const-wide/16 v19, 0x100

    :goto_12
    or-long v2, v2, v19

    :cond_19
    if-eqz v6, :cond_1a

    goto :goto_13

    :cond_1a
    move v11, v10

    :cond_1b
    :goto_13
    and-long v6, v12, v2

    cmp-long v6, v6, v4

    const/16 v7, 0xb

    if-eqz v6, :cond_1c

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v6

    if-lt v6, v7, :cond_1c

    iget-object v6, v1, Lde/m;->e:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {v6, v0}, Landroid/view/View;->setAlpha(F)V

    :cond_1c
    const-wide/16 v12, 0xa8

    and-long/2addr v12, v2

    cmp-long v0, v12, v4

    if-eqz v0, :cond_1d

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    if-lt v0, v7, :cond_1d

    iget-object v0, v1, Lde/m;->e:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {v0, v14}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setScaleX(F)V

    iget-object v0, v1, Lde/m;->e:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {v0, v14}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setScaleY(F)V

    :cond_1d
    and-long v6, v2, v21

    cmp-long v0, v6, v4

    if-eqz v0, :cond_1e

    iget-object v0, v1, Lde/m;->e:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {v0, v11}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setVisibility(I)V

    :cond_1e
    and-long v6, v2, v15

    cmp-long v0, v6, v4

    if-eqz v0, :cond_1f

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    if-lt v0, v10, :cond_1f

    iget-object v0, v1, Lde/m;->e:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {v0, v9}, Landroid/widget/ImageView;->setColorFilter(I)V

    :cond_1f
    const-wide/16 v6, 0x80

    and-long/2addr v6, v2

    cmp-long v0, v6, v4

    if-eqz v0, :cond_20

    iget-object v0, v1, Lde/m;->e:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iget-object v6, v1, Lde/n;->j:Lcom/google/android/material/datepicker/s;

    invoke-virtual {v0, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_20
    and-long v2, v2, v17

    cmp-long v0, v2, v4

    if-eqz v0, :cond_21

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    const/4 v2, 0x4

    if-lt v0, v2, :cond_21

    iget-object v0, v1, Lde/m;->e:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {v0, v8}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_21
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
    iget-wide v0, p0, Lde/n;->k:J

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

    const-wide/16 v0, 0x80

    :try_start_0
    iput-wide v0, p0, Lde/n;->k:J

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
    iget-wide p1, p0, Lde/n;->k:J

    const-wide/16 v2, 0x10

    or-long/2addr p1, v2

    iput-wide p1, p0, Lde/n;->k:J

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
    iget-wide p1, p0, Lde/n;->k:J

    const-wide/16 v2, 0x8

    or-long/2addr p1, v2

    iput-wide p1, p0, Lde/n;->k:J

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
    iget-wide p1, p0, Lde/n;->k:J

    const-wide/16 v2, 0x4

    or-long/2addr p1, v2

    iput-wide p1, p0, Lde/n;->k:J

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
    iget-wide p1, p0, Lde/n;->k:J

    const-wide/16 v2, 0x2

    or-long/2addr p1, v2

    iput-wide p1, p0, Lde/n;->k:J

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
    iget-wide p1, p0, Lde/n;->k:J

    const-wide/16 v2, 0x1

    or-long/2addr p1, v2

    iput-wide p1, p0, Lde/n;->k:J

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

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 3

    const/16 v0, 0x39

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iput-object p2, p0, Lde/m;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lde/n;->k:J

    const-wide/16 v1, 0x20

    or-long/2addr p1, v1

    iput-wide p1, p0, Lde/n;->k:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0, v0}, Landroidx/databinding/BaseObservable;->notifyPropertyChanged(I)V

    invoke-super {p0}, Landroidx/databinding/ViewDataBinding;->requestRebind()V

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_0
    const/16 v0, 0x38

    if-ne v0, p1, :cond_1

    check-cast p2, Lee/b;

    iput-object p2, p0, Lde/m;->h:Lee/b;

    monitor-enter p0

    :try_start_2
    iget-wide p1, p0, Lde/n;->k:J

    const-wide/16 v1, 0x40

    or-long/2addr p1, v1

    iput-wide p1, p0, Lde/n;->k:J

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-virtual {p0, v0}, Landroidx/databinding/BaseObservable;->notifyPropertyChanged(I)V

    invoke-super {p0}, Landroidx/databinding/ViewDataBinding;->requestRebind()V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
