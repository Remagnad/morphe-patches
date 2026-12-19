.class public final Lc4/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lc4/f;
.implements Ld4/a;
.implements Lc4/l;


# instance fields
.field public final a:Landroid/graphics/Path;

.field public final b:Lb4/a;

.field public final c:Li4/b;

.field public final d:Ljava/lang/String;

.field public final e:Z

.field public final f:Ljava/util/ArrayList;

.field public final g:Ld4/e;

.field public final h:Ld4/e;

.field public i:Ld4/t;

.field public final j:La4/x;

.field public k:Ld4/e;

.field public l:F

.field public final m:Ld4/h;


# direct methods
.method public constructor <init>(La4/x;Li4/b;Lh4/l;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lc4/h;->a:Landroid/graphics/Path;

    new-instance v1, Lb4/a;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lb4/a;-><init>(I)V

    iput-object v1, p0, Lc4/h;->b:Lb4/a;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lc4/h;->f:Ljava/util/ArrayList;

    iput-object p2, p0, Lc4/h;->c:Li4/b;

    iget-object v1, p3, Lh4/l;->c:Ljava/lang/String;

    iput-object v1, p0, Lc4/h;->d:Ljava/lang/String;

    iget-boolean v1, p3, Lh4/l;->f:Z

    iput-boolean v1, p0, Lc4/h;->e:Z

    iput-object p1, p0, Lc4/h;->j:La4/x;

    invoke-virtual {p2}, Li4/b;->l()Lj4/c;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p2}, Li4/b;->l()Lj4/c;

    move-result-object p1

    iget-object p1, p1, Lj4/c;->h:Ljava/lang/Object;

    check-cast p1, Lg4/b;

    invoke-virtual {p1}, Lg4/b;->o()Ld4/e;

    move-result-object p1

    iput-object p1, p0, Lc4/h;->k:Ld4/e;

    invoke-virtual {p1, p0}, Ld4/e;->a(Ld4/a;)V

    iget-object p1, p0, Lc4/h;->k:Ld4/e;

    invoke-virtual {p2, p1}, Li4/b;->g(Ld4/e;)V

    :cond_0
    invoke-virtual {p2}, Li4/b;->m()Lw8/h;

    move-result-object p1

    if-eqz p1, :cond_1

    new-instance p1, Ld4/h;

    invoke-virtual {p2}, Li4/b;->m()Lw8/h;

    move-result-object v1

    invoke-direct {p1, p0, p2, v1}, Ld4/h;-><init>(Ld4/a;Li4/b;Lw8/h;)V

    iput-object p1, p0, Lc4/h;->m:Ld4/h;

    :cond_1
    iget-object p1, p3, Lh4/l;->d:Lg4/a;

    if-eqz p1, :cond_3

    iget-object v1, p3, Lh4/l;->e:Lg4/a;

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    iget-object p3, p3, Lh4/l;->b:Landroid/graphics/Path$FillType;

    invoke-virtual {v0, p3}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    invoke-virtual {p1}, Lg4/a;->o()Ld4/e;

    move-result-object p1

    iput-object p1, p0, Lc4/h;->g:Ld4/e;

    invoke-virtual {p1, p0}, Ld4/e;->a(Ld4/a;)V

    invoke-virtual {p2, p1}, Li4/b;->g(Ld4/e;)V

    invoke-virtual {v1}, Lg4/a;->o()Ld4/e;

    move-result-object p1

    iput-object p1, p0, Lc4/h;->h:Ld4/e;

    invoke-virtual {p1, p0}, Ld4/e;->a(Ld4/a;)V

    invoke-virtual {p2, p1}, Li4/b;->g(Ld4/e;)V

    return-void

    :cond_3
    :goto_0
    const/4 p1, 0x0

    iput-object p1, p0, Lc4/h;->g:Ld4/e;

    iput-object p1, p0, Lc4/h;->h:Ld4/e;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    iget-object p0, p0, Lc4/h;->j:La4/x;

    invoke-virtual {p0}, La4/x;->invalidateSelf()V

    return-void
.end method

.method public final c(Ljava/util/List;Ljava/util/List;)V
    .locals 2

    const/4 p1, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc4/d;

    instance-of v1, v0, Lc4/n;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lc4/h;->f:Ljava/util/ArrayList;

    check-cast v0, Lc4/n;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final d(Lf4/e;ILjava/util/ArrayList;Lf4/e;)V
    .locals 0

    invoke-static {p1, p2, p3, p4, p0}, Lm4/e;->d(Lf4/e;ILjava/util/ArrayList;Lf4/e;Lc4/l;)V

    return-void
.end method

.method public final e(Lfe/g;Ljava/lang/Object;)V
    .locals 3

    sget-object v0, La4/a0;->a:Ljava/lang/Integer;

    if-ne p2, v0, :cond_0

    iget-object p0, p0, Lc4/h;->g:Ld4/e;

    invoke-virtual {p0, p1}, Ld4/e;->k(Lfe/g;)V

    goto/16 :goto_0

    :cond_0
    sget-object v0, La4/a0;->d:Ljava/lang/Integer;

    if-ne p2, v0, :cond_1

    iget-object p0, p0, Lc4/h;->h:Ld4/e;

    invoke-virtual {p0, p1}, Ld4/e;->k(Lfe/g;)V

    goto/16 :goto_0

    :cond_1
    sget-object v0, La4/a0;->K:Landroid/graphics/ColorFilter;

    const/4 v1, 0x0

    iget-object v2, p0, Lc4/h;->c:Li4/b;

    if-ne p2, v0, :cond_4

    iget-object p2, p0, Lc4/h;->i:Ld4/t;

    if-eqz p2, :cond_2

    invoke-virtual {v2, p2}, Li4/b;->p(Ld4/e;)V

    :cond_2
    if-nez p1, :cond_3

    iput-object v1, p0, Lc4/h;->i:Ld4/t;

    goto/16 :goto_0

    :cond_3
    new-instance p2, Ld4/t;

    invoke-direct {p2, p1, v1}, Ld4/t;-><init>(Lfe/g;Ljava/lang/Object;)V

    iput-object p2, p0, Lc4/h;->i:Ld4/t;

    invoke-virtual {p2, p0}, Ld4/e;->a(Ld4/a;)V

    iget-object p0, p0, Lc4/h;->i:Ld4/t;

    invoke-virtual {v2, p0}, Li4/b;->g(Ld4/e;)V

    goto :goto_0

    :cond_4
    sget-object v0, La4/a0;->j:Ljava/lang/Float;

    if-ne p2, v0, :cond_6

    iget-object p2, p0, Lc4/h;->k:Ld4/e;

    if-eqz p2, :cond_5

    invoke-virtual {p2, p1}, Ld4/e;->k(Lfe/g;)V

    goto :goto_0

    :cond_5
    new-instance p2, Ld4/t;

    invoke-direct {p2, p1, v1}, Ld4/t;-><init>(Lfe/g;Ljava/lang/Object;)V

    iput-object p2, p0, Lc4/h;->k:Ld4/e;

    invoke-virtual {p2, p0}, Ld4/e;->a(Ld4/a;)V

    iget-object p0, p0, Lc4/h;->k:Ld4/e;

    invoke-virtual {v2, p0}, Li4/b;->g(Ld4/e;)V

    goto :goto_0

    :cond_6
    sget-object v0, La4/a0;->e:Ljava/lang/Integer;

    iget-object p0, p0, Lc4/h;->m:Ld4/h;

    if-ne p2, v0, :cond_7

    if-eqz p0, :cond_7

    iget-object p0, p0, Ld4/h;->b:Ld4/e;

    invoke-virtual {p0, p1}, Ld4/e;->k(Lfe/g;)V

    goto :goto_0

    :cond_7
    sget-object v0, La4/a0;->G:Ljava/lang/Float;

    if-ne p2, v0, :cond_8

    if-eqz p0, :cond_8

    invoke-virtual {p0, p1}, Ld4/h;->c(Lfe/g;)V

    goto :goto_0

    :cond_8
    sget-object v0, La4/a0;->H:Ljava/lang/Float;

    if-ne p2, v0, :cond_9

    if-eqz p0, :cond_9

    iget-object p0, p0, Ld4/h;->d:Ld4/i;

    invoke-virtual {p0, p1}, Ld4/e;->k(Lfe/g;)V

    goto :goto_0

    :cond_9
    sget-object v0, La4/a0;->I:Ljava/lang/Float;

    if-ne p2, v0, :cond_a

    if-eqz p0, :cond_a

    iget-object p0, p0, Ld4/h;->e:Ld4/i;

    invoke-virtual {p0, p1}, Ld4/e;->k(Lfe/g;)V

    goto :goto_0

    :cond_a
    sget-object v0, La4/a0;->J:Ljava/lang/Float;

    if-ne p2, v0, :cond_b

    if-eqz p0, :cond_b

    iget-object p0, p0, Ld4/h;->f:Ld4/i;

    invoke-virtual {p0, p1}, Ld4/e;->k(Lfe/g;)V

    :cond_b
    :goto_0
    return-void
.end method

.method public final f(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V
    .locals 4

    iget-object p3, p0, Lc4/h;->a:Landroid/graphics/Path;

    invoke-virtual {p3}, Landroid/graphics/Path;->reset()V

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lc4/h;->f:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_0

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc4/n;

    invoke-interface {v2}, Lc4/n;->b()Landroid/graphics/Path;

    move-result-object v2

    invoke-virtual {p3, v2, p2}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;Landroid/graphics/Matrix;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p3, p1, v0}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    iget p0, p1, Landroid/graphics/RectF;->left:F

    const/high16 p2, 0x3f800000    # 1.0f

    sub-float/2addr p0, p2

    iget p3, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr p3, p2

    iget v0, p1, Landroid/graphics/RectF;->right:F

    add-float/2addr v0, p2

    iget v1, p1, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v1, p2

    invoke-virtual {p1, p0, p3, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method public final getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lc4/h;->d:Ljava/lang/String;

    return-object p0
.end method

.method public final h(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V
    .locals 6

    iget-boolean v0, p0, Lc4/h;->e:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc4/h;->g:Ld4/e;

    check-cast v0, Ld4/f;

    invoke-virtual {v0}, Ld4/e;->b()Ln4/a;

    move-result-object v1

    invoke-virtual {v0}, Ld4/e;->d()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Ld4/f;->l(Ln4/a;F)I

    move-result v0

    int-to-float p3, p3

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr p3, v1

    iget-object v2, p0, Lc4/h;->h:Ld4/e;

    invoke-virtual {v2}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr p3, v2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr p3, v2

    mul-float/2addr p3, v1

    float-to-int p3, p3

    sget-object v1, Lm4/e;->a:Landroid/graphics/PointF;

    const/16 v1, 0xff

    invoke-static {v1, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/4 v1, 0x0

    invoke-static {v1, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    shl-int/lit8 p3, p3, 0x18

    const v2, 0xffffff

    and-int/2addr v0, v2

    or-int/2addr p3, v0

    iget-object v0, p0, Lc4/h;->b:Lb4/a;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lc4/h;->i:Ld4/t;

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Ld4/t;->f()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/graphics/ColorFilter;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    :cond_1
    iget-object p3, p0, Lc4/h;->k:Ld4/e;

    if-eqz p3, :cond_5

    invoke-virtual {p3}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Float;

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result p3

    const/4 v2, 0x0

    cmpl-float v2, p3, v2

    if-nez v2, :cond_2

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    goto :goto_1

    :cond_2
    iget v2, p0, Lc4/h;->l:F

    cmpl-float v2, p3, v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lc4/h;->c:Li4/b;

    iget v3, v2, Li4/b;->A:F

    cmpl-float v3, v3, p3

    if-nez v3, :cond_3

    iget-object v2, v2, Li4/b;->B:Landroid/graphics/BlurMaskFilter;

    goto :goto_0

    :cond_3
    new-instance v3, Landroid/graphics/BlurMaskFilter;

    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, p3, v4

    sget-object v5, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v3, v4, v5}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    iput-object v3, v2, Li4/b;->B:Landroid/graphics/BlurMaskFilter;

    iput p3, v2, Li4/b;->A:F

    move-object v2, v3

    :goto_0
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    :cond_4
    :goto_1
    iput p3, p0, Lc4/h;->l:F

    :cond_5
    iget-object p3, p0, Lc4/h;->m:Ld4/h;

    if-eqz p3, :cond_6

    invoke-virtual {p3, v0}, Ld4/h;->b(Lb4/a;)V

    :cond_6
    iget-object p3, p0, Lc4/h;->a:Landroid/graphics/Path;

    invoke-virtual {p3}, Landroid/graphics/Path;->reset()V

    :goto_2
    iget-object v2, p0, Lc4/h;->f:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_7

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc4/n;

    invoke-interface {v2}, Lc4/n;->b()Landroid/graphics/Path;

    move-result-object v2

    invoke-virtual {p3, v2, p2}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;Landroid/graphics/Matrix;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_7
    invoke-virtual {p1, p3, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lk9/a;->w()V

    return-void
.end method
