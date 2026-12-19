.class public final Lbb/p;
.super Lbb/o;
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

    check-cast v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    invoke-direct {p0, p1, p2, v0}, Lbb/o;-><init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;)V

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lbb/p;->i:J

    iget-object p1, p0, Lbb/o;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lbb/p;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lhb/i0;)V
    .locals 4

    iput-object p1, p0, Lbb/o;->h:Lhb/i0;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lbb/p;->i:J

    const-wide/16 v2, 0x2

    or-long/2addr v0, v2

    iput-wide v0, p0, Lbb/p;->i:J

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
    iget-wide v2, v1, Lbb/p;->i:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lbb/p;->i:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lbb/o;->h:Lhb/i0;

    const-wide/16 v6, 0x7

    and-long v8, v2, v6

    cmp-long v8, v8, v4

    const/4 v9, 0x0

    const-wide/16 v11, 0x100

    const-wide/16 v13, 0x6

    if-eqz v8, :cond_a

    and-long v15, v2, v13

    cmp-long v8, v15, v4

    if-eqz v8, :cond_7

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lhb/i0;->S0()Z

    move-result v15

    iget-object v10, v0, Lhb/i0;->H:Lcb/h;

    goto :goto_0

    :cond_0
    move v15, v9

    const/4 v10, 0x0

    :goto_0
    if-eqz v8, :cond_2

    if-eqz v15, :cond_1

    const-wide/16 v17, 0x10

    goto :goto_1

    :cond_1
    const-wide/16 v17, 0x8

    :goto_1
    or-long v2, v2, v17

    :cond_2
    xor-int/lit8 v8, v15, 0x1

    if-eqz v10, :cond_3

    iget-boolean v15, v10, Lcb/h;->n:Z

    iget-object v6, v10, Lcb/h;->t:Lcb/i;

    goto :goto_2

    :cond_3
    move v15, v9

    const/4 v6, 0x0

    :goto_2
    and-long v19, v2, v13

    cmp-long v7, v19, v4

    if-eqz v7, :cond_5

    if-eqz v15, :cond_4

    or-long/2addr v2, v11

    goto :goto_3

    :cond_4
    const-wide/16 v19, 0x80

    or-long v2, v2, v19

    :cond_5
    :goto_3
    if-eqz v6, :cond_6

    invoke-virtual {v6}, Lcb/i;->D()I

    move-result v7

    invoke-virtual {v6}, Lcb/i;->B()I

    move-result v19

    invoke-virtual {v6}, Lcb/i;->C()I

    move-result v20

    invoke-virtual {v6}, Lcb/i;->E()I

    move-result v21

    invoke-virtual {v6}, Lcb/i;->A()I

    move-result v6

    goto :goto_4

    :cond_6
    move v6, v9

    move v7, v6

    move/from16 v19, v7

    move/from16 v20, v19

    move/from16 v21, v20

    goto :goto_4

    :cond_7
    move v6, v9

    move v7, v6

    move v8, v7

    move v15, v8

    move/from16 v19, v15

    move/from16 v20, v19

    move/from16 v21, v20

    const/4 v10, 0x0

    :goto_4
    if-eqz v0, :cond_8

    iget-object v0, v0, Lhb/i0;->v:Landroidx/lifecycle/MutableLiveData;

    goto :goto_5

    :cond_8
    const/4 v0, 0x0

    :goto_5
    invoke-virtual {v1, v9, v0}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    move/from16 v9, v19

    move/from16 v22, v20

    move/from16 v23, v21

    goto :goto_6

    :cond_9
    move/from16 v9, v19

    move/from16 v22, v20

    move/from16 v23, v21

    const/4 v0, 0x0

    goto :goto_6

    :cond_a
    move v6, v9

    move v7, v6

    move v8, v7

    move v15, v8

    move/from16 v22, v15

    move/from16 v23, v22

    const/4 v0, 0x0

    const/4 v10, 0x0

    :goto_6
    and-long/2addr v11, v2

    cmp-long v11, v11, v4

    if-eqz v11, :cond_f

    if-eqz v10, :cond_b

    iget-boolean v10, v10, Lcb/h;->o:Z

    goto :goto_7

    :cond_b
    const/4 v10, 0x0

    :goto_7
    if-eqz v11, :cond_d

    if-eqz v10, :cond_c

    const-wide/16 v11, 0x40

    goto :goto_8

    :cond_c
    const-wide/16 v11, 0x20

    :goto_8
    or-long/2addr v2, v11

    :cond_d
    if-eqz v10, :cond_e

    const v10, 0x800005

    goto :goto_9

    :cond_e
    const v10, 0x800003

    goto :goto_9

    :cond_f
    const/4 v10, 0x0

    :goto_9
    and-long v11, v2, v13

    cmp-long v11, v11, v4

    if-eqz v11, :cond_11

    if-eqz v15, :cond_10

    goto :goto_a

    :cond_10
    const/16 v10, 0x11

    goto :goto_a

    :cond_11
    const/4 v10, 0x0

    :goto_a
    if-eqz v11, :cond_12

    iget-object v11, v1, Lbb/o;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    invoke-virtual {v11, v8}, Landroid/view/View;->setEnabled(Z)V

    iget-object v11, v1, Lbb/o;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    invoke-virtual {v11, v8}, Landroid/view/View;->setFocusable(Z)V

    iget-object v8, v1, Lbb/o;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v8, v1, Lbb/o;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    int-to-float v9, v9

    invoke-static {v8, v9}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingLeft(Landroid/view/View;F)V

    iget-object v8, v1, Lbb/o;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    invoke-static {v8, v9}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingRight(Landroid/view/View;F)V

    iget-object v8, v1, Lbb/o;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    invoke-static {v6, v8}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v6, v1, Lbb/o;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    move/from16 v9, v22

    invoke-static {v6, v9}, Lzl/b;->S(Landroid/view/View;I)V

    iget-object v6, v1, Lbb/o;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    invoke-static {v6, v7}, Lzl/b;->T(Landroid/view/View;I)V

    iget-object v6, v1, Lbb/o;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    move/from16 v9, v23

    invoke-static {v9, v6}, Lzl/b;->V(ILandroid/view/View;)V

    :cond_12
    const-wide/16 v6, 0x7

    and-long/2addr v2, v6

    cmp-long v2, v2, v4

    if-eqz v2, :cond_13

    iget-object v1, v1, Lbb/o;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    invoke-static {v1, v0}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    :cond_13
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
    iget-wide v0, p0, Lbb/p;->i:J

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
    iput-wide v0, p0, Lbb/p;->i:J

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
    iget-wide p1, p0, Lbb/p;->i:J

    const-wide/16 v0, 0x1

    or-long/2addr p1, v0

    iput-wide p1, p0, Lbb/p;->i:J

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

    invoke-virtual {p0, p2}, Lbb/p;->c(Lhb/i0;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
