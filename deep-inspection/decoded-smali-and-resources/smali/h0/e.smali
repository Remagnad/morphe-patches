.class public final Lh0/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Z

.field public b:Z

.field public final c:Ljava/lang/Object;

.field public d:Ljava/lang/Object;

.field public final e:Ljava/io/Serializable;

.field public f:Ljava/io/Serializable;

.field public final g:Ljava/io/Serializable;

.field public h:Ljava/lang/Object;

.field public final i:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 2
    iput-object v0, p0, Lh0/e;->d:Ljava/lang/Object;

    .line 3
    iput-object v0, p0, Lh0/e;->e:Ljava/io/Serializable;

    .line 4
    iput-object v0, p0, Lh0/e;->f:Ljava/io/Serializable;

    .line 5
    iput-object v0, p0, Lh0/e;->g:Ljava/io/Serializable;

    .line 6
    iput-object v0, p0, Lh0/e;->h:Ljava/lang/Object;

    .line 7
    iput-object p1, p0, Lh0/e;->c:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 8
    iput-boolean v0, p0, Lh0/e;->a:Z

    const/4 v0, 0x1

    .line 9
    iput-boolean v0, p0, Lh0/e;->b:Z

    .line 10
    invoke-static {p1}, Lk9/a;->O(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lh0/e;->e:Ljava/io/Serializable;

    .line 11
    invoke-static {p1}, Lbm/a;->a(Landroid/content/Context;)I

    move-result p1

    if-ne p1, v0, :cond_0

    .line 12
    new-instance p1, Lcom/google/gson/internal/e;

    invoke-direct {p1, p0}, Lcom/google/gson/internal/e;-><init>(Lh0/e;)V

    iput-object p1, p0, Lh0/e;->i:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public constructor <init>(Lg0/f;)V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 14
    iput-boolean v0, p0, Lh0/e;->a:Z

    .line 15
    iput-boolean v0, p0, Lh0/e;->b:Z

    .line 16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lh0/e;->e:Ljava/io/Serializable;

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lh0/e;->f:Ljava/io/Serializable;

    const/4 v0, 0x0

    .line 18
    iput-object v0, p0, Lh0/e;->h:Ljava/lang/Object;

    .line 19
    new-instance v0, Lh0/b;

    invoke-direct {v0}, Lh0/b;-><init>()V

    iput-object v0, p0, Lh0/e;->i:Ljava/lang/Object;

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lh0/e;->g:Ljava/io/Serializable;

    .line 21
    iput-object p1, p0, Lh0/e;->c:Ljava/lang/Object;

    .line 22
    iput-object p1, p0, Lh0/e;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Lh0/f;IILjava/util/ArrayList;Lh0/k;)V
    .locals 9

    iget-object p1, p1, Lh0/f;->d:Lh0/n;

    iget-object p3, p1, Lh0/n;->c:Lh0/k;

    if-nez p3, :cond_a

    iget-object p3, p0, Lh0/e;->c:Ljava/lang/Object;

    check-cast p3, Lg0/f;

    iget-object v0, p3, Lg0/e;->d:Lh0/j;

    if-eq p1, v0, :cond_a

    iget-object p3, p3, Lg0/e;->e:Lh0/l;

    if-ne p1, p3, :cond_0

    goto/16 :goto_6

    :cond_0
    if-nez p5, :cond_1

    new-instance p5, Lh0/k;

    invoke-direct {p5, p1}, Lh0/k;-><init>(Lh0/n;)V

    invoke-virtual {p4, p5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    iput-object p5, p1, Lh0/n;->c:Lh0/k;

    iget-object p3, p5, Lh0/k;->b:Ljava/util/ArrayList;

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p3, p1, Lh0/n;->h:Lh0/f;

    iget-object v0, p3, Lh0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh0/d;

    instance-of v1, v0, Lh0/f;

    if-eqz v1, :cond_2

    move-object v1, v0

    check-cast v1, Lh0/f;

    const/4 v3, 0x0

    move-object v0, p0

    move v2, p2

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lh0/e;->a(Lh0/f;IILjava/util/ArrayList;Lh0/k;)V

    goto :goto_0

    :cond_3
    iget-object v6, p1, Lh0/n;->i:Lh0/f;

    iget-object v0, v6, Lh0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_4
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh0/d;

    instance-of v1, v0, Lh0/f;

    if-eqz v1, :cond_4

    move-object v1, v0

    check-cast v1, Lh0/f;

    const/4 v3, 0x1

    move-object v0, p0

    move v2, p2

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lh0/e;->a(Lh0/f;IILjava/util/ArrayList;Lh0/k;)V

    goto :goto_1

    :cond_5
    const/4 v7, 0x1

    if-ne p2, v7, :cond_7

    instance-of v0, p1, Lh0/l;

    if-eqz v0, :cond_7

    move-object v0, p1

    check-cast v0, Lh0/l;

    iget-object v0, v0, Lh0/l;->k:Lh0/f;

    iget-object v0, v0, Lh0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_6
    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh0/d;

    instance-of v1, v0, Lh0/f;

    if-eqz v1, :cond_6

    move-object v1, v0

    check-cast v1, Lh0/f;

    const/4 v3, 0x2

    move-object v0, p0

    move v2, p2

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lh0/e;->a(Lh0/f;IILjava/util/ArrayList;Lh0/k;)V

    goto :goto_2

    :cond_7
    iget-object p3, p3, Lh0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_3
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lh0/f;

    const/4 v3, 0x0

    move-object v0, p0

    move v2, p2

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lh0/e;->a(Lh0/f;IILjava/util/ArrayList;Lh0/k;)V

    goto :goto_3

    :cond_8
    iget-object p3, v6, Lh0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_4
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lh0/f;

    const/4 v3, 0x1

    move-object v0, p0

    move v2, p2

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lh0/e;->a(Lh0/f;IILjava/util/ArrayList;Lh0/k;)V

    goto :goto_4

    :cond_9
    if-ne p2, v7, :cond_a

    instance-of p3, p1, Lh0/l;

    if-eqz p3, :cond_a

    check-cast p1, Lh0/l;

    iget-object p1, p1, Lh0/l;->k:Lh0/f;

    iget-object p1, p1, Lh0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    move-object v1, p3

    check-cast v1, Lh0/f;

    const/4 v3, 0x2

    move-object v0, p0

    move v2, p2

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lh0/e;->a(Lh0/f;IILjava/util/ArrayList;Lh0/k;)V

    goto :goto_5

    :cond_a
    :goto_6
    return-void
.end method

.method public final b(Lg0/f;)V
    .locals 16

    move-object/from16 v0, p1

    iget-object v1, v0, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lg0/e;

    iget-object v3, v2, Lg0/e;->o0:[I

    const/4 v4, 0x0

    aget v5, v3, v4

    const/4 v9, 0x1

    aget v3, v3, v9

    iget v6, v2, Lg0/e;->f0:I

    const/16 v7, 0x8

    if-ne v6, v7, :cond_1

    iput-boolean v9, v2, Lg0/e;->a:Z

    goto :goto_0

    :cond_1
    iget v6, v2, Lg0/e;->w:F

    const/high16 v10, 0x3f800000    # 1.0f

    cmpg-float v7, v6, v10

    const/4 v8, 0x2

    const/4 v11, 0x3

    if-gez v7, :cond_2

    if-ne v5, v11, :cond_2

    iput v8, v2, Lg0/e;->r:I

    :cond_2
    iget v7, v2, Lg0/e;->z:F

    cmpg-float v12, v7, v10

    if-gez v12, :cond_3

    if-ne v3, v11, :cond_3

    iput v8, v2, Lg0/e;->s:I

    :cond_3
    iget v12, v2, Lg0/e;->V:F

    const/4 v13, 0x0

    cmpl-float v12, v12, v13

    if-lez v12, :cond_9

    if-ne v5, v11, :cond_5

    if-eq v3, v8, :cond_4

    if-ne v3, v9, :cond_5

    :cond_4
    iput v11, v2, Lg0/e;->r:I

    goto :goto_1

    :cond_5
    if-ne v3, v11, :cond_7

    if-eq v5, v8, :cond_6

    if-ne v5, v9, :cond_7

    :cond_6
    iput v11, v2, Lg0/e;->s:I

    goto :goto_1

    :cond_7
    if-ne v5, v11, :cond_9

    if-ne v3, v11, :cond_9

    iget v12, v2, Lg0/e;->r:I

    if-nez v12, :cond_8

    iput v11, v2, Lg0/e;->r:I

    :cond_8
    iget v12, v2, Lg0/e;->s:I

    if-nez v12, :cond_9

    iput v11, v2, Lg0/e;->s:I

    :cond_9
    :goto_1
    iget-object v12, v2, Lg0/e;->J:Lg0/d;

    iget-object v13, v2, Lg0/e;->H:Lg0/d;

    if-ne v5, v11, :cond_b

    iget v14, v2, Lg0/e;->r:I

    if-ne v14, v9, :cond_b

    iget-object v14, v13, Lg0/d;->f:Lg0/d;

    if-eqz v14, :cond_a

    iget-object v14, v12, Lg0/d;->f:Lg0/d;

    if-nez v14, :cond_b

    :cond_a
    move v5, v8

    :cond_b
    iget-object v14, v2, Lg0/e;->K:Lg0/d;

    iget-object v15, v2, Lg0/e;->I:Lg0/d;

    if-ne v3, v11, :cond_d

    iget v10, v2, Lg0/e;->s:I

    if-ne v10, v9, :cond_d

    iget-object v10, v15, Lg0/d;->f:Lg0/d;

    if-eqz v10, :cond_c

    iget-object v10, v14, Lg0/d;->f:Lg0/d;

    if-nez v10, :cond_d

    :cond_c
    move v10, v8

    goto :goto_2

    :cond_d
    move v10, v3

    :goto_2
    iget-object v3, v2, Lg0/e;->d:Lh0/j;

    iput v5, v3, Lh0/n;->d:I

    iget v4, v2, Lg0/e;->r:I

    iput v4, v3, Lh0/n;->a:I

    iget-object v3, v2, Lg0/e;->e:Lh0/l;

    iput v10, v3, Lh0/n;->d:I

    iget v11, v2, Lg0/e;->s:I

    iput v11, v3, Lh0/n;->a:I

    const/4 v3, 0x4

    if-eq v5, v3, :cond_e

    if-eq v5, v9, :cond_e

    if-ne v5, v8, :cond_f

    :cond_e
    if-eq v10, v3, :cond_25

    if-eq v10, v9, :cond_25

    if-ne v10, v8, :cond_f

    goto/16 :goto_8

    :cond_f
    const/high16 v12, 0x3f000000    # 0.5f

    iget-object v13, v0, Lg0/e;->o0:[I

    iget-object v14, v2, Lg0/e;->P:[Lg0/d;

    const/4 v15, 0x3

    if-ne v5, v15, :cond_18

    if-eq v10, v8, :cond_10

    if-ne v10, v9, :cond_18

    :cond_10
    if-ne v4, v15, :cond_12

    if-ne v10, v8, :cond_11

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v7, 0x2

    move-object/from16 v3, p0

    move-object v4, v2

    move v5, v7

    invoke-virtual/range {v3 .. v8}, Lh0/e;->h(Lg0/e;IIII)V

    :cond_11
    invoke-virtual {v2}, Lg0/e;->i()I

    move-result v8

    int-to-float v3, v8

    iget v4, v2, Lg0/e;->V:F

    mul-float/2addr v3, v4

    add-float/2addr v3, v12

    float-to-int v6, v3

    const/4 v7, 0x1

    move-object/from16 v3, p0

    move-object v4, v2

    move v5, v7

    invoke-virtual/range {v3 .. v8}, Lh0/e;->h(Lg0/e;IIII)V

    iget-object v3, v2, Lg0/e;->d:Lh0/j;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->o()I

    move-result v4

    invoke-virtual {v3, v4}, Lh0/g;->d(I)V

    iget-object v3, v2, Lg0/e;->e:Lh0/l;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->i()I

    move-result v4

    invoke-virtual {v3, v4}, Lh0/g;->d(I)V

    iput-boolean v9, v2, Lg0/e;->a:Z

    goto/16 :goto_0

    :cond_12
    if-ne v4, v9, :cond_13

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x2

    move-object/from16 v3, p0

    move-object v4, v2

    move v7, v10

    invoke-virtual/range {v3 .. v8}, Lh0/e;->h(Lg0/e;IIII)V

    iget-object v3, v2, Lg0/e;->d:Lh0/j;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->o()I

    move-result v2

    iput v2, v3, Lh0/g;->m:I

    goto/16 :goto_0

    :cond_13
    if-ne v4, v8, :cond_15

    const/4 v15, 0x0

    aget v8, v13, v15

    if-eq v8, v9, :cond_14

    if-ne v8, v3, :cond_16

    :cond_14
    invoke-virtual/range {p1 .. p1}, Lg0/e;->o()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v6, v3

    add-float/2addr v6, v12

    float-to-int v6, v6

    invoke-virtual {v2}, Lg0/e;->i()I

    move-result v8

    const/4 v5, 0x1

    move-object/from16 v3, p0

    move-object v4, v2

    move v7, v10

    invoke-virtual/range {v3 .. v8}, Lh0/e;->h(Lg0/e;IIII)V

    iget-object v3, v2, Lg0/e;->d:Lh0/j;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->o()I

    move-result v4

    invoke-virtual {v3, v4}, Lh0/g;->d(I)V

    iget-object v3, v2, Lg0/e;->e:Lh0/l;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->i()I

    move-result v4

    invoke-virtual {v3, v4}, Lh0/g;->d(I)V

    iput-boolean v9, v2, Lg0/e;->a:Z

    goto/16 :goto_0

    :cond_15
    const/4 v8, 0x0

    aget-object v15, v14, v8

    iget-object v8, v15, Lg0/d;->f:Lg0/d;

    if-eqz v8, :cond_17

    aget-object v8, v14, v9

    iget-object v8, v8, Lg0/d;->f:Lg0/d;

    if-nez v8, :cond_16

    goto :goto_3

    :cond_16
    const/4 v8, 0x3

    goto :goto_4

    :cond_17
    :goto_3
    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x2

    move-object/from16 v3, p0

    move-object v4, v2

    move v7, v10

    invoke-virtual/range {v3 .. v8}, Lh0/e;->h(Lg0/e;IIII)V

    iget-object v3, v2, Lg0/e;->d:Lh0/j;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->o()I

    move-result v4

    invoke-virtual {v3, v4}, Lh0/g;->d(I)V

    iget-object v3, v2, Lg0/e;->e:Lh0/l;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->i()I

    move-result v4

    invoke-virtual {v3, v4}, Lh0/g;->d(I)V

    iput-boolean v9, v2, Lg0/e;->a:Z

    goto/16 :goto_0

    :cond_18
    move v8, v15

    :goto_4
    if-ne v10, v8, :cond_22

    const/4 v15, 0x2

    if-eq v5, v15, :cond_19

    if-ne v5, v9, :cond_22

    :cond_19
    if-ne v11, v8, :cond_1c

    if-ne v5, v15, :cond_1a

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v7, 0x2

    move-object/from16 v3, p0

    move-object v4, v2

    move v5, v7

    invoke-virtual/range {v3 .. v8}, Lh0/e;->h(Lg0/e;IIII)V

    :cond_1a
    invoke-virtual {v2}, Lg0/e;->o()I

    move-result v6

    iget v3, v2, Lg0/e;->V:F

    iget v4, v2, Lg0/e;->W:I

    const/4 v5, -0x1

    if-ne v4, v5, :cond_1b

    const/high16 v4, 0x3f800000    # 1.0f

    div-float v3, v4, v3

    :cond_1b
    int-to-float v4, v6

    mul-float/2addr v4, v3

    add-float/2addr v4, v12

    float-to-int v8, v4

    const/4 v7, 0x1

    move-object/from16 v3, p0

    move-object v4, v2

    move v5, v7

    invoke-virtual/range {v3 .. v8}, Lh0/e;->h(Lg0/e;IIII)V

    iget-object v3, v2, Lg0/e;->d:Lh0/j;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->o()I

    move-result v4

    invoke-virtual {v3, v4}, Lh0/g;->d(I)V

    iget-object v3, v2, Lg0/e;->e:Lh0/l;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->i()I

    move-result v4

    invoke-virtual {v3, v4}, Lh0/g;->d(I)V

    iput-boolean v9, v2, Lg0/e;->a:Z

    goto/16 :goto_0

    :cond_1c
    if-ne v11, v9, :cond_1d

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v7, 0x2

    move-object/from16 v3, p0

    move-object v4, v2

    invoke-virtual/range {v3 .. v8}, Lh0/e;->h(Lg0/e;IIII)V

    iget-object v3, v2, Lg0/e;->e:Lh0/l;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->i()I

    move-result v2

    iput v2, v3, Lh0/g;->m:I

    goto/16 :goto_0

    :cond_1d
    const/4 v8, 0x2

    if-ne v11, v8, :cond_1f

    aget v8, v13, v9

    if-eq v8, v9, :cond_1e

    if-ne v8, v3, :cond_20

    :cond_1e
    invoke-virtual {v2}, Lg0/e;->o()I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Lg0/e;->i()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v7, v3

    add-float/2addr v7, v12

    float-to-int v8, v7

    const/4 v7, 0x1

    move-object/from16 v3, p0

    move-object v4, v2

    invoke-virtual/range {v3 .. v8}, Lh0/e;->h(Lg0/e;IIII)V

    iget-object v3, v2, Lg0/e;->d:Lh0/j;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->o()I

    move-result v4

    invoke-virtual {v3, v4}, Lh0/g;->d(I)V

    iget-object v3, v2, Lg0/e;->e:Lh0/l;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->i()I

    move-result v4

    invoke-virtual {v3, v4}, Lh0/g;->d(I)V

    iput-boolean v9, v2, Lg0/e;->a:Z

    goto/16 :goto_0

    :cond_1f
    move v3, v8

    aget-object v8, v14, v3

    iget-object v3, v8, Lg0/d;->f:Lg0/d;

    if-eqz v3, :cond_21

    const/4 v3, 0x3

    aget-object v8, v14, v3

    iget-object v3, v8, Lg0/d;->f:Lg0/d;

    if-nez v3, :cond_20

    goto :goto_5

    :cond_20
    const/4 v3, 0x3

    goto :goto_6

    :cond_21
    :goto_5
    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x2

    move-object/from16 v3, p0

    move-object v4, v2

    move v7, v10

    invoke-virtual/range {v3 .. v8}, Lh0/e;->h(Lg0/e;IIII)V

    iget-object v3, v2, Lg0/e;->d:Lh0/j;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->o()I

    move-result v4

    invoke-virtual {v3, v4}, Lh0/g;->d(I)V

    iget-object v3, v2, Lg0/e;->e:Lh0/l;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->i()I

    move-result v4

    invoke-virtual {v3, v4}, Lh0/g;->d(I)V

    iput-boolean v9, v2, Lg0/e;->a:Z

    goto/16 :goto_0

    :cond_22
    move v3, v8

    :goto_6
    if-ne v5, v3, :cond_0

    if-ne v10, v3, :cond_0

    if-eq v4, v9, :cond_24

    if-ne v11, v9, :cond_23

    goto :goto_7

    :cond_23
    const/4 v3, 0x2

    if-ne v11, v3, :cond_0

    if-ne v4, v3, :cond_0

    const/4 v3, 0x0

    aget v3, v13, v3

    if-ne v3, v9, :cond_0

    aget v3, v13, v9

    if-ne v3, v9, :cond_0

    invoke-virtual/range {p1 .. p1}, Lg0/e;->o()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v6, v3

    add-float/2addr v6, v12

    float-to-int v6, v6

    invoke-virtual/range {p1 .. p1}, Lg0/e;->i()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v7, v3

    add-float/2addr v7, v12

    float-to-int v8, v7

    const/4 v7, 0x1

    move-object/from16 v3, p0

    move-object v4, v2

    move v5, v7

    invoke-virtual/range {v3 .. v8}, Lh0/e;->h(Lg0/e;IIII)V

    iget-object v3, v2, Lg0/e;->d:Lh0/j;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->o()I

    move-result v4

    invoke-virtual {v3, v4}, Lh0/g;->d(I)V

    iget-object v3, v2, Lg0/e;->e:Lh0/l;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->i()I

    move-result v4

    invoke-virtual {v3, v4}, Lh0/g;->d(I)V

    iput-boolean v9, v2, Lg0/e;->a:Z

    goto/16 :goto_0

    :cond_24
    :goto_7
    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v7, 0x2

    move-object/from16 v3, p0

    move-object v4, v2

    move v5, v7

    invoke-virtual/range {v3 .. v8}, Lh0/e;->h(Lg0/e;IIII)V

    iget-object v3, v2, Lg0/e;->d:Lh0/j;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->o()I

    move-result v4

    iput v4, v3, Lh0/g;->m:I

    iget-object v3, v2, Lg0/e;->e:Lh0/l;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->i()I

    move-result v2

    iput v2, v3, Lh0/g;->m:I

    goto/16 :goto_0

    :cond_25
    :goto_8
    invoke-virtual {v2}, Lg0/e;->o()I

    move-result v4

    if-ne v5, v3, :cond_26

    invoke-virtual/range {p1 .. p1}, Lg0/e;->o()I

    move-result v4

    iget v5, v13, Lg0/d;->g:I

    sub-int/2addr v4, v5

    iget v5, v12, Lg0/d;->g:I

    sub-int/2addr v4, v5

    move v6, v4

    move v5, v9

    goto :goto_9

    :cond_26
    move v6, v4

    :goto_9
    invoke-virtual {v2}, Lg0/e;->i()I

    move-result v4

    if-ne v10, v3, :cond_27

    invoke-virtual/range {p1 .. p1}, Lg0/e;->i()I

    move-result v3

    iget v4, v15, Lg0/d;->g:I

    sub-int/2addr v3, v4

    iget v4, v14, Lg0/d;->g:I

    sub-int/2addr v3, v4

    move v8, v3

    move v7, v9

    goto :goto_a

    :cond_27
    move v8, v4

    move v7, v10

    :goto_a
    move-object/from16 v3, p0

    move-object v4, v2

    invoke-virtual/range {v3 .. v8}, Lh0/e;->h(Lg0/e;IIII)V

    iget-object v3, v2, Lg0/e;->d:Lh0/j;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->o()I

    move-result v4

    invoke-virtual {v3, v4}, Lh0/g;->d(I)V

    iget-object v3, v2, Lg0/e;->e:Lh0/l;

    iget-object v3, v3, Lh0/n;->e:Lh0/g;

    invoke-virtual {v2}, Lg0/e;->i()I

    move-result v4

    invoke-virtual {v3, v4}, Lh0/g;->d(I)V

    iput-boolean v9, v2, Lg0/e;->a:Z

    goto/16 :goto_0

    :cond_28
    return-void
.end method

.method public final c()V
    .locals 7

    iget-object v0, p0, Lh0/e;->e:Ljava/io/Serializable;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Lh0/e;->d:Ljava/lang/Object;

    check-cast v1, Lg0/f;

    iget-object v1, v1, Lg0/e;->d:Lh0/j;

    invoke-virtual {v1}, Lh0/j;->f()V

    iget-object v1, p0, Lh0/e;->d:Ljava/lang/Object;

    check-cast v1, Lg0/f;

    iget-object v1, v1, Lg0/e;->e:Lh0/l;

    invoke-virtual {v1}, Lh0/l;->f()V

    iget-object v1, p0, Lh0/e;->d:Ljava/lang/Object;

    check-cast v1, Lg0/f;

    iget-object v1, v1, Lg0/e;->d:Lh0/j;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lh0/e;->d:Ljava/lang/Object;

    check-cast v1, Lg0/f;

    iget-object v1, v1, Lg0/e;->e:Lh0/l;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lh0/e;->d:Ljava/lang/Object;

    check-cast v1, Lg0/f;

    iget-object v1, v1, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lg0/e;

    instance-of v6, v3, Lg0/g;

    if-eqz v6, :cond_1

    new-instance v4, Lh0/h;

    invoke-direct {v4, v3}, Lh0/h;-><init>(Lg0/e;)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Lg0/e;->v()Z

    move-result v6

    if-eqz v6, :cond_4

    iget-object v6, v3, Lg0/e;->b:Lh0/c;

    if-nez v6, :cond_2

    new-instance v6, Lh0/c;

    invoke-direct {v6, v5, v3}, Lh0/c;-><init>(ILg0/e;)V

    iput-object v6, v3, Lg0/e;->b:Lh0/c;

    :cond_2
    if-nez v2, :cond_3

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    :cond_3
    iget-object v5, v3, Lg0/e;->b:Lh0/c;

    invoke-virtual {v2, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    iget-object v5, v3, Lg0/e;->d:Lh0/j;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    invoke-virtual {v3}, Lg0/e;->w()Z

    move-result v5

    if-eqz v5, :cond_7

    iget-object v5, v3, Lg0/e;->c:Lh0/c;

    if-nez v5, :cond_5

    new-instance v5, Lh0/c;

    invoke-direct {v5, v4, v3}, Lh0/c;-><init>(ILg0/e;)V

    iput-object v5, v3, Lg0/e;->c:Lh0/c;

    :cond_5
    if-nez v2, :cond_6

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    :cond_6
    iget-object v4, v3, Lg0/e;->c:Lh0/c;

    invoke-virtual {v2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_7
    iget-object v4, v3, Lg0/e;->e:Lh0/l;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2
    instance-of v4, v3, Lg0/i;

    if-eqz v4, :cond_0

    new-instance v4, Lh0/i;

    invoke-direct {v4, v3}, Lh0/i;-><init>(Lg0/e;)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_8
    if-eqz v2, :cond_9

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_9
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lh0/n;

    invoke-virtual {v2}, Lh0/n;->f()V

    goto :goto_3

    :cond_a
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh0/n;

    iget-object v2, v1, Lh0/n;->b:Lg0/e;

    iget-object v3, p0, Lh0/e;->d:Ljava/lang/Object;

    check-cast v3, Lg0/f;

    if-ne v2, v3, :cond_b

    goto :goto_4

    :cond_b
    invoke-virtual {v1}, Lh0/n;->d()V

    goto :goto_4

    :cond_c
    iget-object v0, p0, Lh0/e;->g:Ljava/io/Serializable;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Lh0/e;->c:Ljava/lang/Object;

    check-cast v1, Lg0/f;

    iget-object v2, v1, Lg0/e;->d:Lh0/j;

    invoke-virtual {p0, v2, v5, v0}, Lh0/e;->e(Lh0/n;ILjava/util/ArrayList;)V

    iget-object v1, v1, Lg0/e;->e:Lh0/l;

    invoke-virtual {p0, v1, v4, v0}, Lh0/e;->e(Lh0/n;ILjava/util/ArrayList;)V

    iput-boolean v5, p0, Lh0/e;->a:Z

    return-void
.end method

.method public final d(Lg0/f;I)I
    .locals 18

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    move/from16 v2, p2

    iget-object v1, v1, Lh0/e;->g:Ljava/io/Serializable;

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    move-wide v7, v5

    :goto_0
    if-ge v4, v3, :cond_d

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lh0/k;

    iget-object v9, v9, Lh0/k;->a:Lh0/n;

    instance-of v10, v9, Lh0/c;

    if-eqz v10, :cond_0

    move-object v10, v9

    check-cast v10, Lh0/c;

    iget v10, v10, Lh0/n;->f:I

    if-eq v10, v2, :cond_2

    goto :goto_1

    :cond_0
    if-nez v2, :cond_1

    instance-of v10, v9, Lh0/j;

    if-nez v10, :cond_2

    goto :goto_1

    :cond_1
    instance-of v10, v9, Lh0/l;

    if-nez v10, :cond_2

    :goto_1
    move-object/from16 p0, v1

    move/from16 v16, v3

    move/from16 v17, v4

    goto/16 :goto_6

    :cond_2
    if-nez v2, :cond_3

    iget-object v10, v0, Lg0/e;->d:Lh0/j;

    goto :goto_2

    :cond_3
    iget-object v10, v0, Lg0/e;->e:Lh0/l;

    :goto_2
    iget-object v10, v10, Lh0/n;->h:Lh0/f;

    if-nez v2, :cond_4

    iget-object v11, v0, Lg0/e;->d:Lh0/j;

    goto :goto_3

    :cond_4
    iget-object v11, v0, Lg0/e;->e:Lh0/l;

    :goto_3
    iget-object v11, v11, Lh0/n;->i:Lh0/f;

    iget-object v12, v9, Lh0/n;->h:Lh0/f;

    iget-object v12, v12, Lh0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v12, v10}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v10

    iget-object v12, v9, Lh0/n;->i:Lh0/f;

    iget-object v13, v12, Lh0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v13, v11}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v11

    invoke-virtual {v9}, Lh0/n;->j()J

    move-result-wide v13

    iget-object v15, v9, Lh0/n;->h:Lh0/f;

    if-eqz v10, :cond_a

    if-eqz v11, :cond_a

    invoke-static {v15, v7, v8}, Lh0/k;->b(Lh0/f;J)J

    move-result-wide v10

    invoke-static {v12, v7, v8}, Lh0/k;->a(Lh0/f;J)J

    move-result-wide v7

    sub-long/2addr v10, v13

    iget v0, v12, Lh0/f;->f:I

    move-object/from16 p0, v1

    neg-int v1, v0

    move/from16 v16, v3

    move/from16 v17, v4

    int-to-long v3, v1

    cmp-long v1, v10, v3

    if-ltz v1, :cond_5

    int-to-long v0, v0

    add-long/2addr v10, v0

    :cond_5
    neg-long v0, v7

    sub-long/2addr v0, v13

    iget v3, v15, Lh0/f;->f:I

    int-to-long v3, v3

    sub-long/2addr v0, v3

    cmp-long v7, v0, v3

    if-ltz v7, :cond_6

    sub-long/2addr v0, v3

    :cond_6
    iget-object v3, v9, Lh0/n;->b:Lg0/e;

    if-nez v2, :cond_7

    iget v3, v3, Lg0/e;->c0:F

    goto :goto_4

    :cond_7
    const/4 v4, 0x1

    if-ne v2, v4, :cond_8

    iget v3, v3, Lg0/e;->d0:F

    goto :goto_4

    :cond_8
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 v3, -0x40800000    # -1.0f

    :goto_4
    const/4 v4, 0x0

    cmpl-float v4, v3, v4

    const/high16 v7, 0x3f800000    # 1.0f

    if-lez v4, :cond_9

    long-to-float v0, v0

    div-float/2addr v0, v3

    long-to-float v1, v10

    sub-float v4, v7, v3

    div-float/2addr v1, v4

    add-float/2addr v1, v0

    float-to-long v0, v1

    goto :goto_5

    :cond_9
    const-wide/16 v0, 0x0

    :goto_5
    long-to-float v0, v0

    mul-float v1, v0, v3

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v1, v4

    float-to-long v8, v1

    invoke-static {v7, v3, v0, v4}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result v0

    float-to-long v0, v0

    add-long/2addr v8, v13

    add-long/2addr v8, v0

    iget v0, v15, Lh0/f;->f:I

    int-to-long v0, v0

    add-long/2addr v0, v8

    iget v3, v12, Lh0/f;->f:I

    int-to-long v3, v3

    sub-long v7, v0, v3

    goto :goto_6

    :cond_a
    move-object/from16 p0, v1

    move/from16 v16, v3

    move/from16 v17, v4

    if-eqz v10, :cond_b

    iget v0, v15, Lh0/f;->f:I

    int-to-long v0, v0

    invoke-static {v15, v0, v1}, Lh0/k;->b(Lh0/f;J)J

    move-result-wide v0

    iget v3, v15, Lh0/f;->f:I

    int-to-long v3, v3

    add-long/2addr v3, v13

    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    goto :goto_6

    :cond_b
    if-eqz v11, :cond_c

    iget v0, v12, Lh0/f;->f:I

    int-to-long v0, v0

    invoke-static {v12, v0, v1}, Lh0/k;->a(Lh0/f;J)J

    move-result-wide v0

    iget v3, v12, Lh0/f;->f:I

    neg-int v3, v3

    int-to-long v3, v3

    add-long/2addr v3, v13

    neg-long v0, v0

    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    goto :goto_6

    :cond_c
    iget v0, v15, Lh0/f;->f:I

    int-to-long v0, v0

    invoke-virtual {v9}, Lh0/n;->j()J

    move-result-wide v3

    add-long/2addr v3, v0

    iget v0, v12, Lh0/f;->f:I

    int-to-long v0, v0

    sub-long v7, v3, v0

    :goto_6
    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    add-int/lit8 v4, v17, 0x1

    const-wide/16 v7, 0x0

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v3, v16

    goto/16 :goto_0

    :cond_d
    long-to-int v0, v5

    return v0
.end method

.method public final e(Lh0/n;ILjava/util/ArrayList;)V
    .locals 9

    iget-object v0, p1, Lh0/n;->h:Lh0/f;

    iget-object v0, v0, Lh0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    iget-object v2, p1, Lh0/n;->i:Lh0/f;

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh0/d;

    instance-of v2, v1, Lh0/f;

    if-eqz v2, :cond_1

    move-object v4, v1

    check-cast v4, Lh0/f;

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v3, p0

    move v5, p2

    move-object v7, p3

    invoke-virtual/range {v3 .. v8}, Lh0/e;->a(Lh0/f;IILjava/util/ArrayList;Lh0/k;)V

    goto :goto_0

    :cond_1
    instance-of v2, v1, Lh0/n;

    if-eqz v2, :cond_0

    check-cast v1, Lh0/n;

    iget-object v3, v1, Lh0/n;->h:Lh0/f;

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move v4, p2

    move-object v6, p3

    invoke-virtual/range {v2 .. v7}, Lh0/e;->a(Lh0/f;IILjava/util/ArrayList;Lh0/k;)V

    goto :goto_0

    :cond_2
    iget-object v0, v2, Lh0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh0/d;

    instance-of v2, v1, Lh0/f;

    if-eqz v2, :cond_4

    move-object v4, v1

    check-cast v4, Lh0/f;

    const/4 v6, 0x1

    const/4 v8, 0x0

    move-object v3, p0

    move v5, p2

    move-object v7, p3

    invoke-virtual/range {v3 .. v8}, Lh0/e;->a(Lh0/f;IILjava/util/ArrayList;Lh0/k;)V

    goto :goto_1

    :cond_4
    instance-of v2, v1, Lh0/n;

    if-eqz v2, :cond_3

    check-cast v1, Lh0/n;

    iget-object v3, v1, Lh0/n;->i:Lh0/f;

    const/4 v5, 0x1

    const/4 v7, 0x0

    move-object v2, p0

    move v4, p2

    move-object v6, p3

    invoke-virtual/range {v2 .. v7}, Lh0/e;->a(Lh0/f;IILjava/util/ArrayList;Lh0/k;)V

    goto :goto_1

    :cond_5
    const/4 v0, 0x1

    if-ne p2, v0, :cond_7

    check-cast p1, Lh0/l;

    iget-object p1, p1, Lh0/l;->k:Lh0/f;

    iget-object p1, p1, Lh0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh0/d;

    instance-of v1, v0, Lh0/f;

    if-eqz v1, :cond_6

    move-object v3, v0

    check-cast v3, Lh0/f;

    const/4 v5, 0x2

    const/4 v7, 0x0

    move-object v2, p0

    move v4, p2

    move-object v6, p3

    invoke-virtual/range {v2 .. v7}, Lh0/e;->a(Lh0/f;IILjava/util/ArrayList;Lh0/k;)V

    goto :goto_2

    :cond_7
    return-void
.end method

.method public final f()Z
    .locals 2

    iget-object v0, p0, Lh0/e;->c:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lbm/a;->a(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Lh0/e;->i:Ljava/lang/Object;

    check-cast p0, Lcom/google/gson/internal/e;

    iget-boolean p0, p0, Lcom/google/gson/internal/e;->b:Z

    return p0

    :cond_0
    iget-boolean p0, p0, Lh0/e;->a:Z

    return p0
.end method

.method public final g()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lh0/e;->c:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lbm/a;->a(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Lh0/e;->i:Ljava/lang/Object;

    check-cast p0, Lcom/google/gson/internal/e;

    iget-object p0, p0, Lcom/google/gson/internal/e;->c:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_0
    iget-object p0, p0, Lh0/e;->f:Ljava/io/Serializable;

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public final h(Lg0/e;IIII)V
    .locals 1

    iget-object v0, p0, Lh0/e;->i:Ljava/lang/Object;

    check-cast v0, Lh0/b;

    iput p2, v0, Lh0/b;->a:I

    iput p4, v0, Lh0/b;->b:I

    iput p3, v0, Lh0/b;->c:I

    iput p5, v0, Lh0/b;->d:I

    iget-object p0, p0, Lh0/e;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/constraintlayout/widget/e;

    invoke-virtual {p0, p1, v0}, Landroidx/constraintlayout/widget/e;->b(Lg0/e;Lh0/b;)V

    iget p0, v0, Lh0/b;->e:I

    invoke-virtual {p1, p0}, Lg0/e;->K(I)V

    iget p0, v0, Lh0/b;->f:I

    invoke-virtual {p1, p0}, Lg0/e;->H(I)V

    iget-boolean p0, v0, Lh0/b;->h:Z

    iput-boolean p0, p1, Lg0/e;->E:Z

    iget p0, v0, Lh0/b;->g:I

    iput p0, p1, Lg0/e;->Z:I

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    iput-boolean p0, p1, Lg0/e;->E:Z

    return-void
.end method

.method public final i()V
    .locals 13

    iget-object v0, p0, Lh0/e;->c:Ljava/lang/Object;

    check-cast v0, Lg0/f;

    iget-object v0, v0, Lg0/j;->p0:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg0/e;

    iget-boolean v2, v1, Lg0/e;->a:Z

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    iget-object v2, v1, Lg0/e;->o0:[I

    const/4 v3, 0x0

    aget v8, v2, v3

    const/4 v9, 0x1

    aget v10, v2, v9

    iget v2, v1, Lg0/e;->r:I

    iget v4, v1, Lg0/e;->s:I

    const/4 v5, 0x2

    const/4 v11, 0x3

    if-eq v8, v5, :cond_3

    if-ne v8, v11, :cond_2

    if-ne v2, v9, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    goto :goto_2

    :cond_3
    :goto_1
    move v2, v9

    :goto_2
    if-eq v10, v5, :cond_4

    if-ne v10, v11, :cond_5

    if-ne v4, v9, :cond_5

    :cond_4
    move v3, v9

    :cond_5
    iget-object v4, v1, Lg0/e;->d:Lh0/j;

    iget-object v4, v4, Lh0/n;->e:Lh0/g;

    iget-boolean v5, v4, Lh0/f;->j:Z

    iget-object v6, v1, Lg0/e;->e:Lh0/l;

    iget-object v6, v6, Lh0/n;->e:Lh0/g;

    iget-boolean v7, v6, Lh0/f;->j:Z

    const/4 v12, 0x1

    if-eqz v5, :cond_6

    if-eqz v7, :cond_6

    iget v5, v4, Lh0/f;->g:I

    iget v7, v6, Lh0/f;->g:I

    const/4 v6, 0x1

    move-object v2, p0

    move-object v3, v1

    move v4, v6

    invoke-virtual/range {v2 .. v7}, Lh0/e;->h(Lg0/e;IIII)V

    iput-boolean v9, v1, Lg0/e;->a:Z

    goto :goto_3

    :cond_6
    if-eqz v5, :cond_8

    if-eqz v3, :cond_8

    iget v5, v4, Lh0/f;->g:I

    iget v7, v6, Lh0/f;->g:I

    const/4 v4, 0x1

    const/4 v6, 0x2

    move-object v2, p0

    move-object v3, v1

    invoke-virtual/range {v2 .. v7}, Lh0/e;->h(Lg0/e;IIII)V

    if-ne v10, v11, :cond_7

    iget-object v2, v1, Lg0/e;->e:Lh0/l;

    iget-object v2, v2, Lh0/n;->e:Lh0/g;

    invoke-virtual {v1}, Lg0/e;->i()I

    move-result v3

    iput v3, v2, Lh0/g;->m:I

    goto :goto_3

    :cond_7
    iget-object v2, v1, Lg0/e;->e:Lh0/l;

    iget-object v2, v2, Lh0/n;->e:Lh0/g;

    invoke-virtual {v1}, Lg0/e;->i()I

    move-result v3

    invoke-virtual {v2, v3}, Lh0/g;->d(I)V

    iput-boolean v9, v1, Lg0/e;->a:Z

    goto :goto_3

    :cond_8
    if-eqz v7, :cond_a

    if-eqz v2, :cond_a

    iget v5, v4, Lh0/f;->g:I

    iget v7, v6, Lh0/f;->g:I

    const/4 v4, 0x2

    move-object v2, p0

    move-object v3, v1

    move v6, v12

    invoke-virtual/range {v2 .. v7}, Lh0/e;->h(Lg0/e;IIII)V

    if-ne v8, v11, :cond_9

    iget-object v2, v1, Lg0/e;->d:Lh0/j;

    iget-object v2, v2, Lh0/n;->e:Lh0/g;

    invoke-virtual {v1}, Lg0/e;->o()I

    move-result v3

    iput v3, v2, Lh0/g;->m:I

    goto :goto_3

    :cond_9
    iget-object v2, v1, Lg0/e;->d:Lh0/j;

    iget-object v2, v2, Lh0/n;->e:Lh0/g;

    invoke-virtual {v1}, Lg0/e;->o()I

    move-result v3

    invoke-virtual {v2, v3}, Lh0/g;->d(I)V

    iput-boolean v9, v1, Lg0/e;->a:Z

    :cond_a
    :goto_3
    iget-boolean v2, v1, Lg0/e;->a:Z

    if-eqz v2, :cond_0

    iget-object v2, v1, Lg0/e;->e:Lh0/l;

    iget-object v2, v2, Lh0/l;->l:Lh0/a;

    if-eqz v2, :cond_0

    iget v1, v1, Lg0/e;->Z:I

    invoke-virtual {v2, v1}, Lh0/g;->d(I)V

    goto/16 :goto_0

    :cond_b
    return-void
.end method
