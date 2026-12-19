.class public Landroidx/recyclerview/widget/GridLayoutManager;
.super Landroidx/recyclerview/widget/LinearLayoutManager;
.source "SourceFile"


# instance fields
.field public L:Z

.field public M:I

.field public N:[I

.field public O:[Landroid/view/View;

.field public final P:Landroid/util/SparseIntArray;

.field public final Q:Landroid/util/SparseIntArray;

.field public R:Landroidx/recyclerview/widget/i0;

.field public final S:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 10
    invoke-direct {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>()V

    const/4 v0, 0x0

    .line 11
    iput-boolean v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->L:Z

    const/4 v0, -0x1

    .line 12
    iput v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    .line 13
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->P:Landroid/util/SparseIntArray;

    .line 14
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->Q:Landroid/util/SparseIntArray;

    .line 15
    new-instance v0, Landroidx/recyclerview/widget/g0;

    invoke-direct {v0}, Landroidx/recyclerview/widget/g0;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    .line 16
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->S:Landroid/graphics/Rect;

    .line 17
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/GridLayoutManager;->w1(I)V

    return-void
.end method

.method public constructor <init>(IIZ)V
    .locals 0

    .line 18
    invoke-direct {p0, p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(IZ)V

    const/4 p2, 0x0

    .line 19
    iput-boolean p2, p0, Landroidx/recyclerview/widget/GridLayoutManager;->L:Z

    const/4 p2, -0x1

    .line 20
    iput p2, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    .line 21
    new-instance p2, Landroid/util/SparseIntArray;

    invoke-direct {p2}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p2, p0, Landroidx/recyclerview/widget/GridLayoutManager;->P:Landroid/util/SparseIntArray;

    .line 22
    new-instance p2, Landroid/util/SparseIntArray;

    invoke-direct {p2}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p2, p0, Landroidx/recyclerview/widget/GridLayoutManager;->Q:Landroid/util/SparseIntArray;

    .line 23
    new-instance p2, Landroidx/recyclerview/widget/g0;

    invoke-direct {p2}, Landroidx/recyclerview/widget/g0;-><init>()V

    iput-object p2, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    .line 24
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Landroidx/recyclerview/widget/GridLayoutManager;->S:Landroid/graphics/Rect;

    .line 25
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/GridLayoutManager;->w1(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 1

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->L:Z

    const/4 v0, -0x1

    .line 3
    iput v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    .line 4
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->P:Landroid/util/SparseIntArray;

    .line 5
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->Q:Landroid/util/SparseIntArray;

    .line 6
    new-instance v0, Landroidx/recyclerview/widget/g0;

    invoke-direct {v0}, Landroidx/recyclerview/widget/g0;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    .line 7
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->S:Landroid/graphics/Rect;

    .line 8
    invoke-static {p1, p2, p3, p4}, Landroidx/recyclerview/widget/x1;->L(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroidx/recyclerview/widget/w1;

    move-result-object p1

    .line 9
    iget p1, p1, Landroidx/recyclerview/widget/w1;->b:I

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/GridLayoutManager;->w1(I)V

    return-void
.end method


# virtual methods
.method public final A0(Landroid/graphics/Rect;II)V
    .locals 4

    iget-object v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->N:[I

    if-nez v0, :cond_0

    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/x1;->A0(Landroid/graphics/Rect;II)V

    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->H()I

    move-result v0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->I()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->J()I

    move-result v0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->G()I

    move-result v2

    add-int/2addr v2, v0

    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    const/4 v3, 0x1

    if-ne v0, v3, :cond_1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    add-int/2addr p1, v2

    iget-object v0, p0, Landroidx/recyclerview/widget/x1;->h:Landroidx/recyclerview/widget/RecyclerView;

    sget-object v2, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0}, Ly0/k0;->d(Landroid/view/View;)I

    move-result v0

    invoke-static {p3, p1, v0}, Landroidx/recyclerview/widget/x1;->k(III)I

    move-result p1

    iget-object p3, p0, Landroidx/recyclerview/widget/GridLayoutManager;->N:[I

    array-length v0, p3

    sub-int/2addr v0, v3

    aget p3, p3, v0

    add-int/2addr p3, v1

    iget-object v0, p0, Landroidx/recyclerview/widget/x1;->h:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v0}, Ly0/k0;->e(Landroid/view/View;)I

    move-result v0

    invoke-static {p2, p3, v0}, Landroidx/recyclerview/widget/x1;->k(III)I

    move-result p2

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    add-int/2addr p1, v1

    iget-object v0, p0, Landroidx/recyclerview/widget/x1;->h:Landroidx/recyclerview/widget/RecyclerView;

    sget-object v1, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0}, Ly0/k0;->e(Landroid/view/View;)I

    move-result v0

    invoke-static {p2, p1, v0}, Landroidx/recyclerview/widget/x1;->k(III)I

    move-result p2

    iget-object p1, p0, Landroidx/recyclerview/widget/GridLayoutManager;->N:[I

    array-length v0, p1

    sub-int/2addr v0, v3

    aget p1, p1, v0

    add-int/2addr p1, v2

    iget-object v0, p0, Landroidx/recyclerview/widget/x1;->h:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {v0}, Ly0/k0;->d(Landroid/view/View;)I

    move-result v0

    invoke-static {p3, p1, v0}, Landroidx/recyclerview/widget/x1;->k(III)I

    move-result p1

    :goto_0
    iget-object p0, p0, Landroidx/recyclerview/widget/x1;->h:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {p0, p2, p1}, Landroidx/recyclerview/widget/RecyclerView;->access$6300(Landroidx/recyclerview/widget/RecyclerView;II)V

    return-void
.end method

.method public final C(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I
    .locals 2

    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    invoke-virtual {p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v0

    if-ge v0, v1, :cond_0

    iget p0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    return p0

    :cond_0
    invoke-virtual {p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0, p1, p2}, Landroidx/recyclerview/widget/GridLayoutManager;->s1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result p1

    add-int/2addr p1, v1

    if-ne p1, v1, :cond_1

    invoke-virtual {p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result p1

    iget v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    if-ge p1, v0, :cond_1

    invoke-virtual {p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result p0

    return p0

    :cond_1
    iget p0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    return p0

    :cond_2
    invoke-virtual {p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v0

    if-ge v0, v1, :cond_3

    const/4 p0, 0x0

    return p0

    :cond_3
    invoke-virtual {p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0, p1, p2}, Landroidx/recyclerview/widget/GridLayoutManager;->s1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result p0

    add-int/2addr p0, v1

    return p0
.end method

.method public I0()Z
    .locals 1

    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->G:Landroidx/recyclerview/widget/s0;

    if-nez v0, :cond_0

    iget-boolean p0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->L:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final K0(Landroidx/recyclerview/widget/p2;Landroidx/recyclerview/widget/r0;Landroidx/recyclerview/widget/d0;)V
    .locals 5

    iget v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget v3, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    if-ge v2, v3, :cond_1

    iget v3, p2, Landroidx/recyclerview/widget/r0;->d:I

    if-ltz v3, :cond_0

    invoke-virtual {p1}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v4

    if-ge v3, v4, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    move v3, v1

    :goto_1
    if-eqz v3, :cond_1

    if-lez v0, :cond_1

    iget v3, p2, Landroidx/recyclerview/widget/r0;->d:I

    iget v4, p2, Landroidx/recyclerview/widget/r0;->g:I

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {p3, v3, v4}, Landroidx/recyclerview/widget/d0;->a(II)V

    iget-object v4, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    invoke-virtual {v4, v3}, Landroidx/recyclerview/widget/i0;->c(I)I

    move-result v3

    sub-int/2addr v0, v3

    iget v3, p2, Landroidx/recyclerview/widget/r0;->d:I

    iget v4, p2, Landroidx/recyclerview/widget/r0;->e:I

    add-int/2addr v3, v4

    iput v3, p2, Landroidx/recyclerview/widget/r0;->d:I

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final N(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I
    .locals 2

    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    if-nez v0, :cond_0

    iget p0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    return p0

    :cond_0
    invoke-virtual {p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    invoke-virtual {p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0, p1, p2}, Landroidx/recyclerview/widget/GridLayoutManager;->s1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result p0

    add-int/2addr p0, v1

    return p0
.end method

.method public final Y(Landroid/view/View;ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)Landroid/view/View;
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    iget-object v3, v0, Landroidx/recyclerview/widget/x1;->h:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v4, 0x0

    if-nez v3, :cond_0

    move-object/from16 v5, p1

    :goto_0
    move-object v3, v4

    goto :goto_2

    :cond_0
    move-object/from16 v5, p1

    invoke-virtual {v3, v5}, Landroidx/recyclerview/widget/RecyclerView;->findContainingItemView(Landroid/view/View;)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_1

    :goto_1
    goto :goto_0

    :cond_1
    iget-object v6, v0, Landroidx/recyclerview/widget/x1;->e:Landroidx/recyclerview/widget/j;

    invoke-virtual {v6, v3}, Landroidx/recyclerview/widget/j;->j(Landroid/view/View;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_1

    :cond_2
    :goto_2
    if-nez v3, :cond_3

    return-object v4

    :cond_3
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroidx/recyclerview/widget/h0;

    iget v7, v6, Landroidx/recyclerview/widget/h0;->k:I

    iget v6, v6, Landroidx/recyclerview/widget/h0;->l:I

    add-int/2addr v6, v7

    invoke-super/range {p0 .. p4}, Landroidx/recyclerview/widget/LinearLayoutManager;->Y(Landroid/view/View;ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_4

    return-object v4

    :cond_4
    move/from16 v5, p2

    invoke-virtual {v0, v5}, Landroidx/recyclerview/widget/LinearLayoutManager;->O0(I)I

    move-result v5

    const/4 v8, 0x1

    if-ne v5, v8, :cond_5

    move v5, v8

    goto :goto_3

    :cond_5
    const/4 v5, 0x0

    :goto_3
    iget-boolean v10, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->A:Z

    if-eq v5, v10, :cond_6

    move v5, v8

    goto :goto_4

    :cond_6
    const/4 v5, 0x0

    :goto_4
    const/4 v10, -0x1

    if-eqz v5, :cond_7

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v5

    sub-int/2addr v5, v8

    move v11, v10

    move v12, v11

    goto :goto_5

    :cond_7
    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v5

    move v11, v5

    move v12, v8

    const/4 v5, 0x0

    :goto_5
    iget v13, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    if-ne v13, v8, :cond_8

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->d1()Z

    move-result v13

    if-eqz v13, :cond_8

    move v13, v8

    goto :goto_6

    :cond_8
    const/4 v13, 0x0

    :goto_6
    invoke-virtual {v0, v5, v1, v2}, Landroidx/recyclerview/widget/GridLayoutManager;->s1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result v14

    move v9, v10

    move v15, v9

    move/from16 v16, v12

    const/4 v8, 0x0

    const/4 v12, 0x0

    move v10, v5

    move-object v5, v4

    :goto_7
    if-eq v10, v11, :cond_1a

    move/from16 v17, v11

    invoke-virtual {v0, v10, v1, v2}, Landroidx/recyclerview/widget/GridLayoutManager;->s1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result v11

    invoke-virtual {v0, v10}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v1

    if-ne v1, v3, :cond_9

    goto/16 :goto_10

    :cond_9
    invoke-virtual {v1}, Landroid/view/View;->hasFocusable()Z

    move-result v18

    if-eqz v18, :cond_b

    if-eq v11, v14, :cond_b

    if-eqz v4, :cond_a

    goto/16 :goto_10

    :cond_a
    move-object/from16 v18, v3

    move-object/from16 v21, v5

    move/from16 v19, v8

    const/16 v20, 0x1

    goto/16 :goto_e

    :cond_b
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    check-cast v11, Landroidx/recyclerview/widget/h0;

    iget v2, v11, Landroidx/recyclerview/widget/h0;->k:I

    move-object/from16 v18, v3

    iget v3, v11, Landroidx/recyclerview/widget/h0;->l:I

    add-int/2addr v3, v2

    invoke-virtual {v1}, Landroid/view/View;->hasFocusable()Z

    move-result v19

    if-eqz v19, :cond_c

    if-ne v2, v7, :cond_c

    if-ne v3, v6, :cond_c

    return-object v1

    :cond_c
    invoke-virtual {v1}, Landroid/view/View;->hasFocusable()Z

    move-result v19

    if-eqz v19, :cond_d

    if-eqz v4, :cond_e

    :cond_d
    invoke-virtual {v1}, Landroid/view/View;->hasFocusable()Z

    move-result v19

    if-nez v19, :cond_f

    if-nez v5, :cond_f

    :cond_e
    move-object/from16 v21, v5

    goto :goto_9

    :cond_f
    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v19

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v20

    move-object/from16 v21, v5

    sub-int v5, v20, v19

    invoke-virtual {v1}, Landroid/view/View;->hasFocusable()Z

    move-result v19

    if-eqz v19, :cond_12

    if-le v5, v8, :cond_10

    goto :goto_9

    :cond_10
    if-ne v5, v8, :cond_16

    if-le v2, v15, :cond_11

    const/4 v5, 0x1

    goto :goto_8

    :cond_11
    const/4 v5, 0x0

    :goto_8
    if-ne v13, v5, :cond_16

    :goto_9
    move/from16 v19, v8

    const/4 v5, 0x1

    const/16 v20, 0x1

    goto :goto_d

    :cond_12
    if-nez v4, :cond_16

    move/from16 v19, v8

    iget-object v8, v0, Landroidx/recyclerview/widget/x1;->i:Landroid/support/v4/media/n;

    invoke-virtual {v8, v1}, Landroid/support/v4/media/n;->k(Landroid/view/View;)Z

    move-result v8

    if-eqz v8, :cond_13

    iget-object v8, v0, Landroidx/recyclerview/widget/x1;->j:Landroid/support/v4/media/n;

    invoke-virtual {v8, v1}, Landroid/support/v4/media/n;->k(Landroid/view/View;)Z

    move-result v8

    if-eqz v8, :cond_13

    const/4 v8, 0x1

    goto :goto_a

    :cond_13
    const/4 v8, 0x0

    :goto_a
    const/16 v20, 0x1

    xor-int/lit8 v8, v8, 0x1

    if-eqz v8, :cond_17

    if-le v5, v12, :cond_14

    goto :goto_c

    :cond_14
    if-ne v5, v12, :cond_17

    if-le v2, v9, :cond_15

    move/from16 v5, v20

    goto :goto_b

    :cond_15
    const/4 v5, 0x0

    :goto_b
    if-ne v13, v5, :cond_17

    :goto_c
    move/from16 v5, v20

    goto :goto_d

    :cond_16
    move/from16 v19, v8

    const/16 v20, 0x1

    :cond_17
    const/4 v5, 0x0

    :goto_d
    if-eqz v5, :cond_19

    invoke-virtual {v1}, Landroid/view/View;->hasFocusable()Z

    move-result v5

    if-eqz v5, :cond_18

    iget v4, v11, Landroidx/recyclerview/widget/h0;->k:I

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v2

    sub-int v8, v3, v2

    move v15, v4

    move-object/from16 v5, v21

    move-object v4, v1

    goto :goto_f

    :cond_18
    iget v5, v11, Landroidx/recyclerview/widget/h0;->k:I

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v2

    sub-int v12, v3, v2

    move v9, v5

    move/from16 v8, v19

    move-object v5, v1

    goto :goto_f

    :cond_19
    :goto_e
    move/from16 v8, v19

    move-object/from16 v5, v21

    :goto_f
    add-int v10, v10, v16

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move/from16 v11, v17

    move-object/from16 v3, v18

    goto/16 :goto_7

    :cond_1a
    :goto_10
    move-object/from16 v21, v5

    if-eqz v4, :cond_1b

    goto :goto_11

    :cond_1b
    move-object/from16 v4, v21

    :goto_11
    return-object v4
.end method

.method public final Y0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;ZZ)Landroid/view/View;
    .locals 9

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result p3

    const/4 v0, 0x1

    if-eqz p4, :cond_0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result p3

    sub-int/2addr p3, v0

    const/4 p4, -0x1

    move v0, p4

    goto :goto_0

    :cond_0
    const/4 p4, 0x0

    move v8, p4

    move p4, p3

    move p3, v8

    :goto_0
    invoke-virtual {p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->P0()V

    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/z0;->j()I

    move-result v2

    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/z0;->h()I

    move-result v3

    const/4 v4, 0x0

    move-object v5, v4

    :goto_1
    if-eq p3, p4, :cond_6

    invoke-virtual {p0, p3}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v6

    invoke-static {v6}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v7

    if-ltz v7, :cond_5

    if-ge v7, v1, :cond_5

    invoke-virtual {p0, v7, p1, p2}, Landroidx/recyclerview/widget/GridLayoutManager;->t1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_3

    :cond_1
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroidx/recyclerview/widget/y1;

    invoke-virtual {v7}, Landroidx/recyclerview/widget/y1;->c()Z

    move-result v7

    if-eqz v7, :cond_2

    if-nez v5, :cond_5

    move-object v5, v6

    goto :goto_3

    :cond_2
    iget-object v7, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v7, v6}, Landroidx/recyclerview/widget/z0;->f(Landroid/view/View;)I

    move-result v7

    if-ge v7, v3, :cond_4

    iget-object v7, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v7, v6}, Landroidx/recyclerview/widget/z0;->d(Landroid/view/View;)I

    move-result v7

    if-gt v7, v2, :cond_3

    goto :goto_2

    :cond_3
    return-object v6

    :cond_4
    :goto_2
    if-nez v4, :cond_5

    move-object v4, v6

    :cond_5
    :goto_3
    add-int/2addr p3, v0

    goto :goto_1

    :cond_6
    if-eqz v4, :cond_7

    goto :goto_4

    :cond_7
    move-object v4, v5

    :goto_4
    return-object v4
.end method

.method public final a0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Lz0/g;)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/x1;->a0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Lz0/g;)V

    const-class p0, Landroid/widget/GridView;

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Lz0/g;->h(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final c0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Landroid/view/View;Lz0/g;)V
    .locals 2

    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroidx/recyclerview/widget/h0;

    if-nez v1, :cond_0

    invoke-virtual {p0, p3, p4}, Landroidx/recyclerview/widget/x1;->b0(Landroid/view/View;Lz0/g;)V

    return-void

    :cond_0
    check-cast v0, Landroidx/recyclerview/widget/h0;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/y1;->a()I

    move-result p3

    invoke-virtual {p0, p3, p1, p2}, Landroidx/recyclerview/widget/GridLayoutManager;->s1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result p1

    iget p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    const/4 p2, 0x0

    const/4 p3, 0x1

    if-nez p0, :cond_1

    iget p0, v0, Landroidx/recyclerview/widget/h0;->k:I

    iget v0, v0, Landroidx/recyclerview/widget/h0;->l:I

    invoke-static {p0, v0, p1, p3, p2}, Landroidx/recyclerview/widget/y0;->d(IIIIZ)Landroidx/recyclerview/widget/y0;

    move-result-object p0

    invoke-virtual {p4, p0}, Lz0/g;->j(Landroidx/recyclerview/widget/y0;)V

    goto :goto_0

    :cond_1
    iget p0, v0, Landroidx/recyclerview/widget/h0;->k:I

    iget v0, v0, Landroidx/recyclerview/widget/h0;->l:I

    invoke-static {p1, p3, p0, v0, p2}, Landroidx/recyclerview/widget/y0;->d(IIIIZ)Landroidx/recyclerview/widget/y0;

    move-result-object p0

    invoke-virtual {p4, p0}, Lz0/g;->j(Landroidx/recyclerview/widget/y0;)V

    :goto_0
    return-void
.end method

.method public final d0(II)V
    .locals 0

    iget-object p1, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/i0;->d()V

    iget-object p0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    iget-object p0, p0, Landroidx/recyclerview/widget/i0;->b:Landroid/util/SparseIntArray;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->clear()V

    return-void
.end method

.method public final e0()V
    .locals 1

    iget-object v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/i0;->d()V

    iget-object p0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    iget-object p0, p0, Landroidx/recyclerview/widget/i0;->b:Landroid/util/SparseIntArray;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->clear()V

    return-void
.end method

.method public final e1(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Landroidx/recyclerview/widget/r0;Landroidx/recyclerview/widget/q0;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    iget-object v5, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    iget v6, v5, Landroidx/recyclerview/widget/z0;->d:I

    iget-object v5, v5, Landroidx/recyclerview/widget/a1;->a:Landroidx/recyclerview/widget/x1;

    packed-switch v6, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget v5, v5, Landroidx/recyclerview/widget/x1;->s:I

    goto :goto_1

    :goto_0
    iget v5, v5, Landroidx/recyclerview/widget/x1;->r:I

    :goto_1
    const/high16 v7, 0x40000000    # 2.0f

    const/4 v8, 0x1

    if-eq v5, v7, :cond_0

    move v7, v8

    goto :goto_2

    :cond_0
    const/4 v7, 0x0

    :goto_2
    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v9

    if-lez v9, :cond_1

    iget-object v9, v0, Landroidx/recyclerview/widget/GridLayoutManager;->N:[I

    iget v10, v0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    aget v9, v9, v10

    goto :goto_3

    :cond_1
    const/4 v9, 0x0

    :goto_3
    if-eqz v7, :cond_2

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/GridLayoutManager;->x1()V

    :cond_2
    iget v10, v3, Landroidx/recyclerview/widget/r0;->e:I

    if-ne v10, v8, :cond_3

    move v10, v8

    goto :goto_4

    :cond_3
    const/4 v10, 0x0

    :goto_4
    iget v11, v0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    if-nez v10, :cond_4

    iget v11, v3, Landroidx/recyclerview/widget/r0;->d:I

    invoke-virtual {v0, v11, v1, v2}, Landroidx/recyclerview/widget/GridLayoutManager;->t1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result v11

    iget v12, v3, Landroidx/recyclerview/widget/r0;->d:I

    invoke-virtual {v0, v12, v1, v2}, Landroidx/recyclerview/widget/GridLayoutManager;->u1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result v12

    add-int/2addr v11, v12

    :cond_4
    const/4 v12, 0x0

    :goto_5
    iget v13, v0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    if-ge v12, v13, :cond_9

    iget v13, v3, Landroidx/recyclerview/widget/r0;->d:I

    if-ltz v13, :cond_5

    invoke-virtual/range {p2 .. p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v14

    if-ge v13, v14, :cond_5

    move v13, v8

    goto :goto_6

    :cond_5
    const/4 v13, 0x0

    :goto_6
    if-eqz v13, :cond_9

    if-lez v11, :cond_9

    iget v13, v3, Landroidx/recyclerview/widget/r0;->d:I

    invoke-virtual {v0, v13, v1, v2}, Landroidx/recyclerview/widget/GridLayoutManager;->u1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result v14

    iget v15, v0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    if-gt v14, v15, :cond_8

    sub-int/2addr v11, v14

    if-gez v11, :cond_6

    goto :goto_7

    :cond_6
    invoke-virtual {v3, v1}, Landroidx/recyclerview/widget/r0;->b(Landroidx/recyclerview/widget/f2;)Landroid/view/View;

    move-result-object v13

    if-nez v13, :cond_7

    goto :goto_7

    :cond_7
    iget-object v14, v0, Landroidx/recyclerview/widget/GridLayoutManager;->O:[Landroid/view/View;

    aput-object v13, v14, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    :cond_8
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Item at position "

    const-string v3, " requires "

    const-string v4, " spans but GridLayoutManager has only "

    invoke-static {v2, v13, v3, v14, v4}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v0, v0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    const-string v3, " spans."

    invoke-static {v2, v0, v3}, Lcom/honeyspace/ui/common/parser/a;->l(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_9
    :goto_7
    if-nez v12, :cond_a

    iput-boolean v8, v4, Landroidx/recyclerview/widget/q0;->b:Z

    return-void

    :cond_a
    if-eqz v10, :cond_b

    move v13, v8

    move v11, v12

    const/4 v8, 0x0

    goto :goto_8

    :cond_b
    add-int/lit8 v8, v12, -0x1

    const/4 v11, -0x1

    const/4 v13, -0x1

    :goto_8
    const/4 v14, 0x0

    :goto_9
    if-eq v8, v11, :cond_c

    iget-object v15, v0, Landroidx/recyclerview/widget/GridLayoutManager;->O:[Landroid/view/View;

    aget-object v15, v15, v8

    invoke-virtual {v15}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v16

    move-object/from16 v6, v16

    check-cast v6, Landroidx/recyclerview/widget/h0;

    invoke-static {v15}, Landroidx/recyclerview/widget/x1;->K(Landroid/view/View;)I

    move-result v15

    invoke-virtual {v0, v15, v1, v2}, Landroidx/recyclerview/widget/GridLayoutManager;->u1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result v15

    iput v15, v6, Landroidx/recyclerview/widget/h0;->l:I

    iput v14, v6, Landroidx/recyclerview/widget/h0;->k:I

    add-int/2addr v14, v15

    add-int/2addr v8, v13

    goto :goto_9

    :cond_c
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v6, 0x0

    :goto_a
    if-ge v2, v12, :cond_12

    iget-object v8, v0, Landroidx/recyclerview/widget/GridLayoutManager;->O:[Landroid/view/View;

    aget-object v8, v8, v2

    iget-object v11, v3, Landroidx/recyclerview/widget/r0;->k:Ljava/util/List;

    if-nez v11, :cond_e

    if-eqz v10, :cond_d

    invoke-virtual {v0, v8}, Landroidx/recyclerview/widget/x1;->d(Landroid/view/View;)V

    const/4 v11, 0x0

    goto :goto_b

    :cond_d
    const/4 v11, 0x0

    invoke-virtual {v0, v8, v11, v11}, Landroidx/recyclerview/widget/x1;->e(Landroid/view/View;IZ)V

    goto :goto_b

    :cond_e
    const/4 v11, 0x0

    if-eqz v10, :cond_f

    const/4 v13, -0x1

    const/4 v14, 0x1

    invoke-virtual {v0, v8, v13, v14}, Landroidx/recyclerview/widget/x1;->e(Landroid/view/View;IZ)V

    goto :goto_b

    :cond_f
    const/4 v13, 0x1

    invoke-virtual {v0, v8, v11, v13}, Landroidx/recyclerview/widget/x1;->e(Landroid/view/View;IZ)V

    :goto_b
    iget-object v13, v0, Landroidx/recyclerview/widget/GridLayoutManager;->S:Landroid/graphics/Rect;

    invoke-virtual {v0, v13, v8}, Landroidx/recyclerview/widget/x1;->g(Landroid/graphics/Rect;Landroid/view/View;)V

    invoke-virtual {v0, v8, v5, v11}, Landroidx/recyclerview/widget/GridLayoutManager;->v1(Landroid/view/View;IZ)V

    iget-object v11, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v11, v8}, Landroidx/recyclerview/widget/z0;->e(Landroid/view/View;)I

    move-result v11

    if-le v11, v6, :cond_10

    move v6, v11

    :cond_10
    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    check-cast v11, Landroidx/recyclerview/widget/h0;

    iget-object v13, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v13, v8}, Landroidx/recyclerview/widget/z0;->p(Landroid/view/View;)I

    move-result v8

    int-to-float v8, v8

    const/high16 v13, 0x3f800000    # 1.0f

    mul-float/2addr v8, v13

    iget v11, v11, Landroidx/recyclerview/widget/h0;->l:I

    int-to-float v11, v11

    div-float/2addr v8, v11

    cmpl-float v11, v8, v1

    if-lez v11, :cond_11

    move v1, v8

    :cond_11
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_12
    if-eqz v7, :cond_14

    iget v2, v0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    int-to-float v2, v2

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v1, v9}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/GridLayoutManager;->q1(I)V

    const/4 v6, 0x0

    const/4 v11, 0x0

    :goto_c
    if-ge v11, v12, :cond_14

    iget-object v1, v0, Landroidx/recyclerview/widget/GridLayoutManager;->O:[Landroid/view/View;

    aget-object v1, v1, v11

    const/high16 v2, 0x40000000    # 2.0f

    const/4 v5, 0x1

    invoke-virtual {v0, v1, v2, v5}, Landroidx/recyclerview/widget/GridLayoutManager;->v1(Landroid/view/View;IZ)V

    iget-object v2, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/z0;->e(Landroid/view/View;)I

    move-result v1

    if-le v1, v6, :cond_13

    move v6, v1

    :cond_13
    add-int/lit8 v11, v11, 0x1

    goto :goto_c

    :cond_14
    const/4 v11, 0x0

    :goto_d
    if-ge v11, v12, :cond_18

    iget-object v1, v0, Landroidx/recyclerview/widget/GridLayoutManager;->O:[Landroid/view/View;

    aget-object v1, v1, v11

    iget-object v2, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/z0;->e(Landroid/view/View;)I

    move-result v2

    if-eq v2, v6, :cond_16

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/h0;

    iget-object v5, v2, Landroidx/recyclerview/widget/y1;->h:Landroid/graphics/Rect;

    iget v7, v5, Landroid/graphics/Rect;->top:I

    iget v8, v5, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v7, v8

    iget v8, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    add-int/2addr v7, v8

    iget v8, v2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    add-int/2addr v7, v8

    iget v8, v5, Landroid/graphics/Rect;->left:I

    iget v5, v5, Landroid/graphics/Rect;->right:I

    add-int/2addr v8, v5

    iget v5, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v8, v5

    iget v5, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v8, v5

    iget v5, v2, Landroidx/recyclerview/widget/h0;->k:I

    iget v9, v2, Landroidx/recyclerview/widget/h0;->l:I

    invoke-virtual {v0, v5, v9}, Landroidx/recyclerview/widget/GridLayoutManager;->r1(II)I

    move-result v5

    iget v9, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    const/4 v10, 0x1

    if-ne v9, v10, :cond_15

    iget v2, v2, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    const/high16 v9, 0x40000000    # 2.0f

    const/4 v10, 0x0

    invoke-static {v5, v9, v8, v2, v10}, Landroidx/recyclerview/widget/x1;->B(IIIIZ)I

    move-result v2

    sub-int v5, v6, v7

    invoke-static {v5, v9}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    goto :goto_e

    :cond_15
    const/4 v10, 0x0

    const/high16 v9, 0x40000000    # 2.0f

    sub-int v8, v6, v8

    invoke-static {v8, v9}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    iget v2, v2, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-static {v5, v9, v7, v2, v10}, Landroidx/recyclerview/widget/x1;->B(IIIIZ)I

    move-result v5

    move v2, v8

    :goto_e
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroidx/recyclerview/widget/y1;

    invoke-virtual {v0, v1, v2, v5, v7}, Landroidx/recyclerview/widget/x1;->F0(Landroid/view/View;IILandroidx/recyclerview/widget/y1;)Z

    move-result v7

    if-eqz v7, :cond_17

    invoke-virtual {v1, v2, v5}, Landroid/view/View;->measure(II)V

    goto :goto_f

    :cond_16
    const/4 v10, 0x0

    :cond_17
    :goto_f
    add-int/lit8 v11, v11, 0x1

    goto :goto_d

    :cond_18
    const/4 v10, 0x0

    iput v6, v4, Landroidx/recyclerview/widget/q0;->a:I

    iget v1, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1a

    iget v1, v3, Landroidx/recyclerview/widget/r0;->f:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_19

    iget v1, v3, Landroidx/recyclerview/widget/r0;->b:I

    sub-int v2, v1, v6

    goto :goto_10

    :cond_19
    iget v2, v3, Landroidx/recyclerview/widget/r0;->b:I

    add-int v1, v2, v6

    :goto_10
    move v3, v2

    move v2, v10

    move v6, v2

    goto :goto_12

    :cond_1a
    const/4 v1, -0x1

    iget v2, v3, Landroidx/recyclerview/widget/r0;->f:I

    if-ne v2, v1, :cond_1b

    iget v1, v3, Landroidx/recyclerview/widget/r0;->b:I

    sub-int v2, v1, v6

    goto :goto_11

    :cond_1b
    iget v2, v3, Landroidx/recyclerview/widget/r0;->b:I

    add-int v1, v2, v6

    :goto_11
    move v3, v10

    move v6, v3

    move v10, v1

    move v1, v6

    :goto_12
    if-ge v6, v12, :cond_20

    iget-object v5, v0, Landroidx/recyclerview/widget/GridLayoutManager;->O:[Landroid/view/View;

    aget-object v5, v5, v6

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroidx/recyclerview/widget/h0;

    iget v8, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    const/4 v9, 0x1

    if-ne v8, v9, :cond_1d

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->d1()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->H()I

    move-result v2

    iget-object v8, v0, Landroidx/recyclerview/widget/GridLayoutManager;->N:[I

    iget v9, v0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    iget v10, v7, Landroidx/recyclerview/widget/h0;->k:I

    sub-int/2addr v9, v10

    aget v8, v8, v9

    add-int/2addr v2, v8

    iget-object v8, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v8, v5}, Landroidx/recyclerview/widget/z0;->p(Landroid/view/View;)I

    move-result v8

    sub-int v8, v2, v8

    goto :goto_13

    :cond_1c
    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->H()I

    move-result v2

    iget-object v8, v0, Landroidx/recyclerview/widget/GridLayoutManager;->N:[I

    iget v9, v7, Landroidx/recyclerview/widget/h0;->k:I

    aget v8, v8, v9

    add-int/2addr v8, v2

    iget-object v2, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v2, v5}, Landroidx/recyclerview/widget/z0;->p(Landroid/view/View;)I

    move-result v2

    add-int/2addr v2, v8

    :goto_13
    move v10, v2

    move v2, v8

    goto :goto_14

    :cond_1d
    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->J()I

    move-result v1

    iget-object v3, v0, Landroidx/recyclerview/widget/GridLayoutManager;->N:[I

    iget v8, v7, Landroidx/recyclerview/widget/h0;->k:I

    aget v3, v3, v8

    add-int/2addr v1, v3

    iget-object v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v3, v5}, Landroidx/recyclerview/widget/z0;->p(Landroid/view/View;)I

    move-result v3

    add-int/2addr v3, v1

    move/from16 v17, v3

    move v3, v1

    move/from16 v1, v17

    :goto_14
    invoke-static {v5, v2, v3, v10, v1}, Landroidx/recyclerview/widget/x1;->S(Landroid/view/View;IIII)V

    invoke-virtual {v7}, Landroidx/recyclerview/widget/y1;->c()Z

    move-result v8

    if-nez v8, :cond_1e

    invoke-virtual {v7}, Landroidx/recyclerview/widget/y1;->b()Z

    move-result v7

    if-eqz v7, :cond_1f

    :cond_1e
    const/4 v7, 0x1

    iput-boolean v7, v4, Landroidx/recyclerview/widget/q0;->c:Z

    :cond_1f
    iget-boolean v7, v4, Landroidx/recyclerview/widget/q0;->d:Z

    invoke-virtual {v5}, Landroid/view/View;->hasFocusable()Z

    move-result v5

    or-int/2addr v5, v7

    iput-boolean v5, v4, Landroidx/recyclerview/widget/q0;->d:Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_12

    :cond_20
    iget-object v0, v0, Landroidx/recyclerview/widget/GridLayoutManager;->O:[Landroid/view/View;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final f0(II)V
    .locals 0

    iget-object p1, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/i0;->d()V

    iget-object p0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    iget-object p0, p0, Landroidx/recyclerview/widget/i0;->b:Landroid/util/SparseIntArray;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->clear()V

    return-void
.end method

.method public final f1(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;Landroidx/recyclerview/widget/p0;I)V
    .locals 4

    invoke-virtual {p0}, Landroidx/recyclerview/widget/GridLayoutManager;->x1()V

    invoke-virtual {p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result v0

    if-lez v0, :cond_3

    iget-boolean v0, p2, Landroidx/recyclerview/widget/p2;->g:Z

    if-nez v0, :cond_3

    const/4 v0, 0x1

    if-ne p4, v0, :cond_0

    move p4, v0

    goto :goto_0

    :cond_0
    const/4 p4, 0x0

    :goto_0
    iget v1, p3, Landroidx/recyclerview/widget/p0;->b:I

    invoke-virtual {p0, v1, p1, p2}, Landroidx/recyclerview/widget/GridLayoutManager;->t1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result v1

    if-eqz p4, :cond_1

    :goto_1
    if-lez v1, :cond_3

    iget p4, p3, Landroidx/recyclerview/widget/p0;->b:I

    if-lez p4, :cond_3

    add-int/lit8 p4, p4, -0x1

    iput p4, p3, Landroidx/recyclerview/widget/p0;->b:I

    invoke-virtual {p0, p4, p1, p2}, Landroidx/recyclerview/widget/GridLayoutManager;->t1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result v1

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result p4

    sub-int/2addr p4, v0

    iget v0, p3, Landroidx/recyclerview/widget/p0;->b:I

    :goto_2
    if-ge v0, p4, :cond_2

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {p0, v2, p1, p2}, Landroidx/recyclerview/widget/GridLayoutManager;->t1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result v3

    if-le v3, v1, :cond_2

    move v0, v2

    move v1, v3

    goto :goto_2

    :cond_2
    iput v0, p3, Landroidx/recyclerview/widget/p0;->b:I

    :cond_3
    iget-object p1, p0, Landroidx/recyclerview/widget/GridLayoutManager;->O:[Landroid/view/View;

    if-eqz p1, :cond_4

    array-length p1, p1

    iget p2, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    if-eq p1, p2, :cond_5

    :cond_4
    iget p1, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    new-array p1, p1, [Landroid/view/View;

    iput-object p1, p0, Landroidx/recyclerview/widget/GridLayoutManager;->O:[Landroid/view/View;

    :cond_5
    return-void
.end method

.method public final g0(II)V
    .locals 0

    iget-object p1, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/i0;->d()V

    iget-object p0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    iget-object p0, p0, Landroidx/recyclerview/widget/i0;->b:Landroid/util/SparseIntArray;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->clear()V

    return-void
.end method

.method public final i0(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 0

    iget-object p1, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/i0;->d()V

    iget-object p0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    iget-object p0, p0, Landroidx/recyclerview/widget/i0;->b:Landroid/util/SparseIntArray;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->clear()V

    return-void
.end method

.method public final j(Landroidx/recyclerview/widget/y1;)Z
    .locals 0

    instance-of p0, p1, Landroidx/recyclerview/widget/h0;

    return p0
.end method

.method public j0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)V
    .locals 7

    iget-boolean v0, p2, Landroidx/recyclerview/widget/p2;->g:Z

    iget-object v1, p0, Landroidx/recyclerview/widget/GridLayoutManager;->Q:Landroid/util/SparseIntArray;

    iget-object v2, p0, Landroidx/recyclerview/widget/GridLayoutManager;->P:Landroid/util/SparseIntArray;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    invoke-virtual {p0, v3}, Landroidx/recyclerview/widget/x1;->z(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroidx/recyclerview/widget/h0;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/y1;->a()I

    move-result v5

    iget v6, v4, Landroidx/recyclerview/widget/h0;->l:I

    invoke-virtual {v2, v5, v6}, Landroid/util/SparseIntArray;->put(II)V

    iget v4, v4, Landroidx/recyclerview/widget/h0;->k:I

    invoke-virtual {v1, v5, v4}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/LinearLayoutManager;->j0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)V

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->clear()V

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    return-void
.end method

.method public k0(Landroidx/recyclerview/widget/p2;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->k0(Landroidx/recyclerview/widget/p2;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Landroidx/recyclerview/widget/GridLayoutManager;->L:Z

    return-void
.end method

.method public final m1(Z)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->m1(Z)V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "GridLayoutManager does not support stack from end. Consider using reverse layout"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final o(Landroidx/recyclerview/widget/p2;)I
    .locals 0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->M0(Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public final p(Landroidx/recyclerview/widget/p2;)I
    .locals 0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->N0(Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public final q1(I)V
    .locals 7

    iget-object v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->N:[I

    iget v1, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    array-length v3, v0

    add-int/lit8 v4, v1, 0x1

    if-ne v3, v4, :cond_0

    array-length v3, v0

    sub-int/2addr v3, v2

    aget v3, v0, v3

    if-eq v3, p1, :cond_1

    :cond_0
    add-int/lit8 v0, v1, 0x1

    new-array v0, v0, [I

    :cond_1
    const/4 v3, 0x0

    aput v3, v0, v3

    div-int v4, p1, v1

    rem-int/2addr p1, v1

    move v5, v3

    :goto_0
    if-gt v2, v1, :cond_3

    add-int/2addr v3, p1

    if-lez v3, :cond_2

    sub-int v6, v1, v3

    if-ge v6, p1, :cond_2

    add-int/lit8 v6, v4, 0x1

    sub-int/2addr v3, v1

    goto :goto_1

    :cond_2
    move v6, v4

    :goto_1
    add-int/2addr v5, v6

    aput v5, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    iput-object v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->N:[I

    return-void
.end method

.method public final r(Landroidx/recyclerview/widget/p2;)I
    .locals 0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->M0(Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public final r1(II)I
    .locals 2

    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/LinearLayoutManager;->d1()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->N:[I

    iget p0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    sub-int v1, p0, p1

    aget v1, v0, v1

    sub-int/2addr p0, p1

    sub-int/2addr p0, p2

    aget p0, v0, p0

    sub-int/2addr v1, p0

    return v1

    :cond_0
    iget-object p0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->N:[I

    add-int/2addr p2, p1

    aget p2, p0, p2

    aget p0, p0, p1

    sub-int/2addr p2, p0

    return p2
.end method

.method public final s(Landroidx/recyclerview/widget/p2;)I
    .locals 0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->N0(Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public final s1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I
    .locals 0

    iget-boolean p3, p3, Landroidx/recyclerview/widget/p2;->g:Z

    if-nez p3, :cond_0

    iget-object p2, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    iget p0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    invoke-virtual {p2, p1, p0}, Landroidx/recyclerview/widget/i0;->a(II)I

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p2, p1}, Landroidx/recyclerview/widget/f2;->b(I)I

    move-result p2

    const/4 p3, -0x1

    if-ne p2, p3, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Cannot find span size for pre layout position. "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "GridLayoutManager"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_1
    iget-object p1, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    iget p0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    invoke-virtual {p1, p2, p0}, Landroidx/recyclerview/widget/i0;->a(II)I

    move-result p0

    return p0
.end method

.method public final t1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I
    .locals 1

    iget-boolean p3, p3, Landroidx/recyclerview/widget/p2;->g:Z

    if-nez p3, :cond_0

    iget-object p2, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    iget p0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    invoke-virtual {p2, p1, p0}, Landroidx/recyclerview/widget/i0;->b(II)I

    move-result p0

    return p0

    :cond_0
    iget-object p3, p0, Landroidx/recyclerview/widget/GridLayoutManager;->Q:Landroid/util/SparseIntArray;

    const/4 v0, -0x1

    invoke-virtual {p3, p1, v0}, Landroid/util/SparseIntArray;->get(II)I

    move-result p3

    if-eq p3, v0, :cond_1

    return p3

    :cond_1
    invoke-virtual {p2, p1}, Landroidx/recyclerview/widget/f2;->b(I)I

    move-result p2

    if-ne p2, v0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Cannot find span size for pre layout position. It is not cached, not in the adapter. Pos:"

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "GridLayoutManager"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_2
    iget-object p1, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    iget p0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    invoke-virtual {p1, p2, p0}, Landroidx/recyclerview/widget/i0;->b(II)I

    move-result p0

    return p0
.end method

.method public final u1(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I
    .locals 1

    iget-boolean p3, p3, Landroidx/recyclerview/widget/p2;->g:Z

    if-nez p3, :cond_0

    iget-object p0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/i0;->c(I)I

    move-result p0

    return p0

    :cond_0
    iget-object p3, p0, Landroidx/recyclerview/widget/GridLayoutManager;->P:Landroid/util/SparseIntArray;

    const/4 v0, -0x1

    invoke-virtual {p3, p1, v0}, Landroid/util/SparseIntArray;->get(II)I

    move-result p3

    if-eq p3, v0, :cond_1

    return p3

    :cond_1
    invoke-virtual {p2, p1}, Landroidx/recyclerview/widget/f2;->b(I)I

    move-result p2

    if-ne p2, v0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Cannot find span size for pre layout position. It is not cached, not in the adapter. Pos:"

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "GridLayoutManager"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    :cond_2
    iget-object p0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/i0;->c(I)I

    move-result p0

    return p0
.end method

.method public final v()Landroidx/recyclerview/widget/y1;
    .locals 2

    iget p0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    const/4 v0, -0x2

    const/4 v1, -0x1

    if-nez p0, :cond_0

    new-instance p0, Landroidx/recyclerview/widget/h0;

    invoke-direct {p0, v0, v1}, Landroidx/recyclerview/widget/h0;-><init>(II)V

    return-object p0

    :cond_0
    new-instance p0, Landroidx/recyclerview/widget/h0;

    invoke-direct {p0, v1, v0}, Landroidx/recyclerview/widget/h0;-><init>(II)V

    return-object p0
.end method

.method public final v0(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I
    .locals 2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/GridLayoutManager;->x1()V

    iget-object v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->O:[Landroid/view/View;

    if-eqz v0, :cond_0

    array-length v0, v0

    iget v1, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    if-eq v0, v1, :cond_1

    :cond_0
    iget v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    new-array v0, v0, [Landroid/view/View;

    iput-object v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->O:[Landroid/view/View;

    :cond_1
    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;->v0(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public final v1(Landroid/view/View;IZ)V
    .locals 8

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/h0;

    iget-object v1, v0, Landroidx/recyclerview/widget/y1;->h:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->top:I

    iget v3, v1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v2, v3

    iget v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    add-int/2addr v2, v3

    iget v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    add-int/2addr v2, v3

    iget v3, v1, Landroid/graphics/Rect;->left:I

    iget v1, v1, Landroid/graphics/Rect;->right:I

    add-int/2addr v3, v1

    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v3, v1

    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    add-int/2addr v3, v1

    iget v1, v0, Landroidx/recyclerview/widget/h0;->k:I

    iget v4, v0, Landroidx/recyclerview/widget/h0;->l:I

    invoke-virtual {p0, v1, v4}, Landroidx/recyclerview/widget/GridLayoutManager;->r1(II)I

    move-result v1

    iget v4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v4, v6, :cond_0

    iget v4, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    invoke-static {v1, p2, v3, v4, v5}, Landroidx/recyclerview/widget/x1;->B(IIIIZ)I

    move-result p2

    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/z0;->k()I

    move-result v1

    iget v3, p0, Landroidx/recyclerview/widget/x1;->s:I

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-static {v1, v3, v2, v0, v6}, Landroidx/recyclerview/widget/x1;->B(IIIIZ)I

    move-result v0

    goto :goto_0

    :cond_0
    iget v4, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-static {v1, p2, v2, v4, v5}, Landroidx/recyclerview/widget/x1;->B(IIIIZ)I

    move-result p2

    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->x:Landroidx/recyclerview/widget/z0;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/z0;->k()I

    move-result v1

    iget v2, p0, Landroidx/recyclerview/widget/x1;->r:I

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    invoke-static {v1, v2, v3, v0, v6}, Landroidx/recyclerview/widget/x1;->B(IIIIZ)I

    move-result v0

    move v7, v0

    move v0, p2

    move p2, v7

    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/y1;

    if-eqz p3, :cond_1

    invoke-virtual {p0, p1, p2, v0, v1}, Landroidx/recyclerview/widget/x1;->F0(Landroid/view/View;IILandroidx/recyclerview/widget/y1;)Z

    move-result p0

    goto :goto_1

    :cond_1
    invoke-virtual {p0, p1, p2, v0, v1}, Landroidx/recyclerview/widget/x1;->D0(Landroid/view/View;IILandroidx/recyclerview/widget/y1;)Z

    move-result p0

    :goto_1
    if-eqz p0, :cond_2

    invoke-virtual {p1, p2, v0}, Landroid/view/View;->measure(II)V

    :cond_2
    return-void
.end method

.method public final w(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/recyclerview/widget/y1;
    .locals 0

    new-instance p0, Landroidx/recyclerview/widget/h0;

    invoke-direct {p0, p1, p2}, Landroidx/recyclerview/widget/h0;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object p0
.end method

.method public final w1(I)V
    .locals 1

    iget v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->L:Z

    if-lt p1, v0, :cond_1

    iput p1, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    iget-object p1, p0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/i0;->d()V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->u0()V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Span count should be at least 1. Provided "

    invoke-static {v0, p1}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final x(Landroid/view/ViewGroup$LayoutParams;)Landroidx/recyclerview/widget/y1;
    .locals 0

    instance-of p0, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz p0, :cond_0

    new-instance p0, Landroidx/recyclerview/widget/h0;

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/h0;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V

    return-object p0

    :cond_0
    new-instance p0, Landroidx/recyclerview/widget/h0;

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/h0;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    return-object p0
.end method

.method public final x0(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I
    .locals 2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/GridLayoutManager;->x1()V

    iget-object v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->O:[Landroid/view/View;

    if-eqz v0, :cond_0

    array-length v0, v0

    iget v1, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    if-eq v0, v1, :cond_1

    :cond_0
    iget v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->M:I

    new-array v0, v0, [Landroid/view/View;

    iput-object v0, p0, Landroidx/recyclerview/widget/GridLayoutManager;->O:[Landroid/view/View;

    :cond_1
    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;->x0(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I

    move-result p0

    return p0
.end method

.method public final x1()V
    .locals 2

    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->v:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget v0, p0, Landroidx/recyclerview/widget/x1;->t:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->I()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->H()I

    move-result v1

    goto :goto_0

    :cond_0
    iget v0, p0, Landroidx/recyclerview/widget/x1;->u:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->G()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->J()I

    move-result v1

    :goto_0
    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/GridLayoutManager;->q1(I)V

    return-void
.end method
