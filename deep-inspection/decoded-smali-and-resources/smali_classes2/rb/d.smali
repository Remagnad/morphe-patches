.class public final Lrb/d;
.super Lrb/c;
.source "SourceFile"


# instance fields
.field public i:J


# direct methods
.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v0, v0, v2

    check-cast v0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    invoke-direct {p0, p1, p2, v0}, Lrb/c;-><init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;)V

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lrb/d;->i:J

    iget-object p1, p0, Lrb/c;->e:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lrb/d;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;)V
    .locals 4

    iput-object p1, p0, Lrb/c;->h:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lrb/d;->i:J

    const-wide/16 v2, 0x20

    or-long/2addr v0, v2

    iput-wide v0, p0, Lrb/d;->i:J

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
    .locals 24

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lrb/d;->i:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lrb/d;->i:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lrb/c;->h:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;

    const-wide/16 v6, 0x7f

    and-long/2addr v6, v2

    cmp-long v6, v6, v4

    const-wide/16 v7, 0x70

    const-wide/16 v9, 0x61

    const/4 v11, 0x0

    const-wide/16 v12, 0x68

    const-wide/16 v14, 0x62

    const-wide/16 v16, 0x64

    const/16 v18, 0x0

    if-eqz v6, :cond_12

    and-long v19, v2, v9

    cmp-long v6, v19, v4

    const/16 v19, 0x0

    if-eqz v6, :cond_5

    if-eqz v0, :cond_0

    iget-object v9, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;->p:Landroidx/lifecycle/MutableLiveData;

    goto :goto_0

    :cond_0
    move-object/from16 v9, v19

    :goto_0
    invoke-virtual {v1, v11, v9}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v9, :cond_1

    invoke-virtual {v9}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    goto :goto_1

    :cond_1
    move-object/from16 v9, v19

    :goto_1
    invoke-static {v9}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v9

    if-eqz v6, :cond_3

    if-eqz v9, :cond_2

    const-wide/16 v21, 0x100

    goto :goto_2

    :cond_2
    const-wide/16 v21, 0x80

    :goto_2
    or-long v2, v2, v21

    :cond_3
    if-eqz v9, :cond_4

    goto :goto_3

    :cond_4
    const/16 v6, 0x8

    goto :goto_4

    :cond_5
    :goto_3
    move v6, v11

    :goto_4
    and-long v9, v2, v14

    cmp-long v9, v9, v4

    if-eqz v9, :cond_8

    if-eqz v0, :cond_6

    iget-object v9, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;->t:Landroidx/lifecycle/MutableLiveData;

    goto :goto_5

    :cond_6
    move-object/from16 v9, v19

    :goto_5
    const/4 v10, 0x1

    invoke-virtual {v1, v10, v9}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v9, :cond_7

    invoke-virtual {v9}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Float;

    goto :goto_6

    :cond_7
    move-object/from16 v9, v19

    :goto_6
    invoke-static {v9}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v9

    goto :goto_7

    :cond_8
    move/from16 v9, v18

    :goto_7
    and-long v21, v2, v16

    cmp-long v10, v21, v4

    if-eqz v10, :cond_b

    if-eqz v0, :cond_9

    iget-object v10, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;->r:Landroidx/lifecycle/MutableLiveData;

    goto :goto_8

    :cond_9
    move-object/from16 v10, v19

    :goto_8
    const/4 v11, 0x2

    invoke-virtual {v1, v11, v10}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v10, :cond_a

    invoke-virtual {v10}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Float;

    goto :goto_9

    :cond_a
    move-object/from16 v10, v19

    :goto_9
    invoke-static {v10}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v10

    goto :goto_a

    :cond_b
    move/from16 v10, v18

    :goto_a
    and-long v22, v2, v12

    cmp-long v11, v22, v4

    if-eqz v11, :cond_e

    if-eqz v0, :cond_c

    iget-object v11, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;->x:Landroidx/lifecycle/MutableLiveData;

    goto :goto_b

    :cond_c
    move-object/from16 v11, v19

    :goto_b
    const/4 v12, 0x3

    invoke-virtual {v1, v12, v11}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v11, :cond_d

    invoke-virtual {v11}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    goto :goto_c

    :cond_d
    move-object/from16 v11, v19

    :goto_c
    invoke-static {v11}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v11

    goto :goto_d

    :cond_e
    const/4 v11, 0x0

    :goto_d
    and-long v12, v2, v7

    cmp-long v12, v12, v4

    if-eqz v12, :cond_11

    if-eqz v0, :cond_f

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;->v:Landroidx/lifecycle/MutableLiveData;

    goto :goto_e

    :cond_f
    move-object/from16 v0, v19

    :goto_e
    const/4 v12, 0x4

    invoke-virtual {v1, v12, v0}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v19, v0

    check-cast v19, Ljava/lang/Float;

    :cond_10
    invoke-static/range {v19 .. v19}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v0

    move/from16 v18, v0

    :cond_11
    move/from16 v0, v18

    goto :goto_f

    :cond_12
    move/from16 v0, v18

    move v9, v0

    move v10, v9

    const/4 v6, 0x0

    const/4 v11, 0x0

    :goto_f
    and-long v12, v2, v16

    cmp-long v12, v12, v4

    const/16 v13, 0xb

    if-eqz v12, :cond_13

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v12

    if-lt v12, v13, :cond_13

    iget-object v12, v1, Lrb/c;->e:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    invoke-virtual {v12, v10}, Landroid/view/View;->setScaleX(F)V

    :cond_13
    and-long/2addr v14, v2

    cmp-long v10, v14, v4

    if-eqz v10, :cond_14

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v10

    if-lt v10, v13, :cond_14

    iget-object v10, v1, Lrb/c;->e:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    invoke-virtual {v10, v9}, Landroid/view/View;->setScaleY(F)V

    :cond_14
    and-long/2addr v7, v2

    cmp-long v7, v7, v4

    if-eqz v7, :cond_15

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v7

    if-lt v7, v13, :cond_15

    iget-object v7, v1, Lrb/c;->e:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    invoke-virtual {v7, v0}, Landroid/view/View;->setAlpha(F)V

    :cond_15
    const-wide/16 v7, 0x68

    and-long/2addr v7, v2

    cmp-long v0, v7, v4

    if-eqz v0, :cond_16

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    if-lt v0, v13, :cond_16

    iget-object v0, v1, Lrb/c;->e:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    int-to-float v7, v11

    invoke-virtual {v0, v7}, Landroid/view/View;->setTranslationY(F)V

    :cond_16
    const-wide/16 v7, 0x61

    and-long/2addr v2, v7

    cmp-long v0, v2, v4

    if-eqz v0, :cond_17

    iget-object v0, v1, Lrb/c;->e:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_17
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
    iget-wide v0, p0, Lrb/d;->i:J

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

    const-wide/16 v0, 0x40

    :try_start_0
    iput-wide v0, p0, Lrb/d;->i:J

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
    iget-wide p1, p0, Lrb/d;->i:J

    const-wide/16 v2, 0x10

    or-long/2addr p1, v2

    iput-wide p1, p0, Lrb/d;->i:J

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
    iget-wide p1, p0, Lrb/d;->i:J

    const-wide/16 v2, 0x8

    or-long/2addr p1, v2

    iput-wide p1, p0, Lrb/d;->i:J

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
    iget-wide p1, p0, Lrb/d;->i:J

    const-wide/16 v2, 0x4

    or-long/2addr p1, v2

    iput-wide p1, p0, Lrb/d;->i:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_7

    monitor-enter p0

    :try_start_3
    iget-wide p1, p0, Lrb/d;->i:J

    const-wide/16 v2, 0x2

    or-long/2addr p1, v2

    iput-wide p1, p0, Lrb/d;->i:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_9

    monitor-enter p0

    :try_start_4
    iget-wide p1, p0, Lrb/d;->i:J

    const-wide/16 v2, 0x1

    or-long/2addr p1, v2

    iput-wide p1, p0, Lrb/d;->i:J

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
    .locals 1

    const/16 v0, 0x43

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;

    invoke-virtual {p0, p2}, Lrb/d;->c(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
