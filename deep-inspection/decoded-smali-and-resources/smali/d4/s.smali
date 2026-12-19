.class public final Ld4/s;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/graphics/Matrix;

.field public final b:Landroid/graphics/Matrix;

.field public final c:Landroid/graphics/Matrix;

.field public final d:Landroid/graphics/Matrix;

.field public final e:[F

.field public f:Ld4/e;

.field public g:Ld4/e;

.field public h:Ld4/e;

.field public i:Ld4/e;

.field public j:Ld4/e;

.field public k:Ld4/i;

.field public l:Ld4/i;

.field public m:Ld4/e;

.field public n:Ld4/e;


# direct methods
.method public constructor <init>(Lg4/d;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ld4/s;->a:Landroid/graphics/Matrix;

    iget-object v0, p1, Lg4/d;->a:Lf/u0;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lf/u0;->o()Ld4/e;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Ld4/s;->f:Ld4/e;

    iget-object v0, p1, Lg4/d;->b:Lg4/e;

    if-nez v0, :cond_1

    move-object v0, v1

    goto :goto_1

    :cond_1
    invoke-interface {v0}, Lg4/e;->o()Ld4/e;

    move-result-object v0

    :goto_1
    iput-object v0, p0, Ld4/s;->g:Ld4/e;

    iget-object v0, p1, Lg4/d;->c:Lg4/a;

    if-nez v0, :cond_2

    move-object v0, v1

    goto :goto_2

    :cond_2
    invoke-virtual {v0}, Lg4/a;->o()Ld4/e;

    move-result-object v0

    :goto_2
    iput-object v0, p0, Ld4/s;->h:Ld4/e;

    iget-object v0, p1, Lg4/d;->d:Lg4/b;

    if-nez v0, :cond_3

    move-object v0, v1

    goto :goto_3

    :cond_3
    invoke-virtual {v0}, Lg4/b;->o()Ld4/e;

    move-result-object v0

    :goto_3
    iput-object v0, p0, Ld4/s;->i:Ld4/e;

    iget-object v0, p1, Lg4/d;->f:Lg4/b;

    if-nez v0, :cond_4

    move-object v0, v1

    goto :goto_4

    :cond_4
    invoke-virtual {v0}, Lg4/b;->o()Ld4/e;

    move-result-object v0

    check-cast v0, Ld4/i;

    :goto_4
    iput-object v0, p0, Ld4/s;->k:Ld4/i;

    if-eqz v0, :cond_5

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ld4/s;->b:Landroid/graphics/Matrix;

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ld4/s;->c:Landroid/graphics/Matrix;

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Ld4/s;->d:Landroid/graphics/Matrix;

    const/16 v0, 0x9

    new-array v0, v0, [F

    iput-object v0, p0, Ld4/s;->e:[F

    goto :goto_5

    :cond_5
    iput-object v1, p0, Ld4/s;->b:Landroid/graphics/Matrix;

    iput-object v1, p0, Ld4/s;->c:Landroid/graphics/Matrix;

    iput-object v1, p0, Ld4/s;->d:Landroid/graphics/Matrix;

    iput-object v1, p0, Ld4/s;->e:[F

    :goto_5
    iget-object v0, p1, Lg4/d;->g:Lg4/b;

    if-nez v0, :cond_6

    move-object v0, v1

    goto :goto_6

    :cond_6
    invoke-virtual {v0}, Lg4/b;->o()Ld4/e;

    move-result-object v0

    check-cast v0, Ld4/i;

    :goto_6
    iput-object v0, p0, Ld4/s;->l:Ld4/i;

    iget-object v0, p1, Lg4/d;->e:Lg4/a;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lg4/a;->o()Ld4/e;

    move-result-object v0

    iput-object v0, p0, Ld4/s;->j:Ld4/e;

    :cond_7
    iget-object v0, p1, Lg4/d;->h:Lg4/b;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lg4/b;->o()Ld4/e;

    move-result-object v0

    iput-object v0, p0, Ld4/s;->m:Ld4/e;

    goto :goto_7

    :cond_8
    iput-object v1, p0, Ld4/s;->m:Ld4/e;

    :goto_7
    iget-object p1, p1, Lg4/d;->i:Lg4/b;

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Lg4/b;->o()Ld4/e;

    move-result-object p1

    iput-object p1, p0, Ld4/s;->n:Ld4/e;

    goto :goto_8

    :cond_9
    iput-object v1, p0, Ld4/s;->n:Ld4/e;

    :goto_8
    return-void
.end method


# virtual methods
.method public final a(Li4/b;)V
    .locals 1

    iget-object v0, p0, Ld4/s;->j:Ld4/e;

    invoke-virtual {p1, v0}, Li4/b;->g(Ld4/e;)V

    iget-object v0, p0, Ld4/s;->m:Ld4/e;

    invoke-virtual {p1, v0}, Li4/b;->g(Ld4/e;)V

    iget-object v0, p0, Ld4/s;->n:Ld4/e;

    invoke-virtual {p1, v0}, Li4/b;->g(Ld4/e;)V

    iget-object v0, p0, Ld4/s;->f:Ld4/e;

    invoke-virtual {p1, v0}, Li4/b;->g(Ld4/e;)V

    iget-object v0, p0, Ld4/s;->g:Ld4/e;

    invoke-virtual {p1, v0}, Li4/b;->g(Ld4/e;)V

    iget-object v0, p0, Ld4/s;->h:Ld4/e;

    invoke-virtual {p1, v0}, Li4/b;->g(Ld4/e;)V

    iget-object v0, p0, Ld4/s;->i:Ld4/e;

    invoke-virtual {p1, v0}, Li4/b;->g(Ld4/e;)V

    iget-object v0, p0, Ld4/s;->k:Ld4/i;

    invoke-virtual {p1, v0}, Li4/b;->g(Ld4/e;)V

    iget-object p0, p0, Ld4/s;->l:Ld4/i;

    invoke-virtual {p1, p0}, Li4/b;->g(Ld4/e;)V

    return-void
.end method

.method public final b(Ld4/a;)V
    .locals 1

    iget-object v0, p0, Ld4/s;->j:Ld4/e;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Ld4/e;->a(Ld4/a;)V

    :cond_0
    iget-object v0, p0, Ld4/s;->m:Ld4/e;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Ld4/e;->a(Ld4/a;)V

    :cond_1
    iget-object v0, p0, Ld4/s;->n:Ld4/e;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Ld4/e;->a(Ld4/a;)V

    :cond_2
    iget-object v0, p0, Ld4/s;->f:Ld4/e;

    if-eqz v0, :cond_3

    invoke-virtual {v0, p1}, Ld4/e;->a(Ld4/a;)V

    :cond_3
    iget-object v0, p0, Ld4/s;->g:Ld4/e;

    if-eqz v0, :cond_4

    invoke-virtual {v0, p1}, Ld4/e;->a(Ld4/a;)V

    :cond_4
    iget-object v0, p0, Ld4/s;->h:Ld4/e;

    if-eqz v0, :cond_5

    invoke-virtual {v0, p1}, Ld4/e;->a(Ld4/a;)V

    :cond_5
    iget-object v0, p0, Ld4/s;->i:Ld4/e;

    if-eqz v0, :cond_6

    invoke-virtual {v0, p1}, Ld4/e;->a(Ld4/a;)V

    :cond_6
    iget-object v0, p0, Ld4/s;->k:Ld4/i;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Ld4/e;->a(Ld4/a;)V

    :cond_7
    iget-object p0, p0, Ld4/s;->l:Ld4/i;

    if-eqz p0, :cond_8

    invoke-virtual {p0, p1}, Ld4/e;->a(Ld4/a;)V

    :cond_8
    return-void
.end method

.method public final c(Lfe/g;Ljava/lang/Object;)Z
    .locals 3

    sget-object v0, La4/a0;->f:Landroid/graphics/PointF;

    if-ne p2, v0, :cond_1

    iget-object p2, p0, Ld4/s;->f:Ld4/e;

    if-nez p2, :cond_0

    new-instance p2, Ld4/t;

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    invoke-direct {p2, p1, v0}, Ld4/t;-><init>(Lfe/g;Ljava/lang/Object;)V

    iput-object p2, p0, Ld4/s;->f:Ld4/e;

    goto/16 :goto_0

    :cond_0
    invoke-virtual {p2, p1}, Ld4/e;->k(Lfe/g;)V

    goto/16 :goto_0

    :cond_1
    sget-object v0, La4/a0;->g:Landroid/graphics/PointF;

    if-ne p2, v0, :cond_3

    iget-object p2, p0, Ld4/s;->g:Ld4/e;

    if-nez p2, :cond_2

    new-instance p2, Ld4/t;

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    invoke-direct {p2, p1, v0}, Ld4/t;-><init>(Lfe/g;Ljava/lang/Object;)V

    iput-object p2, p0, Ld4/s;->g:Ld4/e;

    goto/16 :goto_0

    :cond_2
    invoke-virtual {p2, p1}, Ld4/e;->k(Lfe/g;)V

    goto/16 :goto_0

    :cond_3
    sget-object v0, La4/a0;->h:Ljava/lang/Float;

    const/4 v1, 0x0

    if-ne p2, v0, :cond_5

    iget-object v0, p0, Ld4/s;->g:Ld4/e;

    instance-of v2, v0, Ld4/p;

    if-eqz v2, :cond_5

    check-cast v0, Ld4/p;

    iget-object p0, v0, Ld4/p;->m:Lfe/g;

    if-eqz p0, :cond_4

    iput-object v1, p0, Lfe/g;->i:Ljava/lang/Object;

    :cond_4
    iput-object p1, v0, Ld4/p;->m:Lfe/g;

    if-eqz p1, :cond_15

    iput-object v0, p1, Lfe/g;->i:Ljava/lang/Object;

    goto/16 :goto_0

    :cond_5
    sget-object v0, La4/a0;->i:Ljava/lang/Float;

    if-ne p2, v0, :cond_7

    iget-object v0, p0, Ld4/s;->g:Ld4/e;

    instance-of v2, v0, Ld4/p;

    if-eqz v2, :cond_7

    check-cast v0, Ld4/p;

    iget-object p0, v0, Ld4/p;->n:Lfe/g;

    if-eqz p0, :cond_6

    iput-object v1, p0, Lfe/g;->i:Ljava/lang/Object;

    :cond_6
    iput-object p1, v0, Ld4/p;->n:Lfe/g;

    if-eqz p1, :cond_15

    iput-object v0, p1, Lfe/g;->i:Ljava/lang/Object;

    goto/16 :goto_0

    :cond_7
    sget-object v0, La4/a0;->o:Ln4/c;

    if-ne p2, v0, :cond_9

    iget-object p2, p0, Ld4/s;->h:Ld4/e;

    if-nez p2, :cond_8

    new-instance p2, Ld4/t;

    new-instance v0, Ln4/c;

    invoke-direct {v0}, Ln4/c;-><init>()V

    invoke-direct {p2, p1, v0}, Ld4/t;-><init>(Lfe/g;Ljava/lang/Object;)V

    iput-object p2, p0, Ld4/s;->h:Ld4/e;

    goto/16 :goto_0

    :cond_8
    invoke-virtual {p2, p1}, Ld4/e;->k(Lfe/g;)V

    goto/16 :goto_0

    :cond_9
    sget-object v0, La4/a0;->p:Ljava/lang/Float;

    const/4 v1, 0x0

    if-ne p2, v0, :cond_b

    iget-object p2, p0, Ld4/s;->i:Ld4/e;

    if-nez p2, :cond_a

    new-instance p2, Ld4/t;

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-direct {p2, p1, v0}, Ld4/t;-><init>(Lfe/g;Ljava/lang/Object;)V

    iput-object p2, p0, Ld4/s;->i:Ld4/e;

    goto/16 :goto_0

    :cond_a
    invoke-virtual {p2, p1}, Ld4/e;->k(Lfe/g;)V

    goto/16 :goto_0

    :cond_b
    sget-object v0, La4/a0;->c:Ljava/lang/Integer;

    if-ne p2, v0, :cond_d

    iget-object p2, p0, Ld4/s;->j:Ld4/e;

    if-nez p2, :cond_c

    new-instance p2, Ld4/t;

    const/16 v0, 0x64

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p2, p1, v0}, Ld4/t;-><init>(Lfe/g;Ljava/lang/Object;)V

    iput-object p2, p0, Ld4/s;->j:Ld4/e;

    goto/16 :goto_0

    :cond_c
    invoke-virtual {p2, p1}, Ld4/e;->k(Lfe/g;)V

    goto/16 :goto_0

    :cond_d
    sget-object v0, La4/a0;->C:Ljava/lang/Float;

    const/high16 v2, 0x42c80000    # 100.0f

    if-ne p2, v0, :cond_f

    iget-object p2, p0, Ld4/s;->m:Ld4/e;

    if-nez p2, :cond_e

    new-instance p2, Ld4/t;

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-direct {p2, p1, v0}, Ld4/t;-><init>(Lfe/g;Ljava/lang/Object;)V

    iput-object p2, p0, Ld4/s;->m:Ld4/e;

    goto :goto_0

    :cond_e
    invoke-virtual {p2, p1}, Ld4/e;->k(Lfe/g;)V

    goto :goto_0

    :cond_f
    sget-object v0, La4/a0;->D:Ljava/lang/Float;

    if-ne p2, v0, :cond_11

    iget-object p2, p0, Ld4/s;->n:Ld4/e;

    if-nez p2, :cond_10

    new-instance p2, Ld4/t;

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-direct {p2, p1, v0}, Ld4/t;-><init>(Lfe/g;Ljava/lang/Object;)V

    iput-object p2, p0, Ld4/s;->n:Ld4/e;

    goto :goto_0

    :cond_10
    invoke-virtual {p2, p1}, Ld4/e;->k(Lfe/g;)V

    goto :goto_0

    :cond_11
    sget-object v0, La4/a0;->q:Ljava/lang/Float;

    if-ne p2, v0, :cond_13

    iget-object p2, p0, Ld4/s;->k:Ld4/i;

    if-nez p2, :cond_12

    new-instance p2, Ld4/i;

    new-instance v0, Ln4/a;

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-direct {v0, v1}, Ln4/a;-><init>(Ljava/lang/Object;)V

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p2, v0}, Ld4/i;-><init>(Ljava/util/List;)V

    iput-object p2, p0, Ld4/s;->k:Ld4/i;

    :cond_12
    iget-object p0, p0, Ld4/s;->k:Ld4/i;

    invoke-virtual {p0, p1}, Ld4/e;->k(Lfe/g;)V

    goto :goto_0

    :cond_13
    sget-object v0, La4/a0;->r:Ljava/lang/Float;

    if-ne p2, v0, :cond_16

    iget-object p2, p0, Ld4/s;->l:Ld4/i;

    if-nez p2, :cond_14

    new-instance p2, Ld4/i;

    new-instance v0, Ln4/a;

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-direct {v0, v1}, Ln4/a;-><init>(Ljava/lang/Object;)V

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p2, v0}, Ld4/i;-><init>(Ljava/util/List;)V

    iput-object p2, p0, Ld4/s;->l:Ld4/i;

    :cond_14
    iget-object p0, p0, Ld4/s;->l:Ld4/i;

    invoke-virtual {p0, p1}, Ld4/e;->k(Lfe/g;)V

    :cond_15
    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public final d()Landroid/graphics/Matrix;
    .locals 16

    move-object/from16 v0, p0

    iget-object v1, v0, Ld4/s;->a:Landroid/graphics/Matrix;

    invoke-virtual {v1}, Landroid/graphics/Matrix;->reset()V

    iget-object v2, v0, Ld4/s;->g:Ld4/e;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/PointF;

    if-eqz v2, :cond_1

    iget v4, v2, Landroid/graphics/PointF;->x:F

    cmpl-float v5, v4, v3

    if-nez v5, :cond_0

    iget v5, v2, Landroid/graphics/PointF;->y:F

    cmpl-float v5, v5, v3

    if-eqz v5, :cond_1

    :cond_0
    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    :cond_1
    iget-object v2, v0, Ld4/s;->i:Ld4/e;

    if-eqz v2, :cond_3

    instance-of v4, v2, Ld4/t;

    if-eqz v4, :cond_2

    invoke-virtual {v2}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    goto :goto_0

    :cond_2
    check-cast v2, Ld4/i;

    invoke-virtual {v2}, Ld4/i;->l()F

    move-result v2

    :goto_0
    cmpl-float v4, v2, v3

    if-eqz v4, :cond_3

    invoke-virtual {v1, v2}, Landroid/graphics/Matrix;->preRotate(F)Z

    :cond_3
    iget-object v2, v0, Ld4/s;->k:Ld4/i;

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v2, :cond_9

    iget-object v5, v0, Ld4/s;->l:Ld4/i;

    const/high16 v6, 0x42b40000    # 90.0f

    if-nez v5, :cond_4

    move v5, v3

    goto :goto_1

    :cond_4
    invoke-virtual {v5}, Ld4/i;->l()F

    move-result v5

    neg-float v5, v5

    add-float/2addr v5, v6

    float-to-double v7, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    double-to-float v5, v7

    :goto_1
    iget-object v7, v0, Ld4/s;->l:Ld4/i;

    if-nez v7, :cond_5

    move v6, v4

    goto :goto_2

    :cond_5
    invoke-virtual {v7}, Ld4/i;->l()F

    move-result v7

    neg-float v7, v7

    add-float/2addr v7, v6

    float-to-double v6, v7

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    :goto_2
    invoke-virtual {v2}, Ld4/i;->l()F

    move-result v2

    float-to-double v7, v2

    invoke-static {v7, v8}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Math;->tan(D)D

    move-result-wide v7

    double-to-float v2, v7

    const/4 v7, 0x0

    move v8, v7

    :goto_3
    const/16 v9, 0x9

    iget-object v10, v0, Ld4/s;->e:[F

    if-ge v8, v9, :cond_6

    aput v3, v10, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_6
    aput v5, v10, v7

    const/4 v8, 0x1

    aput v6, v10, v8

    neg-float v11, v6

    const/4 v12, 0x3

    aput v11, v10, v12

    const/4 v13, 0x4

    aput v5, v10, v13

    const/16 v14, 0x8

    aput v4, v10, v14

    iget-object v15, v0, Ld4/s;->b:Landroid/graphics/Matrix;

    invoke-virtual {v15, v10}, Landroid/graphics/Matrix;->setValues([F)V

    move v8, v7

    :goto_4
    if-ge v8, v9, :cond_7

    aput v3, v10, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    :cond_7
    aput v4, v10, v7

    aput v2, v10, v12

    aput v4, v10, v13

    aput v4, v10, v14

    iget-object v2, v0, Ld4/s;->c:Landroid/graphics/Matrix;

    invoke-virtual {v2, v10}, Landroid/graphics/Matrix;->setValues([F)V

    move v8, v7

    :goto_5
    if-ge v8, v9, :cond_8

    aput v3, v10, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    :cond_8
    aput v5, v10, v7

    const/4 v7, 0x1

    aput v11, v10, v7

    aput v6, v10, v12

    aput v5, v10, v13

    aput v4, v10, v14

    iget-object v5, v0, Ld4/s;->d:Landroid/graphics/Matrix;

    invoke-virtual {v5, v10}, Landroid/graphics/Matrix;->setValues([F)V

    invoke-virtual {v2, v15}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    invoke-virtual {v5, v2}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    invoke-virtual {v1, v5}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    :cond_9
    iget-object v2, v0, Ld4/s;->h:Ld4/e;

    if-eqz v2, :cond_b

    invoke-virtual {v2}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ln4/c;

    iget v5, v2, Ln4/c;->a:F

    cmpl-float v6, v5, v4

    if-nez v6, :cond_a

    iget v6, v2, Ln4/c;->b:F

    cmpl-float v4, v6, v4

    if-eqz v4, :cond_b

    :cond_a
    iget v2, v2, Ln4/c;->b:F

    invoke-virtual {v1, v5, v2}, Landroid/graphics/Matrix;->preScale(FF)Z

    :cond_b
    iget-object v0, v0, Ld4/s;->f:Ld4/e;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    iget v2, v0, Landroid/graphics/PointF;->x:F

    cmpl-float v4, v2, v3

    if-nez v4, :cond_c

    iget v4, v0, Landroid/graphics/PointF;->y:F

    cmpl-float v3, v4, v3

    if-eqz v3, :cond_d

    :cond_c
    neg-float v2, v2

    iget v0, v0, Landroid/graphics/PointF;->y:F

    neg-float v0, v0

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    :cond_d
    return-object v1
.end method

.method public final e(F)Landroid/graphics/Matrix;
    .locals 8

    iget-object v0, p0, Ld4/s;->g:Ld4/e;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    :goto_0
    iget-object v2, p0, Ld4/s;->h:Ld4/e;

    if-nez v2, :cond_1

    move-object v2, v1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ln4/c;

    :goto_1
    iget-object v3, p0, Ld4/s;->a:Landroid/graphics/Matrix;

    invoke-virtual {v3}, Landroid/graphics/Matrix;->reset()V

    if-eqz v0, :cond_2

    iget v4, v0, Landroid/graphics/PointF;->x:F

    mul-float/2addr v4, p1

    iget v0, v0, Landroid/graphics/PointF;->y:F

    mul-float/2addr v0, p1

    invoke-virtual {v3, v4, v0}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    :cond_2
    if-eqz v2, :cond_3

    iget v0, v2, Ln4/c;->a:F

    float-to-double v4, v0

    float-to-double v6, p1

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-float v0, v4

    iget v2, v2, Ln4/c;->b:F

    float-to-double v4, v2

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-float v2, v4

    invoke-virtual {v3, v0, v2}, Landroid/graphics/Matrix;->preScale(FF)Z

    :cond_3
    iget-object v0, p0, Ld4/s;->i:Ld4/e;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iget-object p0, p0, Ld4/s;->f:Ld4/e;

    if-nez p0, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Landroid/graphics/PointF;

    :goto_2
    mul-float/2addr v0, p1

    const/4 p0, 0x0

    if-nez v1, :cond_5

    move p1, p0

    goto :goto_3

    :cond_5
    iget p1, v1, Landroid/graphics/PointF;->x:F

    :goto_3
    if-nez v1, :cond_6

    goto :goto_4

    :cond_6
    iget p0, v1, Landroid/graphics/PointF;->y:F

    :goto_4
    invoke-virtual {v3, v0, p1, p0}, Landroid/graphics/Matrix;->preRotate(FFF)Z

    :cond_7
    return-object v3
.end method
