.class public final Ld4/j;
.super Ld4/l;
.source "SourceFile"


# instance fields
.field public final synthetic i:I

.field public final j:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/util/List;I)V
    .locals 1

    iput p2, p0, Ld4/j;->i:I

    const/4 v0, 0x1

    if-eq p2, v0, :cond_2

    const/4 v0, 0x2

    if-eq p2, v0, :cond_1

    invoke-direct {p0, p1}, Ld4/l;-><init>(Ljava/util/List;)V

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ln4/a;

    iget-object p1, p1, Ln4/a;->b:Ljava/lang/Object;

    check-cast p1, Lh4/c;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p1, Lh4/c;->b:[I

    array-length p2, p1

    :goto_0
    new-instance p1, Lh4/c;

    new-array v0, p2, [F

    new-array p2, p2, [I

    invoke-direct {p1, v0, p2}, Lh4/c;-><init>([F[I)V

    iput-object p1, p0, Ld4/j;->j:Ljava/lang/Object;

    return-void

    :cond_1
    invoke-direct {p0, p1}, Ld4/l;-><init>(Ljava/util/List;)V

    new-instance p1, Ln4/c;

    invoke-direct {p1}, Ln4/c;-><init>()V

    iput-object p1, p0, Ld4/j;->j:Ljava/lang/Object;

    return-void

    :cond_2
    invoke-direct {p0, p1}, Ld4/l;-><init>(Ljava/util/List;)V

    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Ld4/j;->j:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final g(Ln4/a;F)Ljava/lang/Object;
    .locals 11

    iget-object v0, p1, Ln4/a;->b:Ljava/lang/Object;

    iget v1, p0, Ld4/j;->i:I

    iget-object v2, p0, Ld4/j;->j:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-virtual {p0, p1, p2, p2, p2}, Ld4/j;->l(Ln4/a;FFF)Landroid/graphics/PointF;

    move-result-object p0

    return-object p0

    :pswitch_1
    check-cast v2, Lh4/c;

    check-cast v0, Lh4/c;

    iget-object p0, p1, Ln4/a;->c:Ljava/lang/Object;

    check-cast p0, Lh4/c;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, v0, Lh4/c;->b:[I

    array-length v1, p1

    iget-object v3, p0, Lh4/c;->b:[I

    array-length v4, v3

    if-ne v1, v4, :cond_1

    const/4 v1, 0x0

    :goto_0
    array-length v4, p1

    if-ge v1, v4, :cond_0

    iget-object v4, v0, Lh4/c;->a:[F

    aget v4, v4, v1

    iget-object v5, p0, Lh4/c;->a:[F

    aget v5, v5, v1

    sget-object v6, Lm4/e;->a:Landroid/graphics/PointF;

    invoke-static {v5, v4, p2, v4}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result v4

    iget-object v5, v2, Lh4/c;->a:[F

    aput v4, v5, v1

    aget v4, p1, v1

    aget v5, v3, v1

    invoke-static {p2, v4, v5}, Lk9/a;->y(FII)I

    move-result v4

    iget-object v5, v2, Lh4/c;->b:[I

    aput v4, v5, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v2

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Cannot interpolate between gradients. Lengths vary ("

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " vs "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p1, v3

    const-string v0, ")"

    invoke-static {p2, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->l(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :goto_1
    if-eqz v0, :cond_3

    iget-object v1, p1, Ln4/a;->c:Ljava/lang/Object;

    if-eqz v1, :cond_3

    check-cast v0, Ln4/c;

    check-cast v1, Ln4/c;

    iget-object v3, p0, Ld4/e;->e:Lfe/g;

    if-eqz v3, :cond_2

    iget v4, p1, Ln4/a;->g:F

    iget-object p1, p1, Ln4/a;->h:Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v5

    invoke-virtual {p0}, Ld4/e;->e()F

    move-result v9

    iget v10, p0, Ld4/e;->d:F

    move-object v6, v0

    move-object v7, v1

    move v8, p2

    invoke-virtual/range {v3 .. v10}, Lfe/g;->f(FFLjava/lang/Object;Ljava/lang/Object;FFF)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ln4/c;

    if-eqz p0, :cond_2

    goto :goto_2

    :cond_2
    move-object p0, v2

    check-cast p0, Ln4/c;

    iget p1, v0, Ln4/c;->a:F

    iget v2, v1, Ln4/c;->a:F

    sget-object v3, Lm4/e;->a:Landroid/graphics/PointF;

    invoke-static {v2, p1, p2, p1}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result p1

    iget v0, v0, Ln4/c;->b:F

    iget v1, v1, Ln4/c;->b:F

    invoke-static {v1, v0, p2, v0}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result p2

    iput p1, p0, Ln4/c;->a:F

    iput p2, p0, Ln4/c;->b:F

    :goto_2
    return-object p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Missing values for keyframe."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic h(Ln4/a;FFF)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Ld4/j;->i:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1, p2, p3, p4}, Ld4/e;->h(Ln4/a;FFF)Ljava/lang/Object;

    const/4 p0, 0x0

    throw p0

    :pswitch_0
    invoke-virtual {p0, p1, p2, p3, p4}, Ld4/j;->l(Ln4/a;FFF)Landroid/graphics/PointF;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public final l(Ln4/a;FFF)Landroid/graphics/PointF;
    .locals 10

    iget-object v0, p1, Ln4/a;->b:Ljava/lang/Object;

    if-eqz v0, :cond_1

    iget-object v1, p1, Ln4/a;->c:Ljava/lang/Object;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/graphics/PointF;

    check-cast v1, Landroid/graphics/PointF;

    iget-object v2, p0, Ld4/e;->e:Lfe/g;

    if-eqz v2, :cond_0

    iget v3, p1, Ln4/a;->g:F

    iget-object p1, p1, Ln4/a;->h:Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-virtual {p0}, Ld4/e;->e()F

    move-result v8

    iget v9, p0, Ld4/e;->d:F

    move-object v5, v0

    move-object v6, v1

    move v7, p2

    invoke-virtual/range {v2 .. v9}, Lfe/g;->f(FFLjava/lang/Object;Ljava/lang/Object;FFF)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/PointF;

    if-eqz p1, :cond_0

    return-object p1

    :cond_0
    iget-object p0, p0, Ld4/j;->j:Ljava/lang/Object;

    check-cast p0, Landroid/graphics/PointF;

    iget p1, v0, Landroid/graphics/PointF;->x:F

    iget p2, v1, Landroid/graphics/PointF;->x:F

    invoke-static {p2, p1, p3, p1}, Lcom/honeyspace/ui/common/parser/a;->c(FFFF)F

    move-result p1

    iget p2, v0, Landroid/graphics/PointF;->y:F

    iget p3, v1, Landroid/graphics/PointF;->y:F

    sub-float/2addr p3, p2

    mul-float/2addr p3, p4

    add-float/2addr p3, p2

    invoke-virtual {p0, p1, p3}, Landroid/graphics/PointF;->set(FF)V

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Missing values for keyframe."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
