.class public final Lbb/b;
.super Lbb/a;
.source "SourceFile"


# instance fields
.field public k:J


# direct methods
.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 9

    const/4 v0, 0x3

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x1

    aget-object v2, v0, v2

    move-object v6, v2

    check-cast v6, Lcom/honeyspace/ui/honeypots/folder/presentation/BlurBackground;

    const/4 v2, 0x0

    aget-object v2, v0, v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;

    const/4 v2, 0x2

    aget-object v0, v0, v2

    move-object v8, v0

    check-cast v8, Landroid/view/View;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v3 .. v8}, Lbb/a;-><init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/folder/presentation/BlurBackground;Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;Landroid/view/View;)V

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lbb/b;->k:J

    iget-object p1, p0, Lbb/a;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/BlurBackground;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lbb/a;->h:Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lbb/a;->i:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lbb/b;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lhb/i0;)V
    .locals 4

    iput-object p1, p0, Lbb/a;->j:Lhb/i0;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lbb/b;->k:J

    const-wide/16 v2, 0x1

    or-long/2addr v0, v2

    iput-wide v0, p0, Lbb/b;->k:J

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
    .locals 14

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lbb/b;->k:J

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lbb/b;->k:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v4, p0, Lbb/a;->j:Lhb/i0;

    const-wide/16 v5, 0x3

    and-long v7, v0, v5

    cmp-long v7, v7, v2

    const/4 v8, 0x0

    if-eqz v7, :cond_d

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Lhb/i0;->K0()Z

    move-result v9

    invoke-virtual {v4}, Lhb/i0;->n0()Z

    move-result v10

    iget-object v11, v4, Lhb/i0;->H:Lcb/h;

    invoke-virtual {v4}, Lhb/i0;->r0()Z

    move-result v4

    goto :goto_0

    :cond_0
    const/4 v11, 0x0

    move v4, v8

    move v9, v4

    move v10, v9

    :goto_0
    if-eqz v7, :cond_2

    if-eqz v9, :cond_1

    const-wide/16 v12, 0x200

    goto :goto_1

    :cond_1
    const-wide/16 v12, 0x100

    :goto_1
    or-long/2addr v0, v12

    :cond_2
    and-long v12, v0, v5

    cmp-long v7, v12, v2

    if-eqz v7, :cond_4

    if-eqz v10, :cond_3

    const-wide/16 v12, 0x20

    goto :goto_2

    :cond_3
    const-wide/16 v12, 0x10

    :goto_2
    or-long/2addr v0, v12

    :cond_4
    and-long v12, v0, v5

    cmp-long v7, v12, v2

    if-eqz v7, :cond_6

    if-eqz v4, :cond_5

    const-wide/16 v12, 0x80

    goto :goto_3

    :cond_5
    const-wide/16 v12, 0x40

    :goto_3
    or-long/2addr v0, v12

    :cond_6
    iget-object v7, p0, Lbb/a;->i:Landroid/view/View;

    if-eqz v9, :cond_7

    const v9, 0x7f0600ed

    goto :goto_4

    :cond_7
    const v9, 0x7f0600ec

    :goto_4
    invoke-static {v7, v9}, Landroidx/databinding/ViewDataBinding;->getColorFromResource(Landroid/view/View;I)I

    move-result v7

    const/16 v9, 0x8

    if-eqz v10, :cond_8

    move v10, v8

    goto :goto_5

    :cond_8
    move v10, v9

    :goto_5
    if-eqz v4, :cond_9

    move v9, v8

    :cond_9
    if-eqz v11, :cond_a

    iget-boolean v8, v11, Lcb/h;->r:Z

    :cond_a
    and-long v11, v0, v5

    cmp-long v4, v11, v2

    if-eqz v4, :cond_c

    if-eqz v8, :cond_b

    const-wide/16 v11, 0x8

    goto :goto_6

    :cond_b
    const-wide/16 v11, 0x4

    :goto_6
    or-long/2addr v0, v11

    :cond_c
    move v4, v8

    move v8, v10

    goto :goto_7

    :cond_d
    move v4, v8

    move v7, v4

    move v9, v7

    :goto_7
    and-long/2addr v0, v5

    cmp-long v0, v0, v2

    if-eqz v0, :cond_e

    iget-object v0, p0, Lbb/a;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/BlurBackground;

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lbb/a;->i:Landroid/view/View;

    invoke-static {v7}, Landroidx/databinding/adapters/Converters;->convertColorToDrawable(I)Landroid/graphics/drawable/ColorDrawable;

    move-result-object v1

    invoke-static {v0, v1}, Landroidx/databinding/adapters/ViewBindingAdapter;->setBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lbb/a;->i:Landroid/view/View;

    invoke-virtual {v0, v9}, Landroid/view/View;->setVisibility(I)V

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    const/16 v1, 0xb

    if-lt v0, v1, :cond_e

    iget-object p0, p0, Lbb/a;->h:Lcom/honeyspace/ui/honeypots/folder/presentation/DialogFolderContainer;

    int-to-float v0, v4

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    :cond_e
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
    iget-wide v0, p0, Lbb/b;->k:J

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
    iput-wide v0, p0, Lbb/b;->k:J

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

    const/16 v0, 0x43

    if-ne v0, p1, :cond_0

    check-cast p2, Lhb/i0;

    invoke-virtual {p0, p2}, Lbb/b;->c(Lhb/i0;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
