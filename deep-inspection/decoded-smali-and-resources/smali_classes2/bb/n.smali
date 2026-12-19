.class public final Lbb/n;
.super Lbb/m;
.source "SourceFile"


# instance fields
.field public j:J


# direct methods
.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v0, v0, v2

    check-cast v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPreview;

    invoke-direct {p0, p1, p2, v0}, Lbb/m;-><init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPreview;)V

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lbb/n;->j:J

    iget-object p1, p0, Lbb/m;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPreview;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lbb/n;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final executeBindings()V
    .locals 13

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lbb/n;->j:J

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lbb/n;->j:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v4, p0, Lbb/m;->h:Lhb/i0;

    iget-object v5, p0, Lbb/m;->i:Lcom/honeyspace/sdk/source/entity/FolderItem;

    const-wide/16 v6, 0xa

    and-long/2addr v6, v0

    cmp-long v6, v6, v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    if-eqz v6, :cond_2

    if-eqz v4, :cond_0

    iget-object v4, v4, Lhb/i0;->H:Lcb/h;

    goto :goto_0

    :cond_0
    move-object v4, v8

    :goto_0
    if-eqz v4, :cond_1

    iget-object v4, v4, Lcb/h;->t:Lcb/i;

    goto :goto_1

    :cond_1
    move-object v4, v8

    :goto_1
    if-eqz v4, :cond_2

    invoke-virtual {v4}, Lcb/i;->y()I

    move-result v9

    invoke-virtual {v4}, Lcb/i;->z()I

    move-result v10

    invoke-virtual {v4}, Lcb/i;->x()I

    move-result v4

    goto :goto_2

    :cond_2
    move v4, v7

    move v9, v4

    move v10, v9

    :goto_2
    const-wide/16 v11, 0xd

    and-long/2addr v0, v11

    cmp-long v0, v0, v2

    if-eqz v0, :cond_4

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    goto :goto_3

    :cond_3
    move-object v1, v8

    :goto_3
    invoke-virtual {p0, v7, v1}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/graphics/drawable/Drawable;

    :cond_4
    if-eqz v6, :cond_5

    iget-object v1, p0, Lbb/m;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPreview;

    invoke-static {v10, v1}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v1, p0, Lbb/m;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPreview;

    invoke-static {v1, v4}, Lzl/b;->S(Landroid/view/View;I)V

    iget-object v1, p0, Lbb/m;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPreview;

    invoke-static {v1, v9}, Lzl/b;->T(Landroid/view/View;I)V

    iget-object v1, p0, Lbb/m;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPreview;

    invoke-static {v10, v1}, Lzl/b;->V(ILandroid/view/View;)V

    :cond_5
    if-eqz v0, :cond_6

    iget-object p0, p0, Lbb/m;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPreview;

    const-string v0, "view"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v8, :cond_6

    invoke-virtual {v8}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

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
    iget-wide v0, p0, Lbb/n;->j:J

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

    const-wide/16 v0, 0x8

    :try_start_0
    iput-wide v0, p0, Lbb/n;->j:J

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
    check-cast p2, Landroidx/lifecycle/MutableLiveData;

    if-nez p3, :cond_1

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lbb/n;->j:J

    const-wide/16 v0, 0x1

    or-long/2addr p1, v0

    iput-wide p1, p0, Lbb/n;->j:J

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
    .locals 3

    const/16 v0, 0x43

    if-ne v0, p1, :cond_0

    check-cast p2, Lhb/i0;

    iput-object p2, p0, Lbb/m;->h:Lhb/i0;

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lbb/n;->j:J

    const-wide/16 v1, 0x2

    or-long/2addr p1, v1

    iput-wide p1, p0, Lbb/n;->j:J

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
    const/16 v0, 0x19

    if-ne v0, p1, :cond_1

    check-cast p2, Lcom/honeyspace/sdk/source/entity/FolderItem;

    iput-object p2, p0, Lbb/m;->i:Lcom/honeyspace/sdk/source/entity/FolderItem;

    monitor-enter p0

    :try_start_2
    iget-wide p1, p0, Lbb/n;->j:J

    const-wide/16 v1, 0x4

    or-long/2addr p1, v1

    iput-wide p1, p0, Lbb/n;->j:J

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
