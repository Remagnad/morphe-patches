.class public final Lc4/t;
.super Lc4/b;
.source "SourceFile"


# instance fields
.field public final r:Li4/b;

.field public final s:Ljava/lang/String;

.field public final t:Z

.field public final u:Ld4/e;

.field public v:Ld4/t;


# direct methods
.method public constructor <init>(La4/x;Li4/b;Lh4/o;)V
    .locals 13

    move-object v10, p0

    move-object v11, p2

    move-object/from16 v12, p3

    iget v0, v12, Lh4/o;->g:I

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    add-int/lit8 v0, v0, -0x1

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    if-eq v0, v2, :cond_0

    sget-object v0, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    goto :goto_0

    :cond_0
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    goto :goto_0

    :cond_1
    sget-object v0, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    :goto_0
    move-object v3, v0

    iget v0, v12, Lh4/o;->h:I

    if-eqz v0, :cond_5

    add-int/lit8 v0, v0, -0x1

    if-eqz v0, :cond_4

    if-eq v0, v2, :cond_3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    move-object v4, v1

    goto :goto_2

    :cond_2
    sget-object v0, Landroid/graphics/Paint$Join;->BEVEL:Landroid/graphics/Paint$Join;

    goto :goto_1

    :cond_3
    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    goto :goto_1

    :cond_4
    sget-object v0, Landroid/graphics/Paint$Join;->MITER:Landroid/graphics/Paint$Join;

    :goto_1
    move-object v4, v0

    :goto_2
    iget v5, v12, Lh4/o;->i:F

    iget-object v6, v12, Lh4/o;->e:Lg4/a;

    iget-object v7, v12, Lh4/o;->f:Lg4/b;

    iget-object v8, v12, Lh4/o;->c:Ljava/util/List;

    iget-object v9, v12, Lh4/o;->b:Lg4/b;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v9}, Lc4/b;-><init>(La4/x;Li4/b;Landroid/graphics/Paint$Cap;Landroid/graphics/Paint$Join;FLg4/a;Lg4/b;Ljava/util/List;Lg4/b;)V

    iput-object v11, v10, Lc4/t;->r:Li4/b;

    iget-object v0, v12, Lh4/o;->a:Ljava/lang/String;

    iput-object v0, v10, Lc4/t;->s:Ljava/lang/String;

    iget-boolean v0, v12, Lh4/o;->j:Z

    iput-boolean v0, v10, Lc4/t;->t:Z

    iget-object v0, v12, Lh4/o;->d:Lg4/a;

    invoke-virtual {v0}, Lg4/a;->o()Ld4/e;

    move-result-object v0

    iput-object v0, v10, Lc4/t;->u:Ld4/e;

    invoke-virtual {v0, p0}, Ld4/e;->a(Ld4/a;)V

    invoke-virtual {p2, v0}, Li4/b;->g(Ld4/e;)V

    return-void

    :cond_5
    throw v1

    :cond_6
    throw v1
.end method


# virtual methods
.method public final e(Lfe/g;Ljava/lang/Object;)V
    .locals 3

    invoke-super {p0, p1, p2}, Lc4/b;->e(Lfe/g;Ljava/lang/Object;)V

    sget-object v0, La4/a0;->b:Ljava/lang/Integer;

    iget-object v1, p0, Lc4/t;->u:Ld4/e;

    if-ne p2, v0, :cond_0

    invoke-virtual {v1, p1}, Ld4/e;->k(Lfe/g;)V

    goto :goto_0

    :cond_0
    sget-object v0, La4/a0;->K:Landroid/graphics/ColorFilter;

    if-ne p2, v0, :cond_3

    iget-object p2, p0, Lc4/t;->v:Ld4/t;

    iget-object v0, p0, Lc4/t;->r:Li4/b;

    if-eqz p2, :cond_1

    invoke-virtual {v0, p2}, Li4/b;->p(Ld4/e;)V

    :cond_1
    const/4 p2, 0x0

    if-nez p1, :cond_2

    iput-object p2, p0, Lc4/t;->v:Ld4/t;

    goto :goto_0

    :cond_2
    new-instance v2, Ld4/t;

    invoke-direct {v2, p1, p2}, Ld4/t;-><init>(Lfe/g;Ljava/lang/Object;)V

    iput-object v2, p0, Lc4/t;->v:Ld4/t;

    invoke-virtual {v2, p0}, Ld4/e;->a(Ld4/a;)V

    invoke-virtual {v0, v1}, Li4/b;->g(Ld4/e;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public final getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lc4/t;->s:Ljava/lang/String;

    return-object p0
.end method

.method public final h(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V
    .locals 3

    iget-boolean v0, p0, Lc4/t;->t:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc4/t;->u:Ld4/e;

    check-cast v0, Ld4/f;

    invoke-virtual {v0}, Ld4/e;->b()Ln4/a;

    move-result-object v1

    invoke-virtual {v0}, Ld4/e;->d()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Ld4/f;->l(Ln4/a;F)I

    move-result v0

    iget-object v1, p0, Lc4/b;->i:Lb4/a;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lc4/t;->v:Ld4/t;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ld4/t;->f()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/ColorFilter;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    :cond_1
    invoke-super {p0, p1, p2, p3}, Lc4/b;->h(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V

    return-void
.end method
