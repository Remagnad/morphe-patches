.class public final Lbb/l;
.super Lbb/k;
.source "SourceFile"


# instance fields
.field public p:J


# direct methods
.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 14

    move-object v11, p0

    move-object/from16 v12, p2

    const/16 v0, 0x8

    const/4 v13, 0x0

    move-object v1, p1

    invoke-static {p1, v12, v0, v13, v13}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x5

    aget-object v2, v0, v2

    move-object v3, v2

    check-cast v3, Landroid/widget/ImageView;

    const/4 v2, 0x7

    aget-object v2, v0, v2

    move-object v4, v2

    check-cast v4, Landroid/widget/ImageView;

    const/4 v2, 0x6

    aget-object v2, v0, v2

    move-object v5, v2

    check-cast v5, Landroid/widget/ImageView;

    const/4 v2, 0x4

    aget-object v2, v0, v2

    move-object v6, v2

    check-cast v6, Landroid/widget/ImageView;

    const/4 v2, 0x2

    aget-object v2, v0, v2

    move-object v7, v2

    check-cast v7, Landroid/widget/ImageView;

    const/4 v2, 0x0

    aget-object v2, v0, v2

    move-object v8, v2

    check-cast v8, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    const/4 v2, 0x1

    aget-object v2, v0, v2

    move-object v9, v2

    check-cast v9, Landroid/widget/ImageView;

    const/4 v2, 0x3

    aget-object v0, v0, v2

    move-object v10, v0

    check-cast v10, Landroid/widget/ImageView;

    move-object v0, p0

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v10}, Lbb/k;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;Landroid/widget/ImageView;Landroid/widget/ImageView;)V

    const-wide/16 v0, -0x1

    iput-wide v0, v11, Lbb/l;->p:J

    iget-object v0, v11, Lbb/k;->e:Landroid/widget/ImageView;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Lbb/k;->h:Landroid/widget/ImageView;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Lbb/k;->i:Landroid/widget/ImageView;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Lbb/k;->j:Landroid/widget/ImageView;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Lbb/k;->k:Landroid/widget/ImageView;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Lbb/k;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Lbb/k;->m:Landroid/widget/ImageView;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Lbb/k;->n:Landroid/widget/ImageView;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, v12}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lbb/l;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final executeBindings()V
    .locals 14

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lbb/l;->p:J

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lbb/l;->p:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v4, p0, Lbb/k;->o:Lhb/i0;

    const-wide/16 v5, 0x3

    and-long v7, v0, v5

    cmp-long v7, v7, v2

    const/4 v8, 0x0

    const/4 v9, 0x0

    if-eqz v7, :cond_5

    if-eqz v4, :cond_0

    iget-object v4, v4, Lhb/i0;->H:Lcb/h;

    goto :goto_0

    :cond_0
    move-object v4, v8

    :goto_0
    if-eqz v4, :cond_1

    iget-boolean v8, v4, Lcb/h;->r:Z

    iget-object v4, v4, Lcb/h;->t:Lcb/i;

    goto :goto_1

    :cond_1
    move-object v4, v8

    move v8, v9

    :goto_1
    if-eqz v7, :cond_3

    if-eqz v8, :cond_2

    const-wide/16 v10, 0x8

    goto :goto_2

    :cond_2
    const-wide/16 v10, 0x4

    :goto_2
    or-long/2addr v0, v10

    :cond_3
    iget-object v7, p0, Lbb/k;->h:Landroid/widget/ImageView;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    if-eqz v8, :cond_4

    const v8, 0x7f080208

    goto :goto_3

    :cond_4
    const v8, 0x7f080207

    :goto_3
    invoke-static {v7, v8}, Lk9/c;->E(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    move-object v8, v7

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Lcb/i;->u()I

    move-result v9

    invoke-virtual {v4}, Lcb/i;->s()I

    move-result v7

    invoke-virtual {v4}, Lcb/i;->t()I

    move-result v10

    invoke-virtual {v4}, Lcb/i;->r()I

    move-result v11

    invoke-virtual {v4}, Lcb/i;->m()I

    move-result v12

    invoke-virtual {v4}, Lcb/i;->q()I

    move-result v4

    move v13, v12

    move v12, v9

    move v9, v13

    goto :goto_4

    :cond_5
    move v4, v9

    move v7, v4

    move v10, v7

    move v11, v10

    move v12, v11

    :goto_4
    and-long/2addr v0, v5

    cmp-long v0, v0, v2

    if-eqz v0, :cond_6

    iget-object v0, p0, Lbb/k;->e:Landroid/widget/ImageView;

    invoke-static {v9, v0}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v0, p0, Lbb/k;->e:Landroid/widget/ImageView;

    invoke-static {v0, v11}, Lzl/b;->S(Landroid/view/View;I)V

    iget-object v0, p0, Lbb/k;->e:Landroid/widget/ImageView;

    invoke-static {v9, v0}, Lzl/b;->V(ILandroid/view/View;)V

    iget-object v0, p0, Lbb/k;->h:Landroid/widget/ImageView;

    invoke-static {v0, v8}, Landroidx/databinding/adapters/ImageViewBindingAdapter;->setImageDrawable(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lbb/k;->h:Landroid/widget/ImageView;

    invoke-static {v9, v0}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v0, p0, Lbb/k;->h:Landroid/widget/ImageView;

    invoke-static {v0, v4}, Lzl/b;->S(Landroid/view/View;I)V

    iget-object v0, p0, Lbb/k;->h:Landroid/widget/ImageView;

    invoke-static {v9, v0}, Lzl/b;->V(ILandroid/view/View;)V

    iget-object v0, p0, Lbb/k;->i:Landroid/widget/ImageView;

    invoke-static {v9, v0}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v0, p0, Lbb/k;->i:Landroid/widget/ImageView;

    invoke-static {v0, v11}, Lzl/b;->S(Landroid/view/View;I)V

    iget-object v0, p0, Lbb/k;->i:Landroid/widget/ImageView;

    invoke-static {v9, v0}, Lzl/b;->V(ILandroid/view/View;)V

    iget-object v0, p0, Lbb/k;->j:Landroid/widget/ImageView;

    invoke-static {v9, v0}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v0, p0, Lbb/k;->j:Landroid/widget/ImageView;

    invoke-static {v0, v11}, Lzl/b;->S(Landroid/view/View;I)V

    iget-object v0, p0, Lbb/k;->j:Landroid/widget/ImageView;

    invoke-static {v9, v0}, Lzl/b;->V(ILandroid/view/View;)V

    iget-object v0, p0, Lbb/k;->k:Landroid/widget/ImageView;

    invoke-static {v9, v0}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v0, p0, Lbb/k;->k:Landroid/widget/ImageView;

    invoke-static {v0, v11}, Lzl/b;->S(Landroid/view/View;I)V

    iget-object v0, p0, Lbb/k;->k:Landroid/widget/ImageView;

    invoke-static {v9, v0}, Lzl/b;->V(ILandroid/view/View;)V

    iget-object v0, p0, Lbb/k;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    invoke-static {v9, v0}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v0, p0, Lbb/k;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    invoke-static {v0, v7}, Lzl/b;->S(Landroid/view/View;I)V

    iget-object v0, p0, Lbb/k;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    invoke-static {v0, v10}, Lzl/b;->T(Landroid/view/View;I)V

    iget-object v0, p0, Lbb/k;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    invoke-static {v12, v0}, Lzl/b;->V(ILandroid/view/View;)V

    iget-object v0, p0, Lbb/k;->m:Landroid/widget/ImageView;

    invoke-static {v9, v0}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v0, p0, Lbb/k;->m:Landroid/widget/ImageView;

    invoke-static {v9, v0}, Lzl/b;->V(ILandroid/view/View;)V

    iget-object v0, p0, Lbb/k;->n:Landroid/widget/ImageView;

    invoke-static {v9, v0}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v0, p0, Lbb/k;->n:Landroid/widget/ImageView;

    invoke-static {v0, v11}, Lzl/b;->S(Landroid/view/View;I)V

    iget-object p0, p0, Lbb/k;->n:Landroid/widget/ImageView;

    invoke-static {v9, p0}, Lzl/b;->V(ILandroid/view/View;)V

    :cond_6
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
    iget-wide v0, p0, Lbb/l;->p:J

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
    iput-wide v0, p0, Lbb/l;->p:J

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
    .locals 3

    const/16 v0, 0x43

    if-ne v0, p1, :cond_0

    check-cast p2, Lhb/i0;

    iput-object p2, p0, Lbb/k;->o:Lhb/i0;

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lbb/l;->p:J

    const-wide/16 v1, 0x1

    or-long/2addr p1, v1

    iput-wide p1, p0, Lbb/l;->p:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0, v0}, Landroidx/databinding/BaseObservable;->notifyPropertyChanged(I)V

    invoke-super {p0}, Landroidx/databinding/ViewDataBinding;->requestRebind()V

    const/4 p0, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
