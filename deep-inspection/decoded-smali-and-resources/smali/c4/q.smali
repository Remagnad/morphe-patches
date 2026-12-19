.class public final Lc4/q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lc4/f;
.implements Lc4/n;
.implements Lc4/k;
.implements Ld4/a;
.implements Lc4/l;


# instance fields
.field public final a:Landroid/graphics/Matrix;

.field public final b:Landroid/graphics/Path;

.field public final c:La4/x;

.field public final d:Li4/b;

.field public final e:Ljava/lang/String;

.field public final f:Z

.field public final g:Ld4/i;

.field public final h:Ld4/i;

.field public final i:Ld4/s;

.field public j:Lc4/e;


# direct methods
.method public constructor <init>(La4/x;Li4/b;Lh4/i;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lc4/q;->a:Landroid/graphics/Matrix;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lc4/q;->b:Landroid/graphics/Path;

    iput-object p1, p0, Lc4/q;->c:La4/x;

    iput-object p2, p0, Lc4/q;->d:Li4/b;

    iget-object p1, p3, Lh4/i;->b:Ljava/lang/String;

    iput-object p1, p0, Lc4/q;->e:Ljava/lang/String;

    iget-boolean p1, p3, Lh4/i;->d:Z

    iput-boolean p1, p0, Lc4/q;->f:Z

    iget-object p1, p3, Lh4/i;->c:Lg4/b;

    invoke-virtual {p1}, Lg4/b;->o()Ld4/e;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Ld4/i;

    iput-object v0, p0, Lc4/q;->g:Ld4/i;

    invoke-virtual {p2, p1}, Li4/b;->g(Ld4/e;)V

    invoke-virtual {p1, p0}, Ld4/e;->a(Ld4/a;)V

    iget-object p1, p3, Lh4/i;->e:Lg4/e;

    check-cast p1, Lg4/b;

    invoke-virtual {p1}, Lg4/b;->o()Ld4/e;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Ld4/i;

    iput-object v0, p0, Lc4/q;->h:Ld4/i;

    invoke-virtual {p2, p1}, Li4/b;->g(Ld4/e;)V

    invoke-virtual {p1, p0}, Ld4/e;->a(Ld4/a;)V

    iget-object p1, p3, Lh4/i;->f:Ljava/lang/Object;

    check-cast p1, Lg4/d;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p3, Ld4/s;

    invoke-direct {p3, p1}, Ld4/s;-><init>(Lg4/d;)V

    iput-object p3, p0, Lc4/q;->i:Ld4/s;

    invoke-virtual {p3, p2}, Ld4/s;->a(Li4/b;)V

    invoke-virtual {p3, p0}, Ld4/s;->b(Ld4/a;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    iget-object p0, p0, Lc4/q;->c:La4/x;

    invoke-virtual {p0}, La4/x;->invalidateSelf()V

    return-void
.end method

.method public final b()Landroid/graphics/Path;
    .locals 7

    iget-object v0, p0, Lc4/q;->j:Lc4/e;

    invoke-virtual {v0}, Lc4/e;->b()Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, p0, Lc4/q;->b:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    iget-object v2, p0, Lc4/q;->g:Ld4/i;

    invoke-virtual {v2}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    iget-object v3, p0, Lc4/q;->h:Ld4/i;

    invoke-virtual {v3}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    float-to-int v2, v2

    :goto_0
    add-int/lit8 v2, v2, -0x1

    if-ltz v2, :cond_0

    iget-object v4, p0, Lc4/q;->a:Landroid/graphics/Matrix;

    int-to-float v5, v2

    add-float/2addr v5, v3

    iget-object v6, p0, Lc4/q;->i:Ld4/s;

    invoke-virtual {v6, v5}, Ld4/s;->e(F)Landroid/graphics/Matrix;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    invoke-virtual {v1, v0, v4}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;Landroid/graphics/Matrix;)V

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public final c(Ljava/util/List;Ljava/util/List;)V
    .locals 0

    iget-object p0, p0, Lc4/q;->j:Lc4/e;

    invoke-virtual {p0, p1, p2}, Lc4/e;->c(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method public final d(Lf4/e;ILjava/util/ArrayList;Lf4/e;)V
    .locals 0

    invoke-static {p1, p2, p3, p4, p0}, Lm4/e;->d(Lf4/e;ILjava/util/ArrayList;Lf4/e;Lc4/l;)V

    return-void
.end method

.method public final e(Lfe/g;Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lc4/q;->i:Ld4/s;

    invoke-virtual {v0, p1, p2}, Ld4/s;->c(Lfe/g;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, La4/a0;->u:Ljava/lang/Float;

    if-ne p2, v0, :cond_1

    iget-object p0, p0, Lc4/q;->g:Ld4/i;

    invoke-virtual {p0, p1}, Ld4/e;->k(Lfe/g;)V

    goto :goto_0

    :cond_1
    sget-object v0, La4/a0;->v:Ljava/lang/Float;

    if-ne p2, v0, :cond_2

    iget-object p0, p0, Lc4/q;->h:Ld4/i;

    invoke-virtual {p0, p1}, Ld4/e;->k(Lfe/g;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final f(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V
    .locals 0

    iget-object p0, p0, Lc4/q;->j:Lc4/e;

    invoke-virtual {p0, p1, p2, p3}, Lc4/e;->f(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V

    return-void
.end method

.method public final g(Ljava/util/ListIterator;)V
    .locals 8

    iget-object v0, p0, Lc4/q;->j:Lc4/e;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    :goto_1
    invoke-interface {p1}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc4/d;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {p1}, Ljava/util/ListIterator;->remove()V

    goto :goto_1

    :cond_2
    invoke-static {v6}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    new-instance p1, Lc4/e;

    iget-object v2, p0, Lc4/q;->c:La4/x;

    iget-object v3, p0, Lc4/q;->d:Li4/b;

    const-string v4, "Repeater"

    iget-boolean v5, p0, Lc4/q;->f:Z

    const/4 v7, 0x0

    move-object v1, p1

    invoke-direct/range {v1 .. v7}, Lc4/e;-><init>(La4/x;Li4/b;Ljava/lang/String;ZLjava/util/ArrayList;Lg4/d;)V

    iput-object p1, p0, Lc4/q;->j:Lc4/e;

    return-void
.end method

.method public final getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lc4/q;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final h(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V
    .locals 10

    iget-object v0, p0, Lc4/q;->g:Ld4/i;

    invoke-virtual {v0}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iget-object v1, p0, Lc4/q;->h:Ld4/i;

    invoke-virtual {v1}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    iget-object v2, p0, Lc4/q;->i:Ld4/s;

    iget-object v3, v2, Ld4/s;->m:Ld4/e;

    invoke-virtual {v3}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    iget-object v5, v2, Ld4/s;->n:Ld4/e;

    invoke-virtual {v5}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    div-float/2addr v5, v4

    float-to-int v4, v0

    :goto_0
    add-int/lit8 v4, v4, -0x1

    if-ltz v4, :cond_0

    iget-object v6, p0, Lc4/q;->a:Landroid/graphics/Matrix;

    invoke-virtual {v6, p2}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    int-to-float v7, v4

    add-float v8, v7, v1

    invoke-virtual {v2, v8}, Ld4/s;->e(F)Landroid/graphics/Matrix;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    int-to-float v8, p3

    div-float/2addr v7, v0

    sget-object v9, Lm4/e;->a:Landroid/graphics/PointF;

    sub-float v9, v5, v3

    mul-float/2addr v9, v7

    add-float/2addr v9, v3

    mul-float/2addr v9, v8

    iget-object v7, p0, Lc4/q;->j:Lc4/e;

    float-to-int v8, v9

    invoke-virtual {v7, p1, v6, v8}, Lc4/e;->h(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

    goto :goto_0

    :cond_0
    return-void
.end method
