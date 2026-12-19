.class public final Lg0/f;
.super Lg0/j;
.source "SourceFile"


# instance fields
.field public A0:[Lg0/b;

.field public B0:[Lg0/b;

.field public C0:I

.field public D0:Z

.field public E0:Z

.field public F0:Ljava/lang/ref/WeakReference;

.field public G0:Ljava/lang/ref/WeakReference;

.field public H0:Ljava/lang/ref/WeakReference;

.field public I0:Ljava/lang/ref/WeakReference;

.field public final J0:Ljava/util/HashSet;

.field public final K0:Lh0/b;

.field public final q0:Lfe/g;

.field public final r0:Lh0/e;

.field public s0:I

.field public t0:Landroidx/constraintlayout/widget/e;

.field public u0:Z

.field public final v0:Le0/d;

.field public w0:I

.field public x0:I

.field public y0:I

.field public z0:I


# direct methods
.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Lg0/j;-><init>()V

    new-instance v0, Lfe/g;

    invoke-direct {v0, p0}, Lfe/g;-><init>(Lg0/f;)V

    iput-object v0, p0, Lg0/f;->q0:Lfe/g;

    new-instance v0, Lh0/e;

    invoke-direct {v0, p0}, Lh0/e;-><init>(Lg0/f;)V

    iput-object v0, p0, Lg0/f;->r0:Lh0/e;

    const/4 v0, 0x0

    iput-object v0, p0, Lg0/f;->t0:Landroidx/constraintlayout/widget/e;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lg0/f;->u0:Z

    new-instance v2, Le0/d;

    invoke-direct {v2}, Le0/d;-><init>()V

    iput-object v2, p0, Lg0/f;->v0:Le0/d;

    iput v1, p0, Lg0/f;->y0:I

    iput v1, p0, Lg0/f;->z0:I

    const/4 v2, 0x4

    new-array v3, v2, [Lg0/b;

    iput-object v3, p0, Lg0/f;->A0:[Lg0/b;

    new-array v2, v2, [Lg0/b;

    iput-object v2, p0, Lg0/f;->B0:[Lg0/b;

    const/16 v2, 0x101

    iput v2, p0, Lg0/f;->C0:I

    iput-boolean v1, p0, Lg0/f;->D0:Z

    iput-boolean v1, p0, Lg0/f;->E0:Z

    iput-object v0, p0, Lg0/f;->F0:Ljava/lang/ref/WeakReference;

    iput-object v0, p0, Lg0/f;->G0:Ljava/lang/ref/WeakReference;

    iput-object v0, p0, Lg0/f;->H0:Ljava/lang/ref/WeakReference;

    iput-object v0, p0, Lg0/f;->I0:Ljava/lang/ref/WeakReference;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lg0/f;->J0:Ljava/util/HashSet;

    new-instance v0, Lh0/b;

    invoke-direct {v0}, Lh0/b;-><init>()V

    iput-object v0, p0, Lg0/f;->K0:Lh0/b;

    return-void
.end method

.method public static R(Lg0/e;Landroidx/constraintlayout/widget/e;Lh0/b;)V
    .locals 9

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lg0/e;->f0:I

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eq v0, v1, :cond_14

    instance-of v0, p0, Lg0/g;

    if-nez v0, :cond_14

    instance-of v0, p0, Lg0/a;

    if-eqz v0, :cond_1

    goto/16 :goto_9

    :cond_1
    iget-object v0, p0, Lg0/e;->o0:[I

    aget v1, v0, v2

    iput v1, p2, Lh0/b;->a:I

    const/4 v1, 0x1

    aget v0, v0, v1

    iput v0, p2, Lh0/b;->b:I

    invoke-virtual {p0}, Lg0/e;->o()I

    move-result v0

    iput v0, p2, Lh0/b;->c:I

    invoke-virtual {p0}, Lg0/e;->i()I

    move-result v0

    iput v0, p2, Lh0/b;->d:I

    iput-boolean v2, p2, Lh0/b;->i:Z

    iput v2, p2, Lh0/b;->j:I

    iget v0, p2, Lh0/b;->a:I

    const/4 v3, 0x3

    if-ne v0, v3, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    iget v4, p2, Lh0/b;->b:I

    if-ne v4, v3, :cond_3

    move v3, v1

    goto :goto_1

    :cond_3
    move v3, v2

    :goto_1
    const/4 v4, 0x0

    if-eqz v0, :cond_4

    iget v5, p0, Lg0/e;->V:F

    cmpl-float v5, v5, v4

    if-lez v5, :cond_4

    move v5, v1

    goto :goto_2

    :cond_4
    move v5, v2

    :goto_2
    if-eqz v3, :cond_5

    iget v6, p0, Lg0/e;->V:F

    cmpl-float v4, v6, v4

    if-lez v4, :cond_5

    move v4, v1

    goto :goto_3

    :cond_5
    move v4, v2

    :goto_3
    const/4 v6, 0x2

    if-eqz v0, :cond_7

    invoke-virtual {p0, v2}, Lg0/e;->r(I)Z

    move-result v7

    if-eqz v7, :cond_7

    iget v7, p0, Lg0/e;->r:I

    if-nez v7, :cond_7

    if-nez v5, :cond_7

    iput v6, p2, Lh0/b;->a:I

    if-eqz v3, :cond_6

    iget v0, p0, Lg0/e;->s:I

    if-nez v0, :cond_6

    iput v1, p2, Lh0/b;->a:I

    :cond_6
    move v0, v2

    :cond_7
    if-eqz v3, :cond_9

    invoke-virtual {p0, v1}, Lg0/e;->r(I)Z

    move-result v7

    if-eqz v7, :cond_9

    iget v7, p0, Lg0/e;->s:I

    if-nez v7, :cond_9

    if-nez v4, :cond_9

    iput v6, p2, Lh0/b;->b:I

    if-eqz v0, :cond_8

    iget v3, p0, Lg0/e;->r:I

    if-nez v3, :cond_8

    iput v1, p2, Lh0/b;->b:I

    :cond_8
    move v3, v2

    :cond_9
    invoke-virtual {p0}, Lg0/e;->y()Z

    move-result v7

    if-eqz v7, :cond_a

    iput v1, p2, Lh0/b;->a:I

    move v0, v2

    :cond_a
    invoke-virtual {p0}, Lg0/e;->z()Z

    move-result v7

    if-eqz v7, :cond_b

    iput v1, p2, Lh0/b;->b:I

    move v3, v2

    :cond_b
    const/4 v7, 0x4

    iget-object v8, p0, Lg0/e;->t:[I

    if-eqz v5, :cond_e

    aget v5, v8, v2

    if-ne v5, v7, :cond_c

    iput v1, p2, Lh0/b;->a:I

    goto :goto_5

    :cond_c
    if-nez v3, :cond_e

    iget v3, p2, Lh0/b;->b:I

    if-ne v3, v1, :cond_d

    iget v3, p2, Lh0/b;->d:I

    goto :goto_4

    :cond_d
    iput v6, p2, Lh0/b;->a:I

    invoke-virtual {p1, p0, p2}, Landroidx/constraintlayout/widget/e;->b(Lg0/e;Lh0/b;)V

    iget v3, p2, Lh0/b;->f:I

    :goto_4
    iput v1, p2, Lh0/b;->a:I

    iget v5, p0, Lg0/e;->V:F

    int-to-float v3, v3

    mul-float/2addr v5, v3

    float-to-int v3, v5

    iput v3, p2, Lh0/b;->c:I

    :cond_e
    :goto_5
    if-eqz v4, :cond_12

    aget v3, v8, v1

    if-ne v3, v7, :cond_f

    iput v1, p2, Lh0/b;->b:I

    goto :goto_7

    :cond_f
    if-nez v0, :cond_12

    iget v0, p2, Lh0/b;->a:I

    if-ne v0, v1, :cond_10

    iget v0, p2, Lh0/b;->c:I

    goto :goto_6

    :cond_10
    iput v6, p2, Lh0/b;->b:I

    invoke-virtual {p1, p0, p2}, Landroidx/constraintlayout/widget/e;->b(Lg0/e;Lh0/b;)V

    iget v0, p2, Lh0/b;->e:I

    :goto_6
    iput v1, p2, Lh0/b;->b:I

    iget v3, p0, Lg0/e;->W:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_11

    int-to-float v0, v0

    iget v3, p0, Lg0/e;->V:F

    div-float/2addr v0, v3

    float-to-int v0, v0

    iput v0, p2, Lh0/b;->d:I

    goto :goto_7

    :cond_11
    iget v3, p0, Lg0/e;->V:F

    int-to-float v0, v0

    mul-float/2addr v3, v0

    float-to-int v0, v3

    iput v0, p2, Lh0/b;->d:I

    :cond_12
    :goto_7
    invoke-virtual {p1, p0, p2}, Landroidx/constraintlayout/widget/e;->b(Lg0/e;Lh0/b;)V

    iget p1, p2, Lh0/b;->e:I

    invoke-virtual {p0, p1}, Lg0/e;->K(I)V

    iget p1, p2, Lh0/b;->f:I

    invoke-virtual {p0, p1}, Lg0/e;->H(I)V

    iget-boolean p1, p2, Lh0/b;->h:Z

    iput-boolean p1, p0, Lg0/e;->E:Z

    iget p1, p2, Lh0/b;->g:I

    iput p1, p0, Lg0/e;->Z:I

    if-lez p1, :cond_13

    goto :goto_8

    :cond_13
    move v1, v2

    :goto_8
    iput-boolean v1, p0, Lg0/e;->E:Z

    iput v2, p2, Lh0/b;->j:I

    return-void

    :cond_14
    :goto_9
    iput v2, p2, Lh0/b;->e:I

    iput v2, p2, Lh0/b;->f:I

    return-void
.end method


# virtual methods
.method public final A()V
    .locals 1

    iget-object v0, p0, Lg0/f;->v0:Le0/d;

    invoke-virtual {v0}, Le0/d;->t()V

    const/4 v0, 0x0

    iput v0, p0, Lg0/f;->w0:I

    iput v0, p0, Lg0/f;->x0:I

    invoke-super {p0}, Lg0/j;->A()V

    return-void
.end method

.method public final L(ZZ)V
    .locals 3

    invoke-super {p0, p1, p2}, Lg0/e;->L(ZZ)V

    iget-object v0, p0, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, p0, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lg0/e;

    invoke-virtual {v2, p1, p2}, Lg0/e;->L(ZZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final N()V
    .locals 29

    move-object/from16 v1, p0

    const/4 v2, 0x0

    iput v2, v1, Lg0/e;->X:I

    iput v2, v1, Lg0/e;->Y:I

    iput-boolean v2, v1, Lg0/f;->D0:Z

    iput-boolean v2, v1, Lg0/f;->E0:Z

    iget-object v0, v1, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lg0/e;->o()I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual/range {p0 .. p0}, Lg0/e;->i()I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iget-object v5, v1, Lg0/e;->o0:[I

    const/4 v6, 0x1

    aget v7, v5, v6

    aget v8, v5, v2

    iget v9, v1, Lg0/f;->s0:I

    iget-object v12, v1, Lg0/e;->I:Lg0/d;

    iget-object v13, v1, Lg0/e;->H:Lg0/d;

    if-nez v9, :cond_1d

    iget v9, v1, Lg0/f;->C0:I

    invoke-static {v9, v6}, Lzn/a;->o(II)Z

    move-result v9

    if-eqz v9, :cond_1d

    iget-object v9, v1, Lg0/f;->t0:Landroidx/constraintlayout/widget/e;

    aget v14, v5, v2

    aget v15, v5, v6

    invoke-virtual/range {p0 .. p0}, Lg0/e;->B()V

    iget-object v11, v1, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v10

    :goto_0
    if-ge v2, v10, :cond_0

    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lg0/e;

    invoke-virtual/range {v17 .. v17}, Lg0/e;->B()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    iget-boolean v2, v1, Lg0/f;->u0:Z

    if-ne v14, v6, :cond_1

    invoke-virtual/range {p0 .. p0}, Lg0/e;->o()I

    move-result v14

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v14}, Lg0/e;->F(II)V

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    invoke-virtual {v13, v6}, Lg0/d;->i(I)V

    iput v6, v1, Lg0/e;->X:I

    :goto_1
    const/4 v6, 0x0

    const/4 v14, 0x0

    const/16 v18, 0x0

    :goto_2
    const/high16 v19, 0x3f000000    # 0.5f

    if-ge v6, v10, :cond_7

    invoke-virtual {v11, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v21, v13

    move-object/from16 v13, v20

    check-cast v13, Lg0/e;

    move/from16 v20, v4

    instance-of v4, v13, Lg0/g;

    if-eqz v4, :cond_5

    check-cast v13, Lg0/g;

    iget v4, v13, Lg0/g;->t0:I

    move-object/from16 v22, v5

    const/4 v5, 0x1

    if-ne v4, v5, :cond_6

    iget v4, v13, Lg0/g;->q0:I

    const/4 v5, -0x1

    if-eq v4, v5, :cond_2

    invoke-virtual {v13, v4}, Lg0/g;->N(I)V

    goto :goto_3

    :cond_2
    iget v4, v13, Lg0/g;->r0:I

    if-eq v4, v5, :cond_3

    invoke-virtual/range {p0 .. p0}, Lg0/e;->y()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual/range {p0 .. p0}, Lg0/e;->o()I

    move-result v4

    iget v5, v13, Lg0/g;->r0:I

    sub-int/2addr v4, v5

    invoke-virtual {v13, v4}, Lg0/g;->N(I)V

    goto :goto_3

    :cond_3
    invoke-virtual/range {p0 .. p0}, Lg0/e;->y()Z

    move-result v4

    if-eqz v4, :cond_4

    iget v4, v13, Lg0/g;->p0:F

    invoke-virtual/range {p0 .. p0}, Lg0/e;->o()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v4, v5

    add-float v4, v4, v19

    float-to-int v4, v4

    invoke-virtual {v13, v4}, Lg0/g;->N(I)V

    :cond_4
    :goto_3
    const/4 v14, 0x1

    goto :goto_4

    :cond_5
    move-object/from16 v22, v5

    instance-of v4, v13, Lg0/a;

    if-eqz v4, :cond_6

    check-cast v13, Lg0/a;

    invoke-virtual {v13}, Lg0/a;->P()I

    move-result v4

    if-nez v4, :cond_6

    const/16 v18, 0x1

    :cond_6
    :goto_4
    add-int/lit8 v6, v6, 0x1

    move/from16 v4, v20

    move-object/from16 v13, v21

    move-object/from16 v5, v22

    goto :goto_2

    :cond_7
    move/from16 v20, v4

    move-object/from16 v22, v5

    move-object/from16 v21, v13

    if-eqz v14, :cond_9

    const/4 v4, 0x0

    :goto_5
    if-ge v4, v10, :cond_9

    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lg0/e;

    instance-of v6, v5, Lg0/g;

    if-eqz v6, :cond_8

    check-cast v5, Lg0/g;

    iget v6, v5, Lg0/g;->t0:I

    const/4 v13, 0x1

    if-ne v6, v13, :cond_8

    const/4 v6, 0x0

    invoke-static {v6, v5, v9, v2}, Luh/a;->J(ILg0/e;Landroidx/constraintlayout/widget/e;Z)V

    goto :goto_6

    :cond_8
    const/4 v6, 0x0

    :goto_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_9
    const/4 v6, 0x0

    invoke-static {v6, v1, v9, v2}, Luh/a;->J(ILg0/e;Landroidx/constraintlayout/widget/e;Z)V

    if-eqz v18, :cond_b

    const/4 v4, 0x0

    :goto_7
    if-ge v4, v10, :cond_b

    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lg0/e;

    instance-of v6, v5, Lg0/a;

    if-eqz v6, :cond_a

    check-cast v5, Lg0/a;

    invoke-virtual {v5}, Lg0/a;->P()I

    move-result v6

    if-nez v6, :cond_a

    invoke-virtual {v5}, Lg0/a;->O()Z

    move-result v6

    if-eqz v6, :cond_a

    const/4 v6, 0x1

    invoke-static {v6, v5, v9, v2}, Luh/a;->J(ILg0/e;Landroidx/constraintlayout/widget/e;Z)V

    :cond_a
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_b
    const/4 v4, 0x1

    if-ne v15, v4, :cond_c

    invoke-virtual/range {p0 .. p0}, Lg0/e;->i()I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v4}, Lg0/e;->G(II)V

    goto :goto_8

    :cond_c
    const/4 v5, 0x0

    invoke-virtual {v12, v5}, Lg0/d;->i(I)V

    iput v5, v1, Lg0/e;->Y:I

    :goto_8
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_9
    if-ge v4, v10, :cond_12

    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lg0/e;

    instance-of v14, v13, Lg0/g;

    if-eqz v14, :cond_10

    check-cast v13, Lg0/g;

    iget v14, v13, Lg0/g;->t0:I

    if-nez v14, :cond_11

    iget v5, v13, Lg0/g;->q0:I

    const/4 v14, -0x1

    if-eq v5, v14, :cond_d

    invoke-virtual {v13, v5}, Lg0/g;->N(I)V

    goto :goto_a

    :cond_d
    iget v5, v13, Lg0/g;->r0:I

    if-eq v5, v14, :cond_e

    invoke-virtual/range {p0 .. p0}, Lg0/e;->z()Z

    move-result v5

    if-eqz v5, :cond_e

    invoke-virtual/range {p0 .. p0}, Lg0/e;->i()I

    move-result v5

    iget v14, v13, Lg0/g;->r0:I

    sub-int/2addr v5, v14

    invoke-virtual {v13, v5}, Lg0/g;->N(I)V

    goto :goto_a

    :cond_e
    invoke-virtual/range {p0 .. p0}, Lg0/e;->z()Z

    move-result v5

    if-eqz v5, :cond_f

    iget v5, v13, Lg0/g;->p0:F

    invoke-virtual/range {p0 .. p0}, Lg0/e;->i()I

    move-result v14

    int-to-float v14, v14

    mul-float/2addr v5, v14

    add-float v5, v5, v19

    float-to-int v5, v5

    invoke-virtual {v13, v5}, Lg0/g;->N(I)V

    :cond_f
    :goto_a
    const/4 v5, 0x1

    goto :goto_b

    :cond_10
    instance-of v14, v13, Lg0/a;

    if-eqz v14, :cond_11

    check-cast v13, Lg0/a;

    invoke-virtual {v13}, Lg0/a;->P()I

    move-result v13

    const/4 v14, 0x1

    if-ne v13, v14, :cond_11

    const/4 v6, 0x1

    :cond_11
    :goto_b
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    :cond_12
    if-eqz v5, :cond_14

    const/4 v4, 0x0

    :goto_c
    if-ge v4, v10, :cond_14

    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lg0/e;

    instance-of v13, v5, Lg0/g;

    if-eqz v13, :cond_13

    check-cast v5, Lg0/g;

    iget v13, v5, Lg0/g;->t0:I

    if-nez v13, :cond_13

    const/4 v13, 0x1

    invoke-static {v13, v5, v9}, Luh/a;->q0(ILg0/e;Landroidx/constraintlayout/widget/e;)V

    :cond_13
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    :cond_14
    const/4 v4, 0x0

    invoke-static {v4, v1, v9}, Luh/a;->q0(ILg0/e;Landroidx/constraintlayout/widget/e;)V

    if-eqz v6, :cond_16

    const/4 v4, 0x0

    :goto_d
    if-ge v4, v10, :cond_16

    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lg0/e;

    instance-of v6, v5, Lg0/a;

    if-eqz v6, :cond_15

    check-cast v5, Lg0/a;

    invoke-virtual {v5}, Lg0/a;->P()I

    move-result v6

    const/4 v13, 0x1

    if-ne v6, v13, :cond_15

    invoke-virtual {v5}, Lg0/a;->O()Z

    move-result v6

    if-eqz v6, :cond_15

    invoke-static {v13, v5, v9}, Luh/a;->q0(ILg0/e;Landroidx/constraintlayout/widget/e;)V

    :cond_15
    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    :cond_16
    const/4 v4, 0x0

    :goto_e
    if-ge v4, v10, :cond_1a

    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lg0/e;

    invoke-virtual {v5}, Lg0/e;->x()Z

    move-result v6

    if-eqz v6, :cond_19

    invoke-static {v5}, Luh/a;->h(Lg0/e;)Z

    move-result v6

    if-eqz v6, :cond_19

    sget-object v6, Luh/a;->j:Lh0/b;

    invoke-static {v5, v9, v6}, Lg0/f;->R(Lg0/e;Landroidx/constraintlayout/widget/e;Lh0/b;)V

    instance-of v6, v5, Lg0/g;

    if-eqz v6, :cond_18

    move-object v6, v5

    check-cast v6, Lg0/g;

    iget v6, v6, Lg0/g;->t0:I

    if-nez v6, :cond_17

    const/4 v6, 0x0

    invoke-static {v6, v5, v9}, Luh/a;->q0(ILg0/e;Landroidx/constraintlayout/widget/e;)V

    goto :goto_f

    :cond_17
    const/4 v6, 0x0

    invoke-static {v6, v5, v9, v2}, Luh/a;->J(ILg0/e;Landroidx/constraintlayout/widget/e;Z)V

    goto :goto_f

    :cond_18
    const/4 v6, 0x0

    invoke-static {v6, v5, v9, v2}, Luh/a;->J(ILg0/e;Landroidx/constraintlayout/widget/e;Z)V

    invoke-static {v6, v5, v9}, Luh/a;->q0(ILg0/e;Landroidx/constraintlayout/widget/e;)V

    :cond_19
    :goto_f
    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    :cond_1a
    const/4 v2, 0x0

    :goto_10
    if-ge v2, v3, :cond_1e

    iget-object v4, v1, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lg0/e;

    invoke-virtual {v4}, Lg0/e;->x()Z

    move-result v5

    if-eqz v5, :cond_1c

    instance-of v5, v4, Lg0/g;

    if-nez v5, :cond_1c

    instance-of v5, v4, Lg0/a;

    if-nez v5, :cond_1c

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lg0/e;->h(I)I

    move-result v6

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lg0/e;->h(I)I

    move-result v9

    const/4 v10, 0x3

    if-ne v6, v10, :cond_1b

    iget v6, v4, Lg0/e;->r:I

    if-eq v6, v5, :cond_1b

    if-ne v9, v10, :cond_1b

    iget v6, v4, Lg0/e;->s:I

    if-eq v6, v5, :cond_1b

    const/4 v5, 0x1

    goto :goto_11

    :cond_1b
    const/4 v5, 0x0

    :goto_11
    if-nez v5, :cond_1c

    new-instance v5, Lh0/b;

    invoke-direct {v5}, Lh0/b;-><init>()V

    iget-object v6, v1, Lg0/f;->t0:Landroidx/constraintlayout/widget/e;

    invoke-static {v4, v6, v5}, Lg0/f;->R(Lg0/e;Landroidx/constraintlayout/widget/e;Lh0/b;)V

    :cond_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_1d
    move/from16 v20, v4

    move-object/from16 v22, v5

    move-object/from16 v21, v13

    :cond_1e
    iget-object v2, v1, Lg0/f;->v0:Le0/d;

    const/4 v4, 0x2

    if-le v3, v4, :cond_57

    if-eq v8, v4, :cond_1f

    if-ne v7, v4, :cond_57

    :cond_1f
    iget v6, v1, Lg0/f;->C0:I

    const/16 v9, 0x400

    invoke-static {v6, v9}, Lzn/a;->o(II)Z

    move-result v6

    if-eqz v6, :cond_57

    iget-object v6, v1, Lg0/f;->t0:Landroidx/constraintlayout/widget/e;

    iget-object v9, v1, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v11, 0x0

    :goto_12
    if-ge v11, v10, :cond_22

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lg0/e;

    const/4 v14, 0x0

    aget v15, v22, v14

    const/16 v17, 0x1

    aget v4, v22, v17

    iget-object v13, v13, Lg0/e;->o0:[I

    aget v5, v13, v14

    aget v13, v13, v17

    invoke-static {v15, v4, v5, v13}, Lk9/c;->Z0(IIII)Z

    move-result v4

    if-nez v4, :cond_21

    move/from16 v27, v0

    move/from16 v24, v3

    move/from16 v26, v7

    move/from16 v28, v8

    move-object/from16 v25, v12

    :cond_20
    :goto_13
    const/4 v0, 0x0

    goto/16 :goto_2e

    :cond_21
    add-int/lit8 v11, v11, 0x1

    const/4 v4, 0x2

    goto :goto_12

    :cond_22
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v23, 0x0

    :goto_14
    if-ge v4, v10, :cond_33

    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v25, v12

    move-object/from16 v12, v24

    check-cast v12, Lg0/e;

    move/from16 v24, v3

    const/16 v16, 0x0

    aget v3, v22, v16

    move/from16 v26, v7

    const/16 v17, 0x1

    aget v7, v22, v17

    move/from16 v27, v0

    iget-object v0, v12, Lg0/e;->o0:[I

    move/from16 v28, v8

    aget v8, v0, v16

    aget v0, v0, v17

    invoke-static {v3, v7, v8, v0}, Lk9/c;->Z0(IIII)Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, v1, Lg0/f;->K0:Lh0/b;

    invoke-static {v12, v6, v0}, Lg0/f;->R(Lg0/e;Landroidx/constraintlayout/widget/e;Lh0/b;)V

    :cond_23
    instance-of v0, v12, Lg0/g;

    if-eqz v0, :cond_27

    move-object v3, v12

    check-cast v3, Lg0/g;

    iget v7, v3, Lg0/g;->t0:I

    if-nez v7, :cond_25

    if-nez v13, :cond_24

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    move-object v13, v7

    :cond_24
    invoke-virtual {v13, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_25
    iget v7, v3, Lg0/g;->t0:I

    const/4 v8, 0x1

    if-ne v7, v8, :cond_27

    if-nez v5, :cond_26

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    :cond_26
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_27
    instance-of v3, v12, Lg0/i;

    if-eqz v3, :cond_2e

    instance-of v3, v12, Lg0/a;

    if-eqz v3, :cond_2b

    move-object v3, v12

    check-cast v3, Lg0/a;

    invoke-virtual {v3}, Lg0/a;->P()I

    move-result v7

    if-nez v7, :cond_29

    if-nez v11, :cond_28

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    move-object v11, v7

    :cond_28
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_29
    invoke-virtual {v3}, Lg0/a;->P()I

    move-result v7

    const/4 v8, 0x1

    if-ne v7, v8, :cond_2e

    if-nez v14, :cond_2a

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    :cond_2a
    invoke-virtual {v14, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_2b
    move-object v3, v12

    check-cast v3, Lg0/i;

    if-nez v11, :cond_2c

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    :cond_2c
    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-nez v14, :cond_2d

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    :cond_2d
    invoke-virtual {v14, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2e
    :goto_15
    iget-object v3, v12, Lg0/e;->H:Lg0/d;

    iget-object v3, v3, Lg0/d;->f:Lg0/d;

    if-nez v3, :cond_30

    iget-object v3, v12, Lg0/e;->J:Lg0/d;

    iget-object v3, v3, Lg0/d;->f:Lg0/d;

    if-nez v3, :cond_30

    if-nez v0, :cond_30

    instance-of v3, v12, Lg0/a;

    if-nez v3, :cond_30

    if-nez v15, :cond_2f

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    :cond_2f
    invoke-virtual {v15, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_30
    iget-object v3, v12, Lg0/e;->I:Lg0/d;

    iget-object v3, v3, Lg0/d;->f:Lg0/d;

    if-nez v3, :cond_32

    iget-object v3, v12, Lg0/e;->K:Lg0/d;

    iget-object v3, v3, Lg0/d;->f:Lg0/d;

    if-nez v3, :cond_32

    iget-object v3, v12, Lg0/e;->L:Lg0/d;

    iget-object v3, v3, Lg0/d;->f:Lg0/d;

    if-nez v3, :cond_32

    if-nez v0, :cond_32

    instance-of v0, v12, Lg0/a;

    if-nez v0, :cond_32

    if-nez v23, :cond_31

    new-instance v23, Ljava/util/ArrayList;

    invoke-direct/range {v23 .. v23}, Ljava/util/ArrayList;-><init>()V

    :cond_31
    move-object/from16 v0, v23

    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v23, v0

    :cond_32
    add-int/lit8 v4, v4, 0x1

    move/from16 v3, v24

    move-object/from16 v12, v25

    move/from16 v7, v26

    move/from16 v0, v27

    move/from16 v8, v28

    goto/16 :goto_14

    :cond_33
    move/from16 v27, v0

    move/from16 v24, v3

    move/from16 v26, v7

    move/from16 v28, v8

    move-object/from16 v25, v12

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz v5, :cond_34

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_16
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_34

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lg0/g;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static {v4, v6, v0, v5}, Lk9/c;->t(Lg0/e;ILjava/util/ArrayList;Lh0/m;)Lh0/m;

    goto :goto_16

    :cond_34
    const/4 v5, 0x0

    const/4 v6, 0x0

    if-eqz v11, :cond_35

    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_17
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_35

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lg0/i;

    invoke-static {v4, v6, v0, v5}, Lk9/c;->t(Lg0/e;ILjava/util/ArrayList;Lh0/m;)Lh0/m;

    move-result-object v7

    invoke-virtual {v4, v6, v7, v0}, Lg0/i;->N(ILh0/m;Ljava/util/ArrayList;)V

    invoke-virtual {v7, v0}, Lh0/m;->a(Ljava/util/ArrayList;)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    goto :goto_17

    :cond_35
    sget-object v3, Lg0/c;->e:Lg0/c;

    invoke-virtual {v1, v3}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v3

    iget-object v3, v3, Lg0/d;->a:Ljava/util/HashSet;

    if-eqz v3, :cond_36

    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_18
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_36

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lg0/d;

    iget-object v4, v4, Lg0/d;->d:Lg0/e;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static {v4, v6, v0, v5}, Lk9/c;->t(Lg0/e;ILjava/util/ArrayList;Lh0/m;)Lh0/m;

    goto :goto_18

    :cond_36
    sget-object v3, Lg0/c;->i:Lg0/c;

    invoke-virtual {v1, v3}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v3

    iget-object v3, v3, Lg0/d;->a:Ljava/util/HashSet;

    if-eqz v3, :cond_37

    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_19
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_37

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lg0/d;

    iget-object v4, v4, Lg0/d;->d:Lg0/e;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static {v4, v6, v0, v5}, Lk9/c;->t(Lg0/e;ILjava/util/ArrayList;Lh0/m;)Lh0/m;

    goto :goto_19

    :cond_37
    sget-object v3, Lg0/c;->l:Lg0/c;

    invoke-virtual {v1, v3}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v4

    iget-object v4, v4, Lg0/d;->a:Ljava/util/HashSet;

    if-eqz v4, :cond_38

    invoke-virtual {v4}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_38

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lg0/d;

    iget-object v5, v5, Lg0/d;->d:Lg0/e;

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v5, v7, v0, v6}, Lk9/c;->t(Lg0/e;ILjava/util/ArrayList;Lh0/m;)Lh0/m;

    goto :goto_1a

    :cond_38
    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v15, :cond_39

    invoke-virtual {v15}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_39

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lg0/e;

    invoke-static {v5, v7, v0, v6}, Lk9/c;->t(Lg0/e;ILjava/util/ArrayList;Lh0/m;)Lh0/m;

    goto :goto_1b

    :cond_39
    if-eqz v13, :cond_3a

    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lg0/g;

    const/4 v7, 0x1

    invoke-static {v5, v7, v0, v6}, Lk9/c;->t(Lg0/e;ILjava/util/ArrayList;Lh0/m;)Lh0/m;

    goto :goto_1c

    :cond_3a
    const/4 v7, 0x1

    if-eqz v14, :cond_3b

    invoke-virtual {v14}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lg0/i;

    invoke-static {v5, v7, v0, v6}, Lk9/c;->t(Lg0/e;ILjava/util/ArrayList;Lh0/m;)Lh0/m;

    move-result-object v8

    invoke-virtual {v5, v7, v8, v0}, Lg0/i;->N(ILh0/m;Ljava/util/ArrayList;)V

    invoke-virtual {v8, v0}, Lh0/m;->a(Ljava/util/ArrayList;)V

    const/4 v6, 0x0

    const/4 v7, 0x1

    goto :goto_1d

    :cond_3b
    sget-object v4, Lg0/c;->h:Lg0/c;

    invoke-virtual {v1, v4}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v4

    iget-object v4, v4, Lg0/d;->a:Ljava/util/HashSet;

    if-eqz v4, :cond_3c

    invoke-virtual {v4}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lg0/d;

    iget-object v5, v5, Lg0/d;->d:Lg0/e;

    const/4 v6, 0x0

    const/4 v7, 0x1

    invoke-static {v5, v7, v0, v6}, Lk9/c;->t(Lg0/e;ILjava/util/ArrayList;Lh0/m;)Lh0/m;

    goto :goto_1e

    :cond_3c
    sget-object v4, Lg0/c;->k:Lg0/c;

    invoke-virtual {v1, v4}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v4

    iget-object v4, v4, Lg0/d;->a:Ljava/util/HashSet;

    if-eqz v4, :cond_3d

    invoke-virtual {v4}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lg0/d;

    iget-object v5, v5, Lg0/d;->d:Lg0/e;

    const/4 v6, 0x0

    const/4 v7, 0x1

    invoke-static {v5, v7, v0, v6}, Lk9/c;->t(Lg0/e;ILjava/util/ArrayList;Lh0/m;)Lh0/m;

    goto :goto_1f

    :cond_3d
    sget-object v4, Lg0/c;->j:Lg0/c;

    invoke-virtual {v1, v4}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v4

    iget-object v4, v4, Lg0/d;->a:Ljava/util/HashSet;

    if-eqz v4, :cond_3e

    invoke-virtual {v4}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_20
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lg0/d;

    iget-object v5, v5, Lg0/d;->d:Lg0/e;

    const/4 v6, 0x0

    const/4 v7, 0x1

    invoke-static {v5, v7, v0, v6}, Lk9/c;->t(Lg0/e;ILjava/util/ArrayList;Lh0/m;)Lh0/m;

    goto :goto_20

    :cond_3e
    invoke-virtual {v1, v3}, Lg0/e;->g(Lg0/c;)Lg0/d;

    move-result-object v3

    iget-object v3, v3, Lg0/d;->a:Ljava/util/HashSet;

    if-eqz v3, :cond_3f

    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_21
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lg0/d;

    iget-object v4, v4, Lg0/d;->d:Lg0/e;

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-static {v4, v6, v0, v5}, Lk9/c;->t(Lg0/e;ILjava/util/ArrayList;Lh0/m;)Lh0/m;

    goto :goto_21

    :cond_3f
    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v23, :cond_40

    invoke-virtual/range {v23 .. v23}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_22
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_40

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lg0/e;

    invoke-static {v4, v6, v0, v5}, Lk9/c;->t(Lg0/e;ILjava/util/ArrayList;Lh0/m;)Lh0/m;

    goto :goto_22

    :cond_40
    const/4 v3, 0x0

    :goto_23
    if-ge v3, v10, :cond_47

    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lg0/e;

    iget-object v5, v4, Lg0/e;->o0:[I

    const/4 v7, 0x0

    aget v8, v5, v7

    const/4 v7, 0x3

    if-ne v8, v7, :cond_41

    aget v5, v5, v6

    if-ne v5, v7, :cond_41

    const/4 v5, 0x1

    goto :goto_24

    :cond_41
    const/4 v5, 0x0

    :goto_24
    if-eqz v5, :cond_46

    iget v5, v4, Lg0/e;->m0:I

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v8, 0x0

    :goto_25
    if-ge v8, v6, :cond_43

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lh0/m;

    iget v12, v11, Lh0/m;->b:I

    if-ne v5, v12, :cond_42

    goto :goto_26

    :cond_42
    add-int/lit8 v8, v8, 0x1

    goto :goto_25

    :cond_43
    const/4 v11, 0x0

    :goto_26
    iget v4, v4, Lg0/e;->n0:I

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_27
    if-ge v6, v5, :cond_45

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lh0/m;

    iget v12, v8, Lh0/m;->b:I

    if-ne v4, v12, :cond_44

    goto :goto_28

    :cond_44
    add-int/lit8 v6, v6, 0x1

    goto :goto_27

    :cond_45
    const/4 v8, 0x0

    :goto_28
    if-eqz v11, :cond_46

    if-eqz v8, :cond_46

    const/4 v4, 0x0

    invoke-virtual {v11, v4, v8}, Lh0/m;->c(ILh0/m;)V

    const/4 v4, 0x2

    iput v4, v8, Lh0/m;->c:I

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_46
    add-int/lit8 v3, v3, 0x1

    const/4 v6, 0x1

    goto :goto_23

    :cond_47
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-gt v3, v4, :cond_48

    goto/16 :goto_13

    :cond_48
    const/4 v3, 0x0

    aget v5, v22, v3

    const/4 v6, 0x2

    if-ne v5, v6, :cond_4c

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v6, v3

    const/4 v7, 0x0

    :goto_29
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lh0/m;

    iget v9, v8, Lh0/m;->c:I

    if-ne v9, v4, :cond_49

    goto :goto_2a

    :cond_49
    invoke-virtual {v8, v2, v3}, Lh0/m;->b(Le0/d;I)I

    move-result v9

    if-le v9, v6, :cond_4a

    move-object v7, v8

    move v6, v9

    :cond_4a
    :goto_2a
    const/4 v3, 0x0

    goto :goto_29

    :cond_4b
    if-eqz v7, :cond_4c

    invoke-virtual {v1, v4}, Lg0/e;->I(I)V

    invoke-virtual {v1, v6}, Lg0/e;->K(I)V

    goto :goto_2b

    :cond_4c
    const/4 v7, 0x0

    :goto_2b
    aget v3, v22, v4

    const/4 v5, 0x2

    if-ne v3, v5, :cond_50

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v5, 0x0

    :cond_4d
    :goto_2c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lh0/m;

    iget v8, v6, Lh0/m;->c:I

    if-nez v8, :cond_4e

    goto :goto_2c

    :cond_4e
    invoke-virtual {v6, v2, v4}, Lh0/m;->b(Le0/d;I)I

    move-result v8

    if-le v8, v3, :cond_4d

    move-object v5, v6

    move v3, v8

    goto :goto_2c

    :cond_4f
    if-eqz v5, :cond_50

    invoke-virtual {v1, v4}, Lg0/e;->J(I)V

    invoke-virtual {v1, v3}, Lg0/e;->H(I)V

    goto :goto_2d

    :cond_50
    const/4 v5, 0x0

    :goto_2d
    if-nez v7, :cond_51

    if-eqz v5, :cond_20

    :cond_51
    const/4 v0, 0x1

    :goto_2e
    if-eqz v0, :cond_56

    move/from16 v3, v28

    const/4 v4, 0x2

    if-ne v3, v4, :cond_53

    invoke-virtual/range {p0 .. p0}, Lg0/e;->o()I

    move-result v0

    move/from16 v4, v27

    if-ge v4, v0, :cond_52

    if-lez v4, :cond_52

    invoke-virtual {v1, v4}, Lg0/e;->K(I)V

    const/4 v5, 0x1

    iput-boolean v5, v1, Lg0/f;->D0:Z

    goto :goto_2f

    :cond_52
    invoke-virtual/range {p0 .. p0}, Lg0/e;->o()I

    move-result v0

    goto :goto_30

    :cond_53
    move/from16 v4, v27

    :goto_2f
    move v0, v4

    :goto_30
    move/from16 v5, v26

    const/4 v4, 0x2

    if-ne v5, v4, :cond_55

    invoke-virtual/range {p0 .. p0}, Lg0/e;->i()I

    move-result v4

    move/from16 v6, v20

    if-ge v6, v4, :cond_54

    if-lez v6, :cond_54

    invoke-virtual {v1, v6}, Lg0/e;->H(I)V

    const/4 v4, 0x1

    iput-boolean v4, v1, Lg0/f;->E0:Z

    goto :goto_31

    :cond_54
    invoke-virtual/range {p0 .. p0}, Lg0/e;->i()I

    move-result v4

    goto :goto_32

    :cond_55
    move/from16 v6, v20

    :goto_31
    move v4, v6

    :goto_32
    move v6, v4

    move v4, v0

    const/4 v0, 0x1

    goto :goto_34

    :cond_56
    move/from16 v6, v20

    move/from16 v5, v26

    move/from16 v4, v27

    move/from16 v3, v28

    goto :goto_33

    :cond_57
    move v4, v0

    move/from16 v24, v3

    move v5, v7

    move v3, v8

    move-object/from16 v25, v12

    move/from16 v6, v20

    :goto_33
    const/4 v0, 0x0

    :goto_34
    const/16 v7, 0x40

    invoke-virtual {v1, v7}, Lg0/f;->S(I)Z

    move-result v8

    if-nez v8, :cond_59

    const/16 v8, 0x80

    invoke-virtual {v1, v8}, Lg0/f;->S(I)Z

    move-result v8

    if-eqz v8, :cond_58

    goto :goto_35

    :cond_58
    const/4 v8, 0x0

    goto :goto_36

    :cond_59
    :goto_35
    const/4 v8, 0x1

    :goto_36
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v9, 0x0

    iput-boolean v9, v2, Le0/d;->g:Z

    iget v10, v1, Lg0/f;->C0:I

    if-eqz v10, :cond_5a

    if-eqz v8, :cond_5a

    const/4 v8, 0x1

    iput-boolean v8, v2, Le0/d;->g:Z

    goto :goto_37

    :cond_5a
    const/4 v8, 0x1

    :goto_37
    iget-object v10, v1, Lg0/j;->p0:Ljava/util/ArrayList;

    aget v11, v22, v9

    const/4 v12, 0x2

    if-eq v11, v12, :cond_5c

    aget v11, v22, v8

    if-ne v11, v12, :cond_5b

    goto :goto_38

    :cond_5b
    move v8, v9

    goto :goto_39

    :cond_5c
    :goto_38
    const/4 v8, 0x1

    :goto_39
    iput v9, v1, Lg0/f;->y0:I

    iput v9, v1, Lg0/f;->z0:I

    move/from16 v11, v24

    const/4 v9, 0x0

    :goto_3a
    if-ge v9, v11, :cond_5e

    iget-object v12, v1, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v12, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lg0/e;

    instance-of v13, v12, Lg0/j;

    if-eqz v13, :cond_5d

    check-cast v12, Lg0/j;

    invoke-virtual {v12}, Lg0/j;->N()V

    :cond_5d
    add-int/lit8 v9, v9, 0x1

    goto :goto_3a

    :cond_5e
    invoke-virtual {v1, v7}, Lg0/f;->S(I)Z

    move-result v9

    move v12, v0

    const/4 v0, 0x0

    const/4 v13, 0x1

    :goto_3b
    if-eqz v13, :cond_73

    const/4 v14, 0x1

    add-int/lit8 v15, v0, 0x1

    :try_start_0
    invoke-virtual {v2}, Le0/d;->t()V

    const/4 v14, 0x0

    iput v14, v1, Lg0/f;->y0:I

    iput v14, v1, Lg0/f;->z0:I

    invoke-virtual {v1, v2}, Lg0/e;->e(Le0/d;)V

    const/4 v0, 0x0

    :goto_3c
    if-ge v0, v11, :cond_5f

    iget-object v14, v1, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lg0/e;

    invoke-virtual {v14, v2}, Lg0/e;->e(Le0/d;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3c

    :cond_5f
    invoke-virtual {v1, v2}, Lg0/f;->P(Le0/d;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_5

    :try_start_1
    iget-object v0, v1, Lg0/f;->F0:Ljava/lang/ref/WeakReference;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    const/4 v13, 0x5

    if-eqz v0, :cond_60

    :try_start_2
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_60

    iget-object v0, v1, Lg0/f;->F0:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg0/d;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-object/from16 v14, v25

    :try_start_3
    invoke-virtual {v2, v14}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v7

    invoke-virtual {v2, v0}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    move-object/from16 v25, v14

    const/4 v14, 0x0

    :try_start_4
    invoke-virtual {v2, v0, v7, v14, v13}, Le0/d;->f(Le0/i;Le0/i;II)V

    const/4 v7, 0x0

    iput-object v7, v1, Lg0/f;->F0:Ljava/lang/ref/WeakReference;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3d

    :catch_0
    move-exception v0

    goto :goto_3e

    :catch_1
    move-exception v0

    move-object/from16 v25, v14

    goto :goto_3e

    :cond_60
    :goto_3d
    :try_start_5
    iget-object v0, v1, Lg0/f;->H0:Ljava/lang/ref/WeakReference;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    if-eqz v0, :cond_61

    :try_start_6
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_61

    iget-object v0, v1, Lg0/f;->H0:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg0/d;

    iget-object v7, v1, Lg0/e;->K:Lg0/d;

    invoke-virtual {v2, v7}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v7

    invoke-virtual {v2, v0}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v0

    const/4 v14, 0x0

    invoke-virtual {v2, v7, v0, v14, v13}, Le0/d;->f(Le0/i;Le0/i;II)V

    const/4 v7, 0x0

    iput-object v7, v1, Lg0/f;->H0:Ljava/lang/ref/WeakReference;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    goto :goto_3f

    :goto_3e
    const/4 v7, 0x0

    goto :goto_42

    :cond_61
    :goto_3f
    :try_start_7
    iget-object v0, v1, Lg0/f;->G0:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_62

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_62

    iget-object v0, v1, Lg0/f;->G0:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg0/d;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    move-object/from16 v7, v21

    :try_start_8
    invoke-virtual {v2, v7}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v14

    invoke-virtual {v2, v0}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    move-object/from16 v21, v7

    const/4 v7, 0x0

    :try_start_9
    invoke-virtual {v2, v0, v14, v7, v13}, Le0/d;->f(Le0/i;Le0/i;II)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3

    const/4 v7, 0x0

    :try_start_a
    iput-object v7, v1, Lg0/f;->G0:Ljava/lang/ref/WeakReference;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_4

    goto :goto_40

    :catch_2
    move-exception v0

    move-object/from16 v21, v7

    goto :goto_3e

    :cond_62
    :goto_40
    :try_start_b
    iget-object v0, v1, Lg0/f;->I0:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_63

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_63

    iget-object v0, v1, Lg0/f;->I0:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg0/d;

    iget-object v7, v1, Lg0/e;->J:Lg0/d;

    invoke-virtual {v2, v7}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v7

    invoke-virtual {v2, v0}, Le0/d;->k(Ljava/lang/Object;)Le0/i;

    move-result-object v0

    const/4 v14, 0x0

    invoke-virtual {v2, v7, v0, v14, v13}, Le0/d;->f(Le0/i;Le0/i;II)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_3

    const/4 v7, 0x0

    :try_start_c
    iput-object v7, v1, Lg0/f;->I0:Ljava/lang/ref/WeakReference;

    goto :goto_41

    :catch_3
    move-exception v0

    goto :goto_3e

    :cond_63
    const/4 v7, 0x0

    :goto_41
    invoke-virtual {v2}, Le0/d;->p()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_4

    const/16 v20, 0x1

    goto :goto_44

    :catch_4
    move-exception v0

    :goto_42
    const/4 v13, 0x1

    goto :goto_43

    :catch_5
    move-exception v0

    const/4 v7, 0x0

    :goto_43
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    sget-object v14, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    move/from16 v20, v13

    const-string v13, "EXCEPTION : "

    invoke-direct {v7, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_44
    sget-object v0, Lzn/a;->h:[Z

    if-eqz v20, :cond_68

    const/4 v7, 0x2

    const/4 v13, 0x0

    aput-boolean v13, v0, v7

    const/16 v7, 0x40

    invoke-virtual {v1, v7}, Lg0/f;->S(I)Z

    move-result v13

    invoke-virtual {v1, v2, v13}, Lg0/e;->M(Le0/d;Z)V

    iget-object v14, v1, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v14

    const/4 v7, 0x0

    const/16 v20, 0x0

    :goto_45
    if-ge v7, v14, :cond_67

    move/from16 v23, v14

    iget-object v14, v1, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v14, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lg0/e;

    invoke-virtual {v14, v2, v13}, Lg0/e;->M(Le0/d;Z)V

    move/from16 v24, v13

    iget v13, v14, Lg0/e;->h:I

    move/from16 v26, v12

    const/4 v12, -0x1

    if-ne v13, v12, :cond_65

    iget v13, v14, Lg0/e;->i:I

    if-eq v13, v12, :cond_64

    goto :goto_46

    :cond_64
    const/4 v13, 0x0

    goto :goto_47

    :cond_65
    :goto_46
    const/4 v13, 0x1

    :goto_47
    if-eqz v13, :cond_66

    const/16 v20, 0x1

    :cond_66
    add-int/lit8 v7, v7, 0x1

    move/from16 v14, v23

    move/from16 v13, v24

    move/from16 v12, v26

    goto :goto_45

    :cond_67
    move/from16 v26, v12

    const/4 v12, -0x1

    goto :goto_49

    :cond_68
    move/from16 v26, v12

    const/4 v12, -0x1

    invoke-virtual {v1, v2, v9}, Lg0/e;->M(Le0/d;Z)V

    const/4 v7, 0x0

    :goto_48
    if-ge v7, v11, :cond_69

    iget-object v13, v1, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v13, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lg0/e;

    invoke-virtual {v13, v2, v9}, Lg0/e;->M(Le0/d;Z)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_48

    :cond_69
    const/16 v20, 0x0

    :goto_49
    const/16 v7, 0x8

    if-eqz v8, :cond_6c

    if-ge v15, v7, :cond_6c

    const/4 v13, 0x2

    aget-boolean v0, v0, v13

    if-eqz v0, :cond_6c

    const/4 v0, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_4a
    if-ge v0, v11, :cond_6a

    iget-object v12, v1, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lg0/e;

    iget v7, v12, Lg0/e;->X:I

    invoke-virtual {v12}, Lg0/e;->o()I

    move-result v24

    add-int v7, v24, v7

    invoke-static {v13, v7}, Ljava/lang/Math;->max(II)I

    move-result v13

    iget v7, v12, Lg0/e;->Y:I

    invoke-virtual {v12}, Lg0/e;->i()I

    move-result v12

    add-int/2addr v12, v7

    invoke-static {v14, v12}, Ljava/lang/Math;->max(II)I

    move-result v14

    add-int/lit8 v0, v0, 0x1

    const/16 v7, 0x8

    const/4 v12, -0x1

    goto :goto_4a

    :cond_6a
    iget v0, v1, Lg0/e;->a0:I

    invoke-static {v0, v13}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v7, v1, Lg0/e;->b0:I

    invoke-static {v7, v14}, Ljava/lang/Math;->max(II)I

    move-result v7

    const/4 v12, 0x2

    if-ne v3, v12, :cond_6b

    invoke-virtual/range {p0 .. p0}, Lg0/e;->o()I

    move-result v13

    if-ge v13, v0, :cond_6b

    invoke-virtual {v1, v0}, Lg0/e;->K(I)V

    const/4 v13, 0x0

    aput v12, v22, v13

    const/16 v20, 0x1

    const/16 v26, 0x1

    :cond_6b
    if-ne v5, v12, :cond_6c

    invoke-virtual/range {p0 .. p0}, Lg0/e;->i()I

    move-result v0

    if-ge v0, v7, :cond_6c

    invoke-virtual {v1, v7}, Lg0/e;->H(I)V

    const/4 v7, 0x1

    aput v12, v22, v7

    const/16 v20, 0x1

    const/16 v26, 0x1

    :cond_6c
    iget v0, v1, Lg0/e;->a0:I

    invoke-virtual/range {p0 .. p0}, Lg0/e;->o()I

    move-result v7

    invoke-static {v0, v7}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual/range {p0 .. p0}, Lg0/e;->o()I

    move-result v7

    if-le v0, v7, :cond_6d

    invoke-virtual {v1, v0}, Lg0/e;->K(I)V

    const/4 v7, 0x1

    const/4 v12, 0x0

    aput v7, v22, v12

    move/from16 v17, v7

    move/from16 v20, v17

    goto :goto_4b

    :cond_6d
    const/4 v7, 0x1

    move/from16 v17, v26

    :goto_4b
    iget v0, v1, Lg0/e;->b0:I

    invoke-virtual/range {p0 .. p0}, Lg0/e;->i()I

    move-result v12

    invoke-static {v0, v12}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual/range {p0 .. p0}, Lg0/e;->i()I

    move-result v12

    if-le v0, v12, :cond_6e

    invoke-virtual {v1, v0}, Lg0/e;->H(I)V

    aput v7, v22, v7

    move v0, v7

    move/from16 v20, v0

    goto :goto_4c

    :cond_6e
    move/from16 v0, v17

    :goto_4c
    if-nez v0, :cond_70

    const/4 v12, 0x0

    aget v13, v22, v12

    const/4 v14, 0x2

    if-ne v13, v14, :cond_6f

    if-lez v4, :cond_6f

    invoke-virtual/range {p0 .. p0}, Lg0/e;->o()I

    move-result v13

    if-le v13, v4, :cond_6f

    iput-boolean v7, v1, Lg0/f;->D0:Z

    aput v7, v22, v12

    invoke-virtual {v1, v4}, Lg0/e;->K(I)V

    move v0, v7

    move/from16 v20, v0

    :cond_6f
    aget v12, v22, v7

    const/4 v13, 0x2

    if-ne v12, v13, :cond_71

    if-lez v6, :cond_71

    invoke-virtual/range {p0 .. p0}, Lg0/e;->i()I

    move-result v12

    if-le v12, v6, :cond_71

    iput-boolean v7, v1, Lg0/f;->E0:Z

    aput v7, v22, v7

    invoke-virtual {v1, v6}, Lg0/e;->H(I)V

    const/16 v0, 0x8

    const/4 v12, 0x1

    const/16 v20, 0x1

    goto :goto_4d

    :cond_70
    const/4 v13, 0x2

    :cond_71
    move v12, v0

    const/16 v0, 0x8

    :goto_4d
    if-le v15, v0, :cond_72

    const/16 v20, 0x0

    :cond_72
    move v0, v15

    move/from16 v13, v20

    const/16 v7, 0x40

    goto/16 :goto_3b

    :cond_73
    move/from16 v26, v12

    iput-object v10, v1, Lg0/j;->p0:Ljava/util/ArrayList;

    if-eqz v26, :cond_74

    const/4 v4, 0x0

    aput v3, v22, v4

    const/4 v3, 0x1

    aput v5, v22, v3

    :cond_74
    iget-object v0, v2, Le0/d;->l:Lw8/h0;

    invoke-virtual {v1, v0}, Lg0/j;->C(Lw8/h0;)V

    return-void
.end method

.method public final O(ILg0/e;)V
    .locals 5

    const/4 v0, 0x1

    if-nez p1, :cond_1

    iget p1, p0, Lg0/f;->y0:I

    add-int/2addr p1, v0

    iget-object v1, p0, Lg0/f;->B0:[Lg0/b;

    array-length v2, v1

    if-lt p1, v2, :cond_0

    array-length p1, v1

    mul-int/lit8 p1, p1, 0x2

    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lg0/b;

    iput-object p1, p0, Lg0/f;->B0:[Lg0/b;

    :cond_0
    iget-object p1, p0, Lg0/f;->B0:[Lg0/b;

    iget v1, p0, Lg0/f;->y0:I

    new-instance v2, Lg0/b;

    iget-boolean v3, p0, Lg0/f;->u0:Z

    const/4 v4, 0x0

    invoke-direct {v2, p2, v4, v3}, Lg0/b;-><init>(Lg0/e;IZ)V

    aput-object v2, p1, v1

    add-int/2addr v1, v0

    iput v1, p0, Lg0/f;->y0:I

    goto :goto_0

    :cond_1
    if-ne p1, v0, :cond_3

    iget p1, p0, Lg0/f;->z0:I

    add-int/2addr p1, v0

    iget-object v1, p0, Lg0/f;->A0:[Lg0/b;

    array-length v2, v1

    if-lt p1, v2, :cond_2

    array-length p1, v1

    mul-int/lit8 p1, p1, 0x2

    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lg0/b;

    iput-object p1, p0, Lg0/f;->A0:[Lg0/b;

    :cond_2
    iget-object p1, p0, Lg0/f;->A0:[Lg0/b;

    iget v1, p0, Lg0/f;->z0:I

    new-instance v2, Lg0/b;

    iget-boolean v3, p0, Lg0/f;->u0:Z

    invoke-direct {v2, p2, v0, v3}, Lg0/b;-><init>(Lg0/e;IZ)V

    aput-object v2, p1, v1

    add-int/2addr v1, v0

    iput v1, p0, Lg0/f;->z0:I

    :cond_3
    :goto_0
    return-void
.end method

.method public final P(Le0/d;)V
    .locals 14

    const/16 v0, 0x40

    invoke-virtual {p0, v0}, Lg0/f;->S(I)Z

    move-result v0

    invoke-virtual {p0, p1, v0}, Lg0/e;->b(Le0/d;Z)V

    iget-object v1, p0, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    const/4 v5, 0x1

    if-ge v3, v1, :cond_1

    iget-object v6, p0, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lg0/e;

    iget-object v7, v6, Lg0/e;->R:[Z

    aput-boolean v2, v7, v2

    aput-boolean v2, v7, v5

    instance-of v6, v6, Lg0/a;

    if-eqz v6, :cond_0

    move v4, v5

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x2

    if-eqz v4, :cond_8

    move v4, v2

    :goto_1
    if-ge v4, v1, :cond_8

    iget-object v6, p0, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lg0/e;

    instance-of v7, v6, Lg0/a;

    if-eqz v7, :cond_7

    check-cast v6, Lg0/a;

    move v7, v2

    :goto_2
    iget v8, v6, Lg0/i;->q0:I

    if-ge v7, v8, :cond_7

    iget-object v8, v6, Lg0/i;->p0:[Lg0/e;

    aget-object v8, v8, v7

    iget-boolean v9, v6, Lg0/a;->s0:Z

    if-nez v9, :cond_2

    invoke-virtual {v8}, Lg0/e;->c()Z

    move-result v9

    if-nez v9, :cond_2

    goto :goto_4

    :cond_2
    iget v9, v6, Lg0/a;->r0:I

    if-eqz v9, :cond_5

    if-ne v9, v5, :cond_3

    goto :goto_3

    :cond_3
    if-eq v9, v3, :cond_4

    const/4 v10, 0x3

    if-ne v9, v10, :cond_6

    :cond_4
    iget-object v8, v8, Lg0/e;->R:[Z

    aput-boolean v5, v8, v5

    goto :goto_4

    :cond_5
    :goto_3
    iget-object v8, v8, Lg0/e;->R:[Z

    aput-boolean v5, v8, v2

    :cond_6
    :goto_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_8
    iget-object v4, p0, Lg0/f;->J0:Ljava/util/HashSet;

    invoke-virtual {v4}, Ljava/util/HashSet;->clear()V

    move v6, v2

    :goto_5
    if-ge v6, v1, :cond_a

    iget-object v7, p0, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lg0/e;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v8, v7, Lg0/g;

    if-eqz v8, :cond_9

    invoke-virtual {v7, p1, v0}, Lg0/e;->b(Le0/d;Z)V

    :cond_9
    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    :cond_a
    :goto_6
    invoke-virtual {v4}, Ljava/util/HashSet;->size()I

    move-result v6

    const/4 v7, 0x0

    if-lez v6, :cond_d

    invoke-virtual {v4}, Ljava/util/HashSet;->size()I

    move-result v6

    invoke-virtual {v4}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_c

    invoke-virtual {v4}, Ljava/util/HashSet;->size()I

    move-result v7

    if-ne v6, v7, :cond_a

    invoke-virtual {v4}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lg0/e;

    invoke-virtual {v7, p1, v0}, Lg0/e;->b(Le0/d;Z)V

    goto :goto_7

    :cond_b
    invoke-virtual {v4}, Ljava/util/HashSet;->clear()V

    goto :goto_6

    :cond_c
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lg0/e;

    invoke-static {p0}, Lcom/honeyspace/ui/common/parser/a;->w(Lg0/e;)V

    throw v7

    :cond_d
    sget-boolean v4, Le0/d;->p:Z

    if-eqz v4, :cond_11

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    move v6, v2

    :goto_8
    if-ge v6, v1, :cond_f

    iget-object v8, p0, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lg0/e;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v9, v8, Lg0/g;

    if-nez v9, :cond_e

    invoke-virtual {v4, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_e
    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    :cond_f
    iget-object v1, p0, Lg0/e;->o0:[I

    aget v1, v1, v2

    if-ne v1, v3, :cond_10

    move v12, v2

    goto :goto_9

    :cond_10
    move v12, v5

    :goto_9
    const/4 v13, 0x0

    move-object v8, p0

    move-object v9, p0

    move-object v10, p1

    move-object v11, v4

    invoke-virtual/range {v8 .. v13}, Lg0/e;->a(Lg0/f;Le0/d;Ljava/util/HashSet;IZ)V

    invoke-virtual {v4}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_17

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lg0/e;

    invoke-static {p0, p1, v3}, Lzn/a;->h(Lg0/f;Le0/d;Lg0/e;)V

    invoke-virtual {v3, p1, v0}, Lg0/e;->b(Le0/d;Z)V

    goto :goto_a

    :cond_11
    move v4, v2

    :goto_b
    if-ge v4, v1, :cond_17

    iget-object v6, p0, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lg0/e;

    instance-of v8, v6, Lg0/f;

    if-eqz v8, :cond_15

    iget-object v8, v6, Lg0/e;->o0:[I

    aget v9, v8, v2

    aget v8, v8, v5

    if-ne v9, v3, :cond_12

    invoke-virtual {v6, v5}, Lg0/e;->I(I)V

    :cond_12
    if-ne v8, v3, :cond_13

    invoke-virtual {v6, v5}, Lg0/e;->J(I)V

    :cond_13
    invoke-virtual {v6, p1, v0}, Lg0/e;->b(Le0/d;Z)V

    if-ne v9, v3, :cond_14

    invoke-virtual {v6, v9}, Lg0/e;->I(I)V

    :cond_14
    if-ne v8, v3, :cond_16

    invoke-virtual {v6, v8}, Lg0/e;->J(I)V

    goto :goto_c

    :cond_15
    invoke-static {p0, p1, v6}, Lzn/a;->h(Lg0/f;Le0/d;Lg0/e;)V

    instance-of v8, v6, Lg0/g;

    if-nez v8, :cond_16

    invoke-virtual {v6, p1, v0}, Lg0/e;->b(Le0/d;Z)V

    :cond_16
    :goto_c
    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    :cond_17
    iget v0, p0, Lg0/f;->y0:I

    if-lez v0, :cond_18

    invoke-static {p0, p1, v7, v2}, Lk9/a;->c(Lg0/f;Le0/d;Ljava/util/ArrayList;I)V

    :cond_18
    iget v0, p0, Lg0/f;->z0:I

    if-lez v0, :cond_19

    invoke-static {p0, p1, v7, v5}, Lk9/a;->c(Lg0/f;Le0/d;Ljava/util/ArrayList;I)V

    :cond_19
    return-void
.end method

.method public final Q(IZ)Z
    .locals 12

    const/4 v0, 0x1

    and-int/2addr p2, v0

    iget-object p0, p0, Lg0/f;->r0:Lh0/e;

    iget-object v1, p0, Lh0/e;->c:Ljava/lang/Object;

    check-cast v1, Lg0/f;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lg0/e;->h(I)I

    move-result v3

    invoke-virtual {v1, v0}, Lg0/e;->h(I)I

    move-result v4

    invoke-virtual {v1}, Lg0/e;->p()I

    move-result v5

    invoke-virtual {v1}, Lg0/e;->q()I

    move-result v6

    iget-object v7, p0, Lh0/e;->e:Ljava/io/Serializable;

    if-eqz p2, :cond_4

    const/4 v8, 0x2

    if-eq v3, v8, :cond_0

    if-ne v4, v8, :cond_4

    :cond_0
    move-object v9, v7

    check-cast v9, Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lh0/n;

    iget v11, v10, Lh0/n;->f:I

    if-ne v11, p1, :cond_1

    invoke-virtual {v10}, Lh0/n;->k()Z

    move-result v10

    if-nez v10, :cond_1

    move p2, v2

    :cond_2
    if-nez p1, :cond_3

    if-eqz p2, :cond_4

    if-ne v3, v8, :cond_4

    invoke-virtual {v1, v0}, Lg0/e;->I(I)V

    invoke-virtual {p0, v1, v2}, Lh0/e;->d(Lg0/f;I)I

    move-result p2

    invoke-virtual {v1, p2}, Lg0/e;->K(I)V

    iget-object p2, v1, Lg0/e;->d:Lh0/j;

    iget-object p2, p2, Lh0/n;->e:Lh0/g;

    invoke-virtual {v1}, Lg0/e;->o()I

    move-result v8

    invoke-virtual {p2, v8}, Lh0/g;->d(I)V

    goto :goto_0

    :cond_3
    if-eqz p2, :cond_4

    if-ne v4, v8, :cond_4

    invoke-virtual {v1, v0}, Lg0/e;->J(I)V

    invoke-virtual {p0, v1, v0}, Lh0/e;->d(Lg0/f;I)I

    move-result p2

    invoke-virtual {v1, p2}, Lg0/e;->H(I)V

    iget-object p2, v1, Lg0/e;->e:Lh0/l;

    iget-object p2, p2, Lh0/n;->e:Lh0/g;

    invoke-virtual {v1}, Lg0/e;->i()I

    move-result v8

    invoke-virtual {p2, v8}, Lh0/g;->d(I)V

    :cond_4
    :goto_0
    iget-object p2, v1, Lg0/e;->o0:[I

    const/4 v8, 0x4

    if-nez p1, :cond_6

    aget p2, p2, v2

    if-eq p2, v0, :cond_5

    if-ne p2, v8, :cond_7

    :cond_5
    invoke-virtual {v1}, Lg0/e;->o()I

    move-result p2

    add-int/2addr p2, v5

    iget-object v6, v1, Lg0/e;->d:Lh0/j;

    iget-object v6, v6, Lh0/n;->i:Lh0/f;

    invoke-virtual {v6, p2}, Lh0/f;->d(I)V

    iget-object v6, v1, Lg0/e;->d:Lh0/j;

    iget-object v6, v6, Lh0/n;->e:Lh0/g;

    sub-int/2addr p2, v5

    invoke-virtual {v6, p2}, Lh0/g;->d(I)V

    goto :goto_2

    :cond_6
    aget p2, p2, v0

    if-eq p2, v0, :cond_8

    if-ne p2, v8, :cond_7

    goto :goto_1

    :cond_7
    move p2, v2

    goto :goto_3

    :cond_8
    :goto_1
    invoke-virtual {v1}, Lg0/e;->i()I

    move-result p2

    add-int/2addr p2, v6

    iget-object v5, v1, Lg0/e;->e:Lh0/l;

    iget-object v5, v5, Lh0/n;->i:Lh0/f;

    invoke-virtual {v5, p2}, Lh0/f;->d(I)V

    iget-object v5, v1, Lg0/e;->e:Lh0/l;

    iget-object v5, v5, Lh0/n;->e:Lh0/g;

    sub-int/2addr p2, v6

    invoke-virtual {v5, p2}, Lh0/g;->d(I)V

    :goto_2
    move p2, v0

    :goto_3
    invoke-virtual {p0}, Lh0/e;->i()V

    check-cast v7, Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lh0/n;

    iget v6, v5, Lh0/n;->f:I

    if-eq v6, p1, :cond_9

    goto :goto_4

    :cond_9
    iget-object v6, v5, Lh0/n;->b:Lg0/e;

    if-ne v6, v1, :cond_a

    iget-boolean v6, v5, Lh0/n;->g:Z

    if-nez v6, :cond_a

    goto :goto_4

    :cond_a
    invoke-virtual {v5}, Lh0/n;->e()V

    goto :goto_4

    :cond_b
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_c
    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_11

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lh0/n;

    iget v6, v5, Lh0/n;->f:I

    if-eq v6, p1, :cond_d

    goto :goto_5

    :cond_d
    if-nez p2, :cond_e

    iget-object v6, v5, Lh0/n;->b:Lg0/e;

    if-ne v6, v1, :cond_e

    goto :goto_5

    :cond_e
    iget-object v6, v5, Lh0/n;->h:Lh0/f;

    iget-boolean v6, v6, Lh0/f;->j:Z

    if-nez v6, :cond_f

    goto :goto_6

    :cond_f
    iget-object v6, v5, Lh0/n;->i:Lh0/f;

    iget-boolean v6, v6, Lh0/f;->j:Z

    if-nez v6, :cond_10

    goto :goto_6

    :cond_10
    instance-of v6, v5, Lh0/c;

    if-nez v6, :cond_c

    iget-object v5, v5, Lh0/n;->e:Lh0/g;

    iget-boolean v5, v5, Lh0/f;->j:Z

    if-nez v5, :cond_c

    :goto_6
    move v0, v2

    :cond_11
    invoke-virtual {v1, v3}, Lg0/e;->I(I)V

    invoke-virtual {v1, v4}, Lg0/e;->J(I)V

    return v0
.end method

.method public final S(I)Z
    .locals 0

    iget p0, p0, Lg0/f;->C0:I

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final l(Ljava/lang/StringBuilder;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lg0/e;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":{\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  actualWidth:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lg0/e;->T:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  actualHeight:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lg0/e;->U:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg0/e;

    invoke-virtual {v0, p1}, Lg0/e;->l(Ljava/lang/StringBuilder;)V

    const-string v0, ",\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const-string p0, "}"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method
