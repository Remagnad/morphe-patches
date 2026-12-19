.class public final Ld9/l;
.super Ld9/k;
.source "SourceFile"


# static fields
.field public static final o:Landroid/util/SparseIntArray;


# instance fields
.field public final l:Landroid/view/View;

.field public final m:Landroid/widget/RelativeLayout;

.field public n:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Ld9/l;->o:Landroid/util/SparseIntArray;

    const v1, 0x7f0a026a

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 10

    sget-object v0, Ld9/l;->o:Landroid/util/SparseIntArray;

    const/4 v1, 0x7

    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v2, v0}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x3

    aget-object v1, v0, v1

    move-object v6, v1

    check-cast v6, Landroid/widget/TextView;

    const/4 v1, 0x4

    aget-object v1, v0, v1

    move-object v7, v1

    check-cast v7, Landroid/widget/ImageView;

    const/4 v1, 0x5

    aget-object v1, v0, v1

    move-object v8, v1

    check-cast v8, Landroid/widget/TextView;

    const/4 v1, 0x6

    aget-object v1, v0, v1

    move-object v9, v1

    check-cast v9, Landroid/widget/LinearLayout;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v3 .. v9}, Ld9/k;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V

    const-wide/16 v3, -0x1

    iput-wide v3, p0, Ld9/l;->n:J

    iget-object p1, p0, Ld9/k;->e:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Ld9/k;->h:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Ld9/k;->i:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x0

    aget-object p1, v0, p1

    check-cast p1, Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x1

    aget-object p1, v0, p1

    check-cast p1, Landroid/view/View;

    iput-object p1, p0, Ld9/l;->l:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x2

    aget-object p1, v0, p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Ld9/l;->m:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Ld9/l;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lt9/a;)V
    .locals 4

    iput-object p1, p0, Ld9/k;->k:Lt9/a;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Ld9/l;->n:J

    const-wide/16 v2, 0x1

    or-long/2addr v0, v2

    iput-wide v0, p0, Ld9/l;->n:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x9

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
    iget-wide v2, v1, Ld9/l;->n:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Ld9/l;->n:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Ld9/k;->k:Lt9/a;

    const-wide/16 v6, 0x3

    and-long v8, v2, v6

    cmp-long v8, v8, v4

    const/4 v9, 0x0

    const/4 v10, 0x0

    if-eqz v8, :cond_f

    const/4 v11, 0x1

    if-eqz v0, :cond_1

    iget-object v9, v0, Lt9/a;->j:Lum/c;

    if-eqz v9, :cond_0

    move v9, v11

    goto :goto_0

    :cond_0
    move v9, v10

    :goto_0
    iget v12, v0, Lt9/a;->n:I

    iget-object v13, v0, Lt9/a;->k:Ljava/lang/String;

    iget-object v14, v0, Lt9/a;->e:Landroid/graphics/Bitmap;

    iget-object v15, v0, Lt9/a;->c:Ljava/lang/String;

    iget-object v0, v0, Lt9/a;->i:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v0, v9

    move-object v13, v0

    move-object v14, v13

    move-object v15, v14

    move v9, v10

    move v12, v9

    :goto_1
    if-eqz v8, :cond_3

    if-eqz v9, :cond_2

    const-wide/16 v16, 0x8

    goto :goto_2

    :cond_2
    const-wide/16 v16, 0x4

    :goto_2
    or-long v2, v2, v16

    :cond_3
    const/16 v8, 0x8

    if-eqz v9, :cond_4

    move v9, v10

    goto :goto_3

    :cond_4
    move v9, v8

    :goto_3
    if-nez v14, :cond_5

    move v14, v11

    goto :goto_4

    :cond_5
    move v14, v10

    :goto_4
    and-long v16, v2, v6

    cmp-long v16, v16, v4

    if-eqz v16, :cond_7

    if-eqz v14, :cond_6

    const-wide/16 v16, 0x80

    goto :goto_5

    :cond_6
    const-wide/16 v16, 0x40

    :goto_5
    or-long v2, v2, v16

    :cond_7
    if-eqz v15, :cond_8

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v16

    goto :goto_6

    :cond_8
    move/from16 v16, v10

    :goto_6
    if-eqz v14, :cond_9

    move v14, v8

    goto :goto_7

    :cond_9
    move v14, v10

    :goto_7
    if-lez v16, :cond_a

    goto :goto_8

    :cond_a
    move v11, v10

    :goto_8
    and-long v16, v2, v6

    cmp-long v16, v16, v4

    if-eqz v16, :cond_c

    if-eqz v11, :cond_b

    const-wide/16 v16, 0x20

    or-long v2, v2, v16

    const-wide/16 v16, 0x200

    goto :goto_9

    :cond_b
    const-wide/16 v16, 0x10

    or-long v2, v2, v16

    const-wide/16 v16, 0x100

    :goto_9
    or-long v2, v2, v16

    :cond_c
    if-eqz v11, :cond_d

    move/from16 v16, v8

    goto :goto_a

    :cond_d
    move/from16 v16, v10

    :goto_a
    if-eqz v11, :cond_e

    goto :goto_b

    :cond_e
    move v10, v8

    :goto_b
    move v8, v9

    move-object v9, v13

    move/from16 v11, v16

    move/from16 v18, v12

    move v12, v10

    move/from16 v10, v18

    goto :goto_c

    :cond_f
    move-object v0, v9

    move-object v15, v0

    move v8, v10

    move v11, v8

    move v12, v11

    move v14, v12

    :goto_c
    and-long/2addr v2, v6

    cmp-long v2, v2, v4

    if-eqz v2, :cond_11

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v2

    const/4 v3, 0x4

    if-lt v2, v3, :cond_10

    iget-object v2, v1, Ld9/k;->e:Landroid/widget/TextView;

    invoke-virtual {v2, v9}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_10
    iget-object v2, v1, Ld9/k;->e:Landroid/widget/TextView;

    invoke-static {v2, v0}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v0, v1, Ld9/k;->e:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Ld9/k;->h:Landroid/widget/ImageView;

    invoke-virtual {v0, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, v1, Ld9/k;->i:Landroid/widget/TextView;

    invoke-static {v0, v15}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v0, v1, Ld9/l;->l:Landroid/view/View;

    invoke-virtual {v0, v11}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Ld9/l;->l:Landroid/view/View;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2}, Lxn/s;->f0(Landroid/view/View;Ljava/lang/Integer;)V

    iget-object v0, v1, Ld9/l;->m:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v12}, Landroid/view/View;->setVisibility(I)V

    :cond_11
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
    iget-wide v0, p0, Ld9/l;->n:J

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
    iput-wide v0, p0, Ld9/l;->n:J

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

    const/16 v0, 0x9

    if-ne v0, p1, :cond_0

    check-cast p2, Lt9/a;

    invoke-virtual {p0, p2}, Ld9/l;->c(Lt9/a;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
