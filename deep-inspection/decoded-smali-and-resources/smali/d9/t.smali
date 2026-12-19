.class public final Ld9/t;
.super Ld9/s;
.source "SourceFile"


# instance fields
.field public n:J


# direct methods
.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 10

    const/4 v0, 0x4

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x3

    aget-object v2, v0, v2

    move-object v6, v2

    check-cast v6, Landroid/widget/ImageView;

    const/4 v2, 0x0

    aget-object v2, v0, v2

    move-object v7, v2

    check-cast v7, Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    aget-object v2, v0, v2

    move-object v8, v2

    check-cast v8, Landroid/widget/ImageView;

    const/4 v2, 0x2

    aget-object v0, v0, v2

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v3 .. v9}, Ld9/s;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;)V

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Ld9/t;->n:J

    iget-object p1, p0, Ld9/s;->e:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Ld9/s;->h:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Ld9/s;->i:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Ld9/s;->j:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Ld9/t;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Boolean;)V
    .locals 4

    iput-object p1, p0, Ld9/s;->l:Ljava/lang/Boolean;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Ld9/t;->n:J

    const-wide/16 v2, 0x2

    or-long/2addr v0, v2

    iput-wide v0, p0, Ld9/t;->n:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x24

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

.method public final d(Lu9/c;)V
    .locals 4

    iput-object p1, p0, Ld9/s;->k:Lu9/c;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Ld9/t;->n:J

    const-wide/16 v2, 0x1

    or-long/2addr v0, v2

    iput-wide v0, p0, Ld9/t;->n:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x27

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
    .locals 23

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Ld9/t;->n:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Ld9/t;->n:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Ld9/s;->k:Lu9/c;

    iget-object v6, v1, Ld9/s;->l:Ljava/lang/Boolean;

    const-wide/16 v7, 0x5

    and-long v9, v2, v7

    cmp-long v9, v9, v4

    const/16 v10, 0x8

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    if-eqz v9, :cond_4

    if-eqz v0, :cond_0

    iget-object v14, v0, Lu9/c;->w:Lum/a;

    goto :goto_0

    :cond_0
    move-object v14, v12

    :goto_0
    if-nez v14, :cond_1

    move v14, v11

    goto :goto_1

    :cond_1
    move v14, v13

    :goto_1
    if-eqz v9, :cond_3

    if-eqz v14, :cond_2

    const-wide/16 v15, 0x10

    goto :goto_2

    :cond_2
    const-wide/16 v15, 0x8

    :goto_2
    or-long/2addr v2, v15

    :cond_3
    if-eqz v14, :cond_4

    move v9, v10

    goto :goto_3

    :cond_4
    move v9, v13

    :goto_3
    const-wide/16 v14, 0x7

    and-long v16, v2, v14

    cmp-long v16, v16, v4

    const-wide/16 v17, 0x40

    const-wide/16 v19, 0x6

    if-eqz v16, :cond_b

    invoke-static {v6}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v6

    if-eqz v16, :cond_6

    if-eqz v6, :cond_5

    or-long v2, v2, v17

    goto :goto_4

    :cond_5
    const-wide/16 v21, 0x20

    or-long v2, v2, v21

    :cond_6
    :goto_4
    and-long v21, v2, v19

    cmp-long v16, v21, v4

    if-eqz v16, :cond_8

    if-eqz v6, :cond_7

    const-wide/16 v21, 0x100

    goto :goto_5

    :cond_7
    const-wide/16 v21, 0x80

    :goto_5
    or-long v2, v2, v21

    :cond_8
    and-long v21, v2, v19

    cmp-long v16, v21, v4

    if-eqz v16, :cond_9

    if-eqz v6, :cond_a

    :cond_9
    move v10, v13

    :cond_a
    move v13, v6

    goto :goto_6

    :cond_b
    move v10, v13

    :goto_6
    const-wide/16 v21, 0x60

    and-long v21, v2, v21

    cmp-long v6, v21, v4

    if-eqz v6, :cond_e

    if-eqz v0, :cond_c

    iget-object v0, v0, Lu9/c;->d:Ljava/lang/String;

    goto :goto_7

    :cond_c
    move-object v0, v12

    :goto_7
    and-long v16, v2, v17

    cmp-long v6, v16, v4

    if-eqz v6, :cond_d

    if-eqz v0, :cond_d

    invoke-virtual {v0, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    goto :goto_8

    :cond_d
    move-object v6, v12

    goto :goto_8

    :cond_e
    move-object v0, v12

    move-object v6, v0

    :goto_8
    and-long/2addr v14, v2

    cmp-long v11, v14, v4

    if-eqz v11, :cond_10

    if-eqz v13, :cond_f

    move-object v12, v6

    goto :goto_9

    :cond_f
    move-object v12, v0

    :cond_10
    :goto_9
    and-long v6, v2, v7

    cmp-long v0, v6, v4

    if-eqz v0, :cond_11

    iget-object v0, v1, Ld9/s;->e:Landroid/widget/ImageView;

    invoke-virtual {v0, v9}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_11
    and-long v2, v2, v19

    cmp-long v0, v2, v4

    if-eqz v0, :cond_12

    iget-object v0, v1, Ld9/s;->i:Landroid/widget/ImageView;

    invoke-virtual {v0, v10}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_12
    if-eqz v11, :cond_13

    iget-object v0, v1, Ld9/s;->j:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-static {v0, v12}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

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
    iget-wide v0, p0, Ld9/t;->n:J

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
    iput-wide v0, p0, Ld9/t;->n:J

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

    const/16 v0, 0x27

    if-ne v0, p1, :cond_0

    check-cast p2, Lu9/c;

    invoke-virtual {p0, p2}, Ld9/t;->d(Lu9/c;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x24

    if-ne v0, p1, :cond_1

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p0, p2}, Ld9/t;->c(Ljava/lang/Boolean;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
