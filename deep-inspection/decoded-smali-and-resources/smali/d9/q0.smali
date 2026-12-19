.class public final Ld9/q0;
.super Ld9/p0;
.source "SourceFile"


# static fields
.field public static final p:Landroid/util/SparseIntArray;


# instance fields
.field public o:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Ld9/q0;->p:Landroid/util/SparseIntArray;

    const v1, 0x7f0a02a3

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a0607

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 12

    sget-object v0, Ld9/q0;->p:Landroid/util/SparseIntArray;

    const/16 v1, 0x8

    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v2, v0}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v1, v0, v1

    move-object v6, v1

    check-cast v6, Landroid/widget/ImageView;

    const/4 v1, 0x6

    aget-object v1, v0, v1

    check-cast v1, Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    aget-object v1, v0, v1

    move-object v7, v1

    check-cast v7, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    const/4 v1, 0x4

    aget-object v1, v0, v1

    move-object v8, v1

    check-cast v8, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    const/4 v1, 0x3

    aget-object v1, v0, v1

    move-object v9, v1

    check-cast v9, Landroid/widget/ImageView;

    const/4 v1, 0x5

    aget-object v1, v0, v1

    move-object v10, v1

    check-cast v10, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    const/4 v1, 0x7

    aget-object v1, v0, v1

    move-object v11, v1

    check-cast v11, Landroid/widget/RelativeLayout;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v3 .. v11}, Ld9/p0;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/ImageView;Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;Landroid/widget/ImageView;Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;Landroid/widget/RelativeLayout;)V

    const-wide/16 v3, -0x1

    iput-wide v3, p0, Ld9/q0;->o:J

    iget-object p1, p0, Ld9/p0;->e:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x0

    aget-object p1, v0, p1

    check-cast p1, Landroid/widget/FrameLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Ld9/p0;->h:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Ld9/p0;->i:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Ld9/p0;->j:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Ld9/p0;->k:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Ld9/q0;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lu9/c;)V
    .locals 4

    iput-object p1, p0, Ld9/p0;->m:Lu9/c;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Ld9/q0;->o:J

    const-wide/16 v2, 0x2

    or-long/2addr v0, v2

    iput-wide v0, p0, Ld9/q0;->o:J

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
    .locals 31

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Ld9/q0;->o:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Ld9/q0;->o:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Ld9/p0;->m:Lu9/c;

    const-wide/16 v6, 0x7

    and-long v8, v2, v6

    cmp-long v8, v8, v4

    const-wide/16 v11, 0x6

    const/4 v15, 0x0

    const/16 v16, 0x0

    if-eqz v8, :cond_15

    and-long v17, v2, v11

    cmp-long v8, v17, v4

    if-eqz v8, :cond_f

    if-eqz v0, :cond_0

    iget-object v13, v0, Lu9/c;->d:Ljava/lang/String;

    iget-object v14, v0, Lu9/c;->f:Ljava/lang/String;

    iget-object v9, v0, Lu9/c;->e:Ljava/lang/String;

    iget-object v10, v0, Lu9/c;->n:Landroid/net/Uri;

    goto :goto_0

    :cond_0
    move-object/from16 v9, v16

    move-object v10, v9

    move-object v13, v10

    move-object v14, v13

    :goto_0
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v21

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v22

    if-nez v10, :cond_1

    const/16 v23, 0x1

    goto :goto_1

    :cond_1
    move/from16 v23, v15

    :goto_1
    if-eqz v10, :cond_2

    const/16 v24, 0x1

    goto :goto_2

    :cond_2
    move/from16 v24, v15

    :goto_2
    if-eqz v8, :cond_4

    if-eqz v21, :cond_3

    const-wide/16 v25, 0x4000

    goto :goto_3

    :cond_3
    const-wide/16 v25, 0x2000

    :goto_3
    or-long v2, v2, v25

    :cond_4
    and-long v25, v2, v11

    cmp-long v8, v25, v4

    if-eqz v8, :cond_6

    if-eqz v22, :cond_5

    const-wide/16 v25, 0x1000

    goto :goto_4

    :cond_5
    const-wide/16 v25, 0x800

    :goto_4
    or-long v2, v2, v25

    :cond_6
    and-long v25, v2, v11

    cmp-long v8, v25, v4

    if-eqz v8, :cond_8

    if-eqz v23, :cond_7

    const-wide/16 v25, 0x100

    goto :goto_5

    :cond_7
    const-wide/16 v25, 0x80

    :goto_5
    or-long v2, v2, v25

    :cond_8
    and-long v25, v2, v11

    cmp-long v8, v25, v4

    if-eqz v8, :cond_a

    if-eqz v24, :cond_9

    const-wide/16 v25, 0x40

    goto :goto_6

    :cond_9
    const-wide/16 v25, 0x20

    :goto_6
    or-long v2, v2, v25

    :cond_a
    if-eqz v21, :cond_b

    const/16 v8, 0x8

    goto :goto_7

    :cond_b
    move v8, v15

    :goto_7
    if-eqz v22, :cond_c

    const/16 v21, 0x8

    goto :goto_8

    :cond_c
    move/from16 v21, v15

    :goto_8
    if-eqz v23, :cond_d

    const/16 v22, 0x8

    goto :goto_9

    :cond_d
    move/from16 v22, v15

    :goto_9
    if-eqz v24, :cond_e

    move/from16 v23, v15

    goto :goto_a

    :cond_e
    const/16 v23, 0x8

    goto :goto_a

    :cond_f
    move v8, v15

    move/from16 v21, v8

    move/from16 v22, v21

    move/from16 v23, v22

    move/from16 v24, v23

    move-object/from16 v9, v16

    move-object v10, v9

    move-object v13, v10

    move-object v14, v13

    :goto_a
    if-eqz v0, :cond_10

    iget-object v11, v0, Lu9/c;->k:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_b

    :cond_10
    move-object/from16 v11, v16

    :goto_b
    invoke-static {v1, v15, v11}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v11, :cond_11

    invoke-interface {v11}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/graphics/drawable/Drawable;

    goto :goto_c

    :cond_11
    move-object/from16 v11, v16

    :goto_c
    if-nez v11, :cond_12

    const/4 v11, 0x1

    goto :goto_d

    :cond_12
    move v11, v15

    :goto_d
    and-long v27, v2, v6

    cmp-long v12, v27, v4

    const-wide/16 v19, 0x400

    if-eqz v12, :cond_14

    if-eqz v11, :cond_13

    or-long v2, v2, v19

    goto :goto_e

    :cond_13
    const-wide/16 v27, 0x200

    or-long v2, v2, v27

    :cond_14
    :goto_e
    move/from16 v12, v21

    move/from16 v29, v22

    move/from16 v30, v23

    goto :goto_f

    :cond_15
    const-wide/16 v19, 0x400

    move v8, v15

    move v11, v8

    move v12, v11

    move/from16 v24, v12

    move/from16 v29, v24

    move/from16 v30, v29

    move-object/from16 v9, v16

    move-object v10, v9

    move-object v13, v10

    move-object v14, v13

    :goto_f
    and-long v19, v2, v19

    cmp-long v19, v19, v4

    if-eqz v19, :cond_17

    if-eqz v0, :cond_16

    iget-object v0, v0, Lu9/c;->l:Landroid/net/Uri;

    goto :goto_10

    :cond_16
    move-object/from16 v0, v16

    :goto_10
    if-nez v0, :cond_17

    const/16 v17, 0x1

    goto :goto_11

    :cond_17
    move/from16 v17, v15

    :goto_11
    and-long v19, v2, v6

    cmp-long v0, v19, v4

    if-eqz v0, :cond_1c

    if-eqz v11, :cond_18

    goto :goto_12

    :cond_18
    move/from16 v17, v15

    :goto_12
    if-eqz v0, :cond_1a

    if-eqz v17, :cond_19

    const-wide/16 v19, 0x10

    goto :goto_13

    :cond_19
    const-wide/16 v19, 0x8

    :goto_13
    or-long v2, v2, v19

    :cond_1a
    if-eqz v17, :cond_1b

    const/16 v18, 0x8

    goto :goto_14

    :cond_1b
    move/from16 v18, v15

    :goto_14
    move/from16 v0, v18

    goto :goto_15

    :cond_1c
    move v0, v15

    :goto_15
    and-long/2addr v6, v2

    cmp-long v6, v6, v4

    if-eqz v6, :cond_1d

    iget-object v6, v1, Ld9/p0;->e:Landroid/widget/ImageView;

    invoke-virtual {v6, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1d
    const-wide/16 v6, 0x6

    and-long/2addr v2, v6

    cmp-long v0, v2, v4

    if-eqz v0, :cond_21

    iget-object v0, v1, Ld9/p0;->h:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-static {v0, v13}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v0, v1, Ld9/p0;->h:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Ld9/p0;->h:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    const-string v2, "view"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v24, :cond_1e

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070686

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v0, v15, v15, v2, v15}, Landroid/view/View;->setPadding(IIII)V

    :cond_1e
    iget-object v0, v1, Ld9/p0;->i:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-static {v0, v9}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v0, v1, Ld9/p0;->i:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {v0, v12}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Ld9/p0;->i:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    const-string v2, "view"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v2, v0, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v2, :cond_20

    const/16 v2, 0xc

    const/16 v3, 0xf

    if-eqz v10, :cond_1f

    move-object v4, v0

    check-cast v4, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v4, v3}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    invoke-virtual {v4, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    sget-object v16, Lmm/n;->a:Lmm/n;

    :cond_1f
    if-nez v16, :cond_20

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    :cond_20
    iget-object v0, v1, Ld9/p0;->j:Landroid/widget/ImageView;

    move/from16 v15, v29

    invoke-virtual {v0, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, v1, Ld9/p0;->k:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-static {v0, v14}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v0, v1, Ld9/p0;->k:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    move/from16 v15, v30

    invoke-virtual {v0, v15}, Landroid/view/View;->setVisibility(I)V

    :cond_21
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
    iget-wide v0, p0, Ld9/q0;->o:J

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
    iput-wide v0, p0, Ld9/q0;->o:J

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
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_1

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Ld9/q0;->o:J

    const-wide/16 v0, 0x1

    or-long/2addr p1, v0

    iput-wide p1, p0, Ld9/q0;->o:J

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

    const/16 v0, 0x27

    if-ne v0, p1, :cond_0

    check-cast p2, Lu9/c;

    invoke-virtual {p0, p2}, Ld9/q0;->c(Lu9/c;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
