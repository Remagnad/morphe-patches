.class public final Lde/b;
.super Lde/a;
.source "SourceFile"


# static fields
.field public static final o:Landroid/util/SparseIntArray;


# instance fields
.field public n:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lde/b;->o:Landroid/util/SparseIntArray;

    const v1, 0x7f0a0241

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 5

    sget-object v0, Lde/b;->o:Landroid/util/SparseIntArray;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v2, v0}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v1, v0, v1

    check-cast v1, Landroid/widget/Button;

    const/4 v3, 0x2

    aget-object v3, v0, v3

    check-cast v3, Landroidx/constraintlayout/widget/Guideline;

    invoke-direct {p0, p1, p2, v1, v3}, Lde/a;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/Button;Landroidx/constraintlayout/widget/Guideline;)V

    const-wide/16 v3, -0x1

    iput-wide v3, p0, Lde/b;->n:J

    iget-object p1, p0, Lde/a;->e:Landroid/widget/Button;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x0

    aget-object p1, v0, p1

    check-cast p1, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lde/b;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lue/c0;)V
    .locals 4

    iput-object p1, p0, Lde/a;->m:Lue/c0;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lde/b;->n:J

    const-wide/16 v2, 0x4

    or-long/2addr v0, v2

    iput-wide v0, p0, Lde/b;->n:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x8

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

.method public final d(Ljava/lang/Boolean;)V
    .locals 4

    iput-object p1, p0, Lde/a;->l:Ljava/lang/Boolean;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lde/b;->n:J

    const-wide/16 v2, 0x8

    or-long/2addr v0, v2

    iput-wide v0, p0, Lde/b;->n:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0xc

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

.method public final e(Ljava/lang/Boolean;)V
    .locals 4

    iput-object p1, p0, Lde/a;->i:Ljava/lang/Boolean;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lde/b;->n:J

    const-wide/16 v2, 0x2

    or-long/2addr v0, v2

    iput-wide v0, p0, Lde/b;->n:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0xd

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
    .locals 22

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lde/b;->n:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lde/b;->n:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lde/a;->k:Ljava/lang/Integer;

    iget-object v6, v1, Lde/a;->i:Ljava/lang/Boolean;

    iget-object v7, v1, Lde/a;->m:Lue/c0;

    iget-object v8, v1, Lde/a;->l:Ljava/lang/Boolean;

    iget-object v9, v1, Lde/a;->j:Ljava/lang/Integer;

    const-wide/16 v10, 0x21

    and-long v12, v2, v10

    cmp-long v12, v12, v4

    const/4 v13, 0x0

    if-eqz v12, :cond_0

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v13

    :goto_0
    const-wide/16 v14, 0x31

    and-long/2addr v14, v2

    cmp-long v14, v14, v4

    const/4 v15, 0x0

    if-eqz v14, :cond_2

    invoke-virtual/range {p0 .. p0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v14

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    if-eqz v12, :cond_1

    if-eqz v14, :cond_1

    invoke-virtual {v14, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto :goto_1

    :cond_1
    move v0, v13

    goto :goto_1

    :cond_2
    move v0, v13

    move-object v14, v15

    :goto_1
    const-wide/16 v16, 0x22

    and-long v18, v2, v16

    cmp-long v12, v18, v4

    if-eqz v12, :cond_5

    invoke-static {v6}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v6

    if-eqz v12, :cond_4

    if-eqz v6, :cond_3

    const-wide/16 v18, 0x80

    goto :goto_2

    :cond_3
    const-wide/16 v18, 0x40

    :goto_2
    or-long v2, v2, v18

    :cond_4
    if-eqz v6, :cond_6

    :cond_5
    move v6, v13

    goto :goto_3

    :cond_6
    const/16 v6, 0x8

    :goto_3
    const-wide/16 v18, 0x28

    and-long v20, v2, v18

    cmp-long v12, v20, v4

    if-eqz v12, :cond_9

    invoke-static {v8}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v8

    if-eqz v12, :cond_8

    if-eqz v8, :cond_7

    const-wide/16 v20, 0x200

    goto :goto_4

    :cond_7
    const-wide/16 v20, 0x100

    :goto_4
    or-long v2, v2, v20

    :cond_8
    xor-int/lit8 v8, v8, 0x1

    goto :goto_5

    :cond_9
    move v8, v13

    :goto_5
    const-wide/16 v20, 0x30

    and-long v20, v2, v20

    cmp-long v12, v20, v4

    if-eqz v12, :cond_a

    invoke-static {v9}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v9

    if-eqz v14, :cond_a

    invoke-virtual {v14, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v13

    :cond_a
    and-long v18, v2, v18

    cmp-long v9, v18, v4

    if-eqz v9, :cond_b

    iget-object v9, v1, Lde/a;->e:Landroid/widget/Button;

    invoke-virtual {v9, v8}, Landroid/view/View;->setEnabled(Z)V

    :cond_b
    and-long v8, v2, v10

    cmp-long v8, v8, v4

    if-eqz v8, :cond_c

    iget-object v8, v1, Lde/a;->e:Landroid/widget/Button;

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    :cond_c
    if-eqz v12, :cond_d

    iget-object v0, v1, Lde/a;->e:Landroid/widget/Button;

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setMinWidth(I)V

    :cond_d
    and-long v8, v2, v16

    cmp-long v0, v8, v4

    if-eqz v0, :cond_e

    iget-object v0, v1, Lde/a;->e:Landroid/widget/Button;

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_e
    const-wide/16 v8, 0x24

    and-long/2addr v2, v8

    cmp-long v0, v2, v4

    if-eqz v0, :cond_13

    iget-object v0, v1, Lde/a;->e:Landroid/widget/Button;

    const-string v1, "button"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "buttonStyleSet"

    invoke-static {v7, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget v2, v7, Lue/c0;->a:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v2, v1, Landroid/graphics/drawable/RippleDrawable;

    if-eqz v2, :cond_f

    check-cast v1, Landroid/graphics/drawable/RippleDrawable;

    goto :goto_6

    :cond_f
    move-object v1, v15

    :goto_6
    if-eqz v1, :cond_10

    const/high16 v2, 0x1020000

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    goto :goto_7

    :cond_10
    move-object v1, v15

    :goto_7
    instance-of v2, v1, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v2, :cond_11

    move-object v15, v1

    check-cast v15, Landroid/graphics/drawable/GradientDrawable;

    :cond_11
    if-eqz v15, :cond_12

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Ln0/g;->a:Ljava/lang/Object;

    iget v2, v7, Lue/c0;->b:I

    invoke-static {v1, v2}, Lo0/c;->a(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v15, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :cond_12
    if-eqz v15, :cond_13

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070101

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v2, Ln0/g;->a:Ljava/lang/Object;

    iget v2, v7, Lue/c0;->c:I

    invoke-static {v0, v2}, Lo0/c;->a(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v15, v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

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

.method public final f(Ljava/lang/Integer;)V
    .locals 4

    iput-object p1, p0, Lde/a;->k:Ljava/lang/Integer;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lde/b;->n:J

    const-wide/16 v2, 0x1

    or-long/2addr v0, v2

    iput-wide v0, p0, Lde/b;->n:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x2b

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

.method public final g(Ljava/lang/Integer;)V
    .locals 4

    iput-object p1, p0, Lde/a;->j:Ljava/lang/Integer;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lde/b;->n:J

    const-wide/16 v2, 0x10

    or-long/2addr v0, v2

    iput-wide v0, p0, Lde/b;->n:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x2c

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

.method public final hasPendingBindings()Z
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lde/b;->n:J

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

    const-wide/16 v0, 0x20

    :try_start_0
    iput-wide v0, p0, Lde/b;->n:J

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

    const/16 v0, 0x2b

    if-ne v0, p1, :cond_0

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p0, p2}, Lde/b;->f(Ljava/lang/Integer;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0xd

    if-ne v0, p1, :cond_1

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p0, p2}, Lde/b;->e(Ljava/lang/Boolean;)V

    goto :goto_0

    :cond_1
    const/16 v0, 0x8

    if-ne v0, p1, :cond_2

    check-cast p2, Lue/c0;

    invoke-virtual {p0, p2}, Lde/b;->c(Lue/c0;)V

    goto :goto_0

    :cond_2
    const/16 v0, 0xc

    if-ne v0, p1, :cond_3

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p0, p2}, Lde/b;->d(Ljava/lang/Boolean;)V

    goto :goto_0

    :cond_3
    const/16 v0, 0x2c

    if-ne v0, p1, :cond_4

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p0, p2}, Lde/b;->g(Ljava/lang/Integer;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_4
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
