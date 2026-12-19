.class public final Lde/p;
.super Lde/o;
.source "SourceFile"


# instance fields
.field public final j:Landroid/widget/LinearLayout;

.field public k:J


# direct methods
.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x1

    aget-object v2, v0, v2

    check-cast v2, Landroid/widget/TextView;

    invoke-direct {p0, p1, p2, v2}, Lde/o;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/TextView;)V

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lde/p;->k:J

    const/4 p1, 0x0

    aget-object p1, v0, p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lde/p;->j:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lde/o;->e:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lde/p;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lpe/g;)V
    .locals 4

    iput-object p1, p0, Lde/o;->h:Lpe/g;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lde/p;->k:J

    const-wide/16 v2, 0x1

    or-long/2addr v0, v2

    iput-wide v0, p0, Lde/p;->k:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x3a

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
    .locals 19

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lde/p;->k:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lde/p;->k:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lde/o;->h:Lpe/g;

    const-wide/16 v6, 0x3

    and-long v8, v2, v6

    cmp-long v8, v8, v4

    const-wide/16 v9, 0x4

    const/4 v11, 0x0

    const/4 v12, 0x0

    if-eqz v8, :cond_3

    invoke-virtual/range {p0 .. p0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v13

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lpe/g;->c()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Lpe/g;->e()Z

    move-result v14

    invoke-virtual {v0}, Lpe/g;->f()Z

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v12

    move v14, v0

    :goto_0
    if-eqz v8, :cond_2

    if-eqz v14, :cond_1

    const-wide/16 v15, 0x8

    or-long/2addr v2, v15

    goto :goto_1

    :cond_1
    or-long/2addr v2, v9

    :cond_2
    :goto_1
    move-object v8, v11

    move-object v11, v13

    goto :goto_2

    :cond_3
    move-object v8, v11

    move v0, v12

    move v14, v0

    :goto_2
    and-long/2addr v9, v2

    cmp-long v9, v9, v4

    if-eqz v9, :cond_4

    xor-int/lit8 v9, v0, 0x1

    goto :goto_3

    :cond_4
    move v9, v12

    :goto_3
    and-long v15, v2, v6

    cmp-long v10, v15, v4

    const-wide/16 v15, 0x10

    const-wide/16 v17, 0x20

    if-eqz v10, :cond_7

    if-eqz v14, :cond_5

    const/4 v9, 0x1

    :cond_5
    if-eqz v10, :cond_8

    if-eqz v9, :cond_6

    or-long v2, v2, v17

    goto :goto_4

    :cond_6
    or-long/2addr v2, v15

    goto :goto_4

    :cond_7
    move v9, v12

    :cond_8
    :goto_4
    and-long v13, v2, v17

    cmp-long v10, v13, v4

    if-eqz v10, :cond_9

    const v10, 0x7f0b012b

    goto :goto_5

    :cond_9
    move v10, v12

    :goto_5
    and-long v13, v2, v15

    cmp-long v13, v13, v4

    if-eqz v13, :cond_a

    const v12, 0x7f0b012a

    :cond_a
    and-long/2addr v2, v6

    cmp-long v2, v2, v4

    if-eqz v2, :cond_c

    if-eqz v9, :cond_b

    goto :goto_6

    :cond_b
    move v10, v12

    :goto_6
    if-eqz v11, :cond_c

    invoke-virtual {v11, v10}, Landroid/content/res/Resources;->getFloat(I)F

    move-result v3

    goto :goto_7

    :cond_c
    const/4 v3, 0x0

    :goto_7
    if-eqz v2, :cond_d

    iget-object v2, v1, Lde/p;->j:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, v1, Lde/o;->e:Landroid/widget/TextView;

    invoke-static {v0, v8}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    const/16 v2, 0xb

    if-lt v0, v2, :cond_d

    iget-object v0, v1, Lde/o;->e:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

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
    iget-wide v0, p0, Lde/p;->k:J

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

    const-wide/16 v0, 0x2

    :try_start_0
    iput-wide v0, p0, Lde/p;->k:J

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
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x3a

    if-ne v0, p1, :cond_0

    check-cast p2, Lpe/g;

    invoke-virtual {p0, p2}, Lde/p;->c(Lpe/g;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
