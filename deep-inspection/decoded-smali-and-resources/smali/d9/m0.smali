.class public final Ld9/m0;
.super Ld9/l0;
.source "SourceFile"


# static fields
.field public static final u:Landroid/util/SparseIntArray;


# instance fields
.field public final r:Landroidx/cardview/widget/CardView;

.field public final s:Landroid/widget/FrameLayout;

.field public t:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Ld9/m0;->u:Landroid/util/SparseIntArray;

    const v1, 0x7f0a02a3

    const/16 v2, 0xa

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a0404

    const/16 v2, 0xb

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a014e

    const/16 v2, 0xc

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 16

    move-object/from16 v12, p0

    move-object/from16 v13, p2

    sget-object v0, Ld9/m0;->u:Landroid/util/SparseIntArray;

    const/16 v1, 0xd

    const/4 v14, 0x0

    move-object/from16 v2, p1

    invoke-static {v2, v13, v1, v14, v0}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v15

    const/16 v0, 0xc

    aget-object v0, v15, v0

    move-object v3, v0

    check-cast v3, Landroid/widget/FrameLayout;

    const/4 v0, 0x2

    aget-object v0, v15, v0

    move-object v4, v0

    check-cast v4, Landroid/widget/ImageView;

    const/16 v0, 0xa

    aget-object v0, v15, v0

    move-object v5, v0

    check-cast v5, Landroid/widget/LinearLayout;

    const/16 v0, 0x9

    aget-object v0, v15, v0

    move-object v6, v0

    check-cast v6, Landroid/widget/TextView;

    const/4 v0, 0x3

    aget-object v0, v15, v0

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    const/16 v0, 0xb

    aget-object v0, v15, v0

    check-cast v0, Landroid/widget/RelativeLayout;

    const/4 v0, 0x5

    aget-object v0, v15, v0

    move-object v8, v0

    check-cast v8, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    const/4 v0, 0x6

    aget-object v0, v15, v0

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    const/4 v0, 0x4

    aget-object v0, v15, v0

    move-object v10, v0

    check-cast v10, Landroid/widget/ImageView;

    const/4 v0, 0x7

    aget-object v0, v15, v0

    move-object v11, v0

    check-cast v11, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v11}, Ld9/l0;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;Landroid/widget/ImageView;Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;)V

    const-wide/16 v0, -0x1

    iput-wide v0, v12, Ld9/m0;->t:J

    iget-object v0, v12, Ld9/l0;->h:Landroid/widget/ImageView;

    invoke-virtual {v0, v14}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v12, Ld9/l0;->j:Landroid/widget/TextView;

    invoke-virtual {v0, v14}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x0

    aget-object v0, v15, v0

    check-cast v0, Landroid/widget/FrameLayout;

    invoke-virtual {v0, v14}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x1

    aget-object v0, v15, v0

    check-cast v0, Landroidx/cardview/widget/CardView;

    iput-object v0, v12, Ld9/m0;->r:Landroidx/cardview/widget/CardView;

    invoke-virtual {v0, v14}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/16 v0, 0x8

    aget-object v0, v15, v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, v12, Ld9/m0;->s:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v14}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v12, Ld9/l0;->k:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {v0, v14}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v12, Ld9/l0;->l:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {v0, v14}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v12, Ld9/l0;->m:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {v0, v14}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v12, Ld9/l0;->n:Landroid/widget/ImageView;

    invoke-virtual {v0, v14}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v12, Ld9/l0;->o:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {v0, v14}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v12, v13}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Ld9/m0;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lu9/c;)V
    .locals 4

    iput-object p1, p0, Ld9/l0;->p:Lu9/c;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Ld9/m0;->t:J

    const-wide/16 v2, 0x2

    or-long/2addr v0, v2

    iput-wide v0, p0, Ld9/m0;->t:J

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
    .locals 33

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Ld9/m0;->t:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Ld9/m0;->t:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Ld9/l0;->p:Lu9/c;

    const-wide/16 v6, 0x7

    and-long v8, v2, v6

    cmp-long v8, v8, v4

    const-wide/16 v11, 0x6

    if-eqz v8, :cond_19

    and-long v17, v2, v11

    cmp-long v8, v17, v4

    if-eqz v8, :cond_12

    if-eqz v0, :cond_0

    iget-object v14, v0, Lu9/c;->d:Ljava/lang/String;

    iget-object v15, v0, Lu9/c;->g:Ljava/lang/String;

    iget-object v9, v0, Lu9/c;->f:Ljava/lang/String;

    iget-object v10, v0, Lu9/c;->e:Ljava/lang/String;

    iget-object v6, v0, Lu9/c;->i:Ljava/lang/String;

    iget v7, v0, Lu9/c;->p:I

    iget-object v13, v0, Lu9/c;->n:Landroid/net/Uri;

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_0
    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v23

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v24

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v25

    if-eqz v6, :cond_1

    const/16 v26, 0x1

    goto :goto_1

    :cond_1
    const/16 v26, 0x0

    :goto_1
    if-nez v13, :cond_2

    const/16 v27, 0x1

    goto :goto_2

    :cond_2
    const/16 v27, 0x0

    :goto_2
    if-eqz v13, :cond_3

    const/4 v13, 0x1

    goto :goto_3

    :cond_3
    const/4 v13, 0x0

    :goto_3
    if-eqz v8, :cond_5

    if-eqz v23, :cond_4

    const-wide/32 v28, 0x40000

    goto :goto_4

    :cond_4
    const-wide/32 v28, 0x20000

    :goto_4
    or-long v2, v2, v28

    :cond_5
    and-long v28, v2, v11

    cmp-long v8, v28, v4

    if-eqz v8, :cond_7

    if-eqz v24, :cond_6

    const-wide/16 v28, 0x1000

    goto :goto_5

    :cond_6
    const-wide/16 v28, 0x800

    :goto_5
    or-long v2, v2, v28

    :cond_7
    and-long v28, v2, v11

    cmp-long v8, v28, v4

    if-eqz v8, :cond_9

    if-eqz v25, :cond_8

    const-wide/32 v28, 0x10000

    goto :goto_6

    :cond_8
    const-wide/32 v28, 0x8000

    :goto_6
    or-long v2, v2, v28

    :cond_9
    and-long v28, v2, v11

    cmp-long v8, v28, v4

    if-eqz v8, :cond_b

    if-eqz v26, :cond_a

    const-wide/16 v28, 0x100

    or-long v2, v2, v28

    const-wide/16 v28, 0x4000

    goto :goto_7

    :cond_a
    const-wide/16 v28, 0x80

    or-long v2, v2, v28

    const-wide/16 v28, 0x2000

    :goto_7
    or-long v2, v2, v28

    :cond_b
    and-long v28, v2, v11

    cmp-long v8, v28, v4

    if-eqz v8, :cond_d

    if-eqz v27, :cond_c

    const-wide/16 v28, 0x40

    goto :goto_8

    :cond_c
    const-wide/16 v28, 0x20

    :goto_8
    or-long v2, v2, v28

    :cond_d
    if-eqz v23, :cond_e

    const/16 v8, 0x8

    goto :goto_9

    :cond_e
    const/4 v8, 0x0

    :goto_9
    if-eqz v24, :cond_f

    const/16 v23, 0x8

    goto :goto_a

    :cond_f
    const/16 v23, 0x0

    :goto_a
    if-eqz v25, :cond_10

    const/16 v24, 0x8

    goto :goto_b

    :cond_10
    const/16 v24, 0x0

    :goto_b
    if-eqz v26, :cond_11

    const/16 v25, 0x0

    goto :goto_c

    :cond_11
    const/16 v25, 0x8

    :goto_c
    if-eqz v27, :cond_13

    const/16 v27, 0x8

    goto :goto_d

    :cond_12
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    :cond_13
    const/16 v27, 0x0

    :goto_d
    if-eqz v0, :cond_14

    iget-object v11, v0, Lu9/c;->k:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_e

    :cond_14
    const/4 v11, 0x0

    :goto_e
    const/4 v12, 0x0

    invoke-static {v1, v12, v11}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v11, :cond_15

    invoke-interface {v11}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/graphics/drawable/Drawable;

    goto :goto_f

    :cond_15
    const/4 v11, 0x0

    :goto_f
    if-nez v11, :cond_16

    const/4 v12, 0x1

    goto :goto_10

    :cond_16
    const/4 v12, 0x0

    :goto_10
    const-wide/16 v21, 0x7

    and-long v30, v2, v21

    cmp-long v11, v30, v4

    if-eqz v11, :cond_18

    if-eqz v12, :cond_17

    const-wide/16 v19, 0x400

    or-long v2, v2, v19

    goto :goto_11

    :cond_17
    const-wide/16 v30, 0x200

    or-long v2, v2, v30

    :cond_18
    :goto_11
    move/from16 v11, v25

    move-object/from16 v25, v9

    move/from16 v9, v27

    const-wide/16 v27, 0x6

    move/from16 v32, v23

    move-object/from16 v23, v6

    move/from16 v6, v24

    move/from16 v24, v32

    goto :goto_12

    :cond_19
    move-wide/from16 v27, v11

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    :goto_12
    and-long v30, v2, v27

    cmp-long v27, v30, v4

    if-eqz v27, :cond_1b

    if-eqz v26, :cond_1a

    goto :goto_13

    :cond_1a
    const/16 v23, 0x0

    :goto_13
    const-wide/16 v19, 0x400

    move-object/from16 v32, v23

    move/from16 v23, v9

    move-object/from16 v9, v32

    goto :goto_14

    :cond_1b
    move/from16 v23, v9

    const/4 v9, 0x0

    const-wide/16 v19, 0x400

    :goto_14
    and-long v19, v2, v19

    cmp-long v19, v19, v4

    if-eqz v19, :cond_1d

    if-eqz v0, :cond_1c

    iget-object v0, v0, Lu9/c;->l:Landroid/net/Uri;

    goto :goto_15

    :cond_1c
    const/4 v0, 0x0

    :goto_15
    if-nez v0, :cond_1d

    const/16 v16, 0x1

    goto :goto_16

    :cond_1d
    const/16 v16, 0x0

    :goto_16
    const-wide/16 v18, 0x7

    and-long v26, v2, v18

    cmp-long v0, v26, v4

    if-eqz v0, :cond_22

    if-eqz v12, :cond_1e

    move/from16 v12, v16

    goto :goto_17

    :cond_1e
    const/4 v12, 0x0

    :goto_17
    if-eqz v0, :cond_20

    if-eqz v12, :cond_1f

    const-wide/16 v18, 0x10

    goto :goto_18

    :cond_1f
    const-wide/16 v18, 0x8

    :goto_18
    or-long v2, v2, v18

    :cond_20
    if-eqz v12, :cond_21

    const/16 v17, 0x8

    goto :goto_19

    :cond_21
    const/16 v17, 0x0

    :goto_19
    move/from16 v12, v17

    goto :goto_1a

    :cond_22
    const/4 v12, 0x0

    :goto_1a
    const-wide/16 v16, 0x7

    and-long v16, v2, v16

    cmp-long v0, v16, v4

    if-eqz v0, :cond_23

    iget-object v0, v1, Ld9/l0;->h:Landroid/widget/ImageView;

    invoke-virtual {v0, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, v1, Ld9/m0;->r:Landroidx/cardview/widget/CardView;

    invoke-virtual {v0, v12}, Landroid/view/View;->setVisibility(I)V

    :cond_23
    const-wide/16 v16, 0x6

    and-long v2, v2, v16

    cmp-long v0, v2, v4

    if-eqz v0, :cond_25

    iget-object v0, v1, Ld9/l0;->j:Landroid/widget/TextView;

    invoke-static {v0, v9}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v0, v1, Ld9/m0;->r:Landroidx/cardview/widget/CardView;

    int-to-float v2, v7

    invoke-virtual {v0, v2}, Landroidx/cardview/widget/CardView;->setRadius(F)V

    iget-object v0, v1, Ld9/m0;->s:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v11}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Ld9/l0;->k:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-static {v0, v14}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v0, v1, Ld9/l0;->k:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    const-string v2, "view"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v13, :cond_24

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070686

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    :cond_24
    iget-object v0, v1, Ld9/l0;->l:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-static {v0, v15}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v0, v1, Ld9/l0;->l:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Ld9/l0;->m:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-static {v0, v10}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v0, v1, Ld9/l0;->m:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Ld9/l0;->n:Landroid/widget/ImageView;

    move/from16 v2, v23

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, v1, Ld9/l0;->o:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    move-object/from16 v9, v25

    invoke-static {v0, v9}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v0, v1, Ld9/l0;->o:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    move/from16 v1, v24

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_25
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
    iget-wide v0, p0, Ld9/m0;->t:J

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
    iput-wide v0, p0, Ld9/m0;->t:J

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
    iget-wide p1, p0, Ld9/m0;->t:J

    const-wide/16 v0, 0x1

    or-long/2addr p1, v0

    iput-wide p1, p0, Ld9/m0;->t:J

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

    invoke-virtual {p0, p2}, Ld9/m0;->c(Lu9/c;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
