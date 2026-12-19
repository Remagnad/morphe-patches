.class public final Lbb/v;
.super Lbb/u;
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

    check-cast v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderTitle;

    invoke-direct {p0, p1, p2, v0}, Lbb/u;-><init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderTitle;)V

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lbb/v;->i:J

    iget-object p1, p0, Lbb/u;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderTitle;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lbb/v;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lhb/i0;)V
    .locals 4

    iput-object p1, p0, Lbb/u;->h:Lhb/i0;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lbb/v;->i:J

    const-wide/16 v2, 0x2

    or-long/2addr v0, v2

    iput-wide v0, p0, Lbb/v;->i:J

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
    .locals 18

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lbb/v;->i:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lbb/v;->i:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lbb/u;->h:Lhb/i0;

    const-wide/16 v6, 0x7

    and-long v8, v2, v6

    cmp-long v8, v8, v4

    const-wide/16 v9, 0x6

    const/4 v11, 0x0

    const/4 v12, 0x0

    if-eqz v8, :cond_b

    and-long v13, v2, v9

    cmp-long v8, v13, v4

    if-eqz v8, :cond_8

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lhb/i0;->S0()Z

    move-result v13

    iget-object v14, v0, Lhb/i0;->H:Lcb/h;

    goto :goto_0

    :cond_0
    move-object v14, v11

    move v13, v12

    :goto_0
    if-eqz v8, :cond_2

    if-eqz v13, :cond_1

    const-wide/16 v15, 0x10

    goto :goto_1

    :cond_1
    const-wide/16 v15, 0x8

    :goto_1
    or-long/2addr v2, v15

    :cond_2
    xor-int/lit8 v8, v13, 0x1

    if-eqz v14, :cond_3

    iget-object v13, v14, Lcb/h;->t:Lcb/i;

    iget-boolean v14, v14, Lcb/h;->o:Z

    goto :goto_2

    :cond_3
    move-object v13, v11

    move v14, v12

    :goto_2
    and-long v15, v2, v9

    cmp-long v15, v15, v4

    if-eqz v15, :cond_5

    if-eqz v14, :cond_4

    const-wide/16 v15, 0x40

    goto :goto_3

    :cond_4
    const-wide/16 v15, 0x20

    :goto_3
    or-long/2addr v2, v15

    :cond_5
    if-eqz v13, :cond_6

    invoke-virtual {v13}, Lcb/i;->D()I

    move-result v15

    invoke-virtual {v13}, Lcb/i;->E()I

    move-result v16

    invoke-virtual {v13}, Lcb/i;->A()I

    move-result v17

    invoke-virtual {v13}, Lcb/i;->C()I

    move-result v13

    goto :goto_4

    :cond_6
    move v13, v12

    move v15, v13

    move/from16 v16, v15

    move/from16 v17, v16

    :goto_4
    if-eqz v14, :cond_7

    const v14, 0x800015

    goto :goto_5

    :cond_7
    const v14, 0x800013

    goto :goto_5

    :cond_8
    move v8, v12

    move v13, v8

    move v14, v13

    move v15, v14

    move/from16 v16, v15

    move/from16 v17, v16

    :goto_5
    if-eqz v0, :cond_9

    iget-object v0, v0, Lhb/i0;->v:Landroidx/lifecycle/MutableLiveData;

    goto :goto_6

    :cond_9
    move-object v0, v11

    :goto_6
    invoke-virtual {v1, v12, v0}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    move-object v11, v0

    :cond_a
    move v12, v8

    move/from16 v8, v16

    move/from16 v0, v17

    goto :goto_7

    :cond_b
    move v0, v12

    move v8, v0

    move v13, v8

    move v14, v13

    move v15, v14

    :goto_7
    and-long/2addr v9, v2

    cmp-long v9, v9, v4

    if-eqz v9, :cond_c

    iget-object v9, v1, Lbb/u;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderTitle;

    invoke-virtual {v9, v12}, Landroid/view/View;->setEnabled(Z)V

    iget-object v9, v1, Lbb/u;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderTitle;

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v9, v1, Lbb/u;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderTitle;

    invoke-static {v0, v9}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v0, v1, Lbb/u;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderTitle;

    invoke-static {v0, v13}, Lzl/b;->S(Landroid/view/View;I)V

    iget-object v0, v1, Lbb/u;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderTitle;

    invoke-static {v0, v15}, Lzl/b;->T(Landroid/view/View;I)V

    iget-object v0, v1, Lbb/u;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderTitle;

    invoke-static {v8, v0}, Lzl/b;->V(ILandroid/view/View;)V

    :cond_c
    and-long/2addr v2, v6

    cmp-long v0, v2, v4

    if-eqz v0, :cond_d

    iget-object v0, v1, Lbb/u;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderTitle;

    invoke-static {v0, v11}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    :cond_d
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
    iget-wide v0, p0, Lbb/v;->i:J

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

    const-wide/16 v0, 0x4

    :try_start_0
    iput-wide v0, p0, Lbb/v;->i:J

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
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    return v0

    :cond_0
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_1

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lbb/v;->i:J

    const-wide/16 v0, 0x1

    or-long/2addr p1, v0

    iput-wide p1, p0, Lbb/v;->i:J

    monitor-exit p0

    const/4 v0, 0x1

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
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x43

    if-ne v0, p1, :cond_0

    check-cast p2, Lhb/i0;

    invoke-virtual {p0, p2}, Lbb/v;->c(Lhb/i0;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
