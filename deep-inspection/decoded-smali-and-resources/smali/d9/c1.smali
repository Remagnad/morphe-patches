.class public final Ld9/c1;
.super Ld9/b1;
.source "SourceFile"


# static fields
.field public static final s:Landroid/util/SparseIntArray;


# instance fields
.field public final q:Landroid/widget/ImageView;

.field public r:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Ld9/c1;->s:Landroid/util/SparseIntArray;

    const v1, 0x7f0a028e

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a0052

    const/16 v2, 0x9

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 15

    move-object v11, p0

    move-object/from16 v12, p2

    sget-object v0, Ld9/c1;->s:Landroid/util/SparseIntArray;

    const/16 v1, 0xa

    const/4 v13, 0x0

    move-object/from16 v2, p1

    invoke-static {v2, v12, v1, v13, v0}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v14

    const/16 v0, 0x9

    aget-object v0, v14, v0

    move-object v3, v0

    check-cast v3, Landroid/widget/RelativeLayout;

    const/16 v0, 0x8

    aget-object v0, v14, v0

    move-object v4, v0

    check-cast v4, Landroid/widget/ImageView;

    const/4 v0, 0x3

    aget-object v0, v14, v0

    move-object v5, v0

    check-cast v5, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    const/4 v0, 0x6

    aget-object v0, v14, v0

    move-object v6, v0

    check-cast v6, Landroid/widget/TextView;

    const/4 v0, 0x5

    aget-object v0, v14, v0

    move-object v7, v0

    check-cast v7, Landroid/widget/TextView;

    const/4 v0, 0x7

    aget-object v0, v14, v0

    move-object v8, v0

    check-cast v8, Landroid/widget/TextView;

    const/4 v0, 0x4

    aget-object v0, v14, v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    const/4 v0, 0x1

    aget-object v0, v14, v0

    move-object v10, v0

    check-cast v10, Landroid/widget/RelativeLayout;

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v10}, Ld9/b1;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/RelativeLayout;Landroid/widget/ImageView;Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;Landroid/widget/RelativeLayout;)V

    const-wide/16 v0, -0x1

    iput-wide v0, v11, Ld9/c1;->r:J

    iget-object v0, v11, Ld9/b1;->i:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x0

    aget-object v0, v14, v0

    check-cast v0, Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x2

    aget-object v0, v14, v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, v11, Ld9/c1;->q:Landroid/widget/ImageView;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Ld9/b1;->j:Landroid/widget/TextView;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Ld9/b1;->k:Landroid/widget/TextView;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Ld9/b1;->l:Landroid/widget/TextView;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Ld9/b1;->m:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v11, Ld9/b1;->n:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, v12}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Ld9/c1;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lu9/c;)V
    .locals 4

    iput-object p1, p0, Ld9/b1;->o:Lu9/c;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Ld9/c1;->r:J

    const-wide/16 v2, 0x1

    or-long/2addr v0, v2

    iput-wide v0, p0, Ld9/c1;->r:J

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
    iget-wide v2, v1, Ld9/c1;->r:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Ld9/c1;->r:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Ld9/b1;->o:Lu9/c;

    const-wide/16 v6, 0x3

    and-long v8, v2, v6

    cmp-long v8, v8, v4

    const/4 v9, 0x0

    const/4 v10, 0x0

    if-eqz v8, :cond_12

    if-eqz v0, :cond_0

    iget-object v9, v0, Lu9/c;->d:Ljava/lang/String;

    iget-boolean v11, v0, Lu9/c;->r:Z

    iget-object v12, v0, Lu9/c;->g:Ljava/lang/String;

    iget-object v13, v0, Lu9/c;->f:Ljava/lang/String;

    iget-object v14, v0, Lu9/c;->e:Ljava/lang/String;

    iget-object v15, v0, Lu9/c;->h:Ljava/lang/String;

    iget-object v0, v0, Lu9/c;->y:Ljava/util/List;

    move/from16 v22, v11

    move-object v11, v9

    move-object v9, v12

    move/from16 v12, v22

    goto :goto_0

    :cond_0
    move-object v0, v9

    move-object v11, v0

    move-object v13, v11

    move-object v14, v13

    move-object v15, v14

    move v12, v10

    :goto_0
    if-eqz v8, :cond_2

    if-eqz v12, :cond_1

    const-wide/16 v16, 0x8

    goto :goto_1

    :cond_1
    const-wide/16 v16, 0x4

    :goto_1
    or-long v2, v2, v16

    :cond_2
    iget-object v8, v1, Ld9/c1;->q:Landroid/widget/ImageView;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    if-eqz v12, :cond_3

    const v12, 0x7f08028d

    goto :goto_2

    :cond_3
    const v12, 0x7f08028b

    :goto_2
    invoke-static {v8, v12}, Lk9/c;->E(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v16

    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v17

    and-long v18, v2, v6

    cmp-long v18, v18, v4

    if-eqz v18, :cond_5

    if-eqz v12, :cond_4

    const-wide/16 v18, 0x800

    goto :goto_3

    :cond_4
    const-wide/16 v18, 0x400

    :goto_3
    or-long v2, v2, v18

    :cond_5
    and-long v18, v2, v6

    cmp-long v18, v18, v4

    if-eqz v18, :cond_7

    if-eqz v16, :cond_6

    const-wide/16 v18, 0x80

    goto :goto_4

    :cond_6
    const-wide/16 v18, 0x40

    :goto_4
    or-long v2, v2, v18

    :cond_7
    and-long v18, v2, v6

    cmp-long v18, v18, v4

    if-eqz v18, :cond_9

    if-eqz v17, :cond_8

    const-wide/16 v18, 0x200

    goto :goto_5

    :cond_8
    const-wide/16 v18, 0x100

    :goto_5
    or-long v2, v2, v18

    :cond_9
    if-eqz v0, :cond_a

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_6

    :cond_a
    move v0, v10

    :goto_6
    const/16 v18, 0x8

    if-eqz v12, :cond_b

    move/from16 v12, v18

    goto :goto_7

    :cond_b
    move v12, v10

    :goto_7
    if-eqz v16, :cond_c

    move/from16 v16, v18

    goto :goto_8

    :cond_c
    move/from16 v16, v10

    :goto_8
    if-eqz v17, :cond_d

    move/from16 v17, v18

    goto :goto_9

    :cond_d
    move/from16 v17, v10

    :goto_9
    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_a

    :cond_e
    move v0, v10

    :goto_a
    and-long v19, v2, v6

    cmp-long v19, v19, v4

    if-eqz v19, :cond_10

    if-eqz v0, :cond_f

    const-wide/16 v19, 0x20

    goto :goto_b

    :cond_f
    const-wide/16 v19, 0x10

    :goto_b
    or-long v2, v2, v19

    :cond_10
    if-eqz v0, :cond_11

    move/from16 v10, v18

    :cond_11
    move-object v0, v9

    move/from16 v21, v10

    move-object v9, v11

    move v10, v12

    move/from16 v11, v16

    move/from16 v12, v17

    goto :goto_c

    :cond_12
    move-object v0, v9

    move-object v8, v0

    move-object v13, v8

    move-object v14, v13

    move-object v15, v14

    move v11, v10

    move v12, v11

    move/from16 v21, v12

    :goto_c
    and-long/2addr v2, v6

    cmp-long v2, v2, v4

    if-eqz v2, :cond_13

    iget-object v2, v1, Ld9/b1;->i:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-static {v2, v9}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v2, v1, Ld9/c1;->q:Landroid/widget/ImageView;

    invoke-static {v2, v8}, Landroidx/databinding/adapters/ImageViewBindingAdapter;->setImageDrawable(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V

    iget-object v2, v1, Ld9/b1;->j:Landroid/widget/TextView;

    invoke-static {v2, v0}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v0, v1, Ld9/b1;->j:Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Ld9/b1;->k:Landroid/widget/TextView;

    invoke-static {v0, v13}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v0, v1, Ld9/b1;->k:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Ld9/b1;->l:Landroid/widget/TextView;

    invoke-static {v0, v15}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v0, v1, Ld9/b1;->m:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-static {v0, v14}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v0, v1, Ld9/b1;->m:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {v0, v12}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Ld9/b1;->n:Landroid/widget/RelativeLayout;

    move/from16 v10, v21

    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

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
    iget-wide v0, p0, Ld9/c1;->r:J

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
    iput-wide v0, p0, Ld9/c1;->r:J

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

    invoke-virtual {p0, p2}, Ld9/c1;->c(Lu9/c;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
