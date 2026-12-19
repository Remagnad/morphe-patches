.class public final Li4/j;
.super Li4/b;
.source "SourceFile"


# instance fields
.field public final C:Ljava/lang/StringBuilder;

.field public final D:Landroid/graphics/RectF;

.field public final E:Landroid/graphics/Matrix;

.field public final F:Li4/i;

.field public final G:Li4/i;

.field public final H:Ljava/util/HashMap;

.field public final I:Landroidx/collection/d;

.field public final J:Ld4/r;

.field public final K:La4/x;

.field public final L:La4/j;

.field public final M:Ld4/e;

.field public N:Ld4/t;

.field public final O:Ld4/e;

.field public P:Ld4/t;

.field public final Q:Ld4/i;

.field public R:Ld4/t;

.field public final S:Ld4/i;

.field public T:Ld4/t;

.field public U:Ld4/t;

.field public V:Ld4/t;


# direct methods
.method public constructor <init>(La4/x;Li4/f;)V
    .locals 2

    invoke-direct {p0, p1, p2}, Li4/b;-><init>(La4/x;Li4/f;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Li4/j;->C:Ljava/lang/StringBuilder;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Li4/j;->D:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Li4/j;->E:Landroid/graphics/Matrix;

    new-instance v0, Li4/i;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Li4/i;-><init>(I)V

    iput-object v0, p0, Li4/j;->F:Li4/i;

    new-instance v0, Li4/i;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Li4/i;-><init>(I)V

    iput-object v0, p0, Li4/j;->G:Li4/i;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Li4/j;->H:Ljava/util/HashMap;

    new-instance v0, Landroidx/collection/d;

    invoke-direct {v0}, Landroidx/collection/d;-><init>()V

    iput-object v0, p0, Li4/j;->I:Landroidx/collection/d;

    iput-object p1, p0, Li4/j;->K:La4/x;

    iget-object p1, p2, Li4/f;->b:La4/j;

    iput-object p1, p0, Li4/j;->L:La4/j;

    new-instance p1, Ld4/r;

    iget-object v0, p2, Li4/f;->q:Lg4/a;

    iget-object v0, v0, Lw0/h;->h:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-direct {p1, v0}, Ld4/r;-><init>(Ljava/util/List;)V

    iput-object p1, p0, Li4/j;->J:Ld4/r;

    invoke-virtual {p1, p0}, Ld4/e;->a(Ld4/a;)V

    invoke-virtual {p0, p1}, Li4/b;->g(Ld4/e;)V

    iget-object p1, p2, Li4/f;->r:Lw8/h0;

    if-eqz p1, :cond_0

    iget-object p2, p1, Lw8/h0;->a:Ljava/lang/Object;

    check-cast p2, Lg4/a;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lg4/a;->o()Ld4/e;

    move-result-object p2

    iput-object p2, p0, Li4/j;->M:Ld4/e;

    invoke-virtual {p2, p0}, Ld4/e;->a(Ld4/a;)V

    invoke-virtual {p0, p2}, Li4/b;->g(Ld4/e;)V

    :cond_0
    if-eqz p1, :cond_1

    iget-object p2, p1, Lw8/h0;->b:Ljava/lang/Object;

    check-cast p2, Lg4/a;

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lg4/a;->o()Ld4/e;

    move-result-object p2

    iput-object p2, p0, Li4/j;->O:Ld4/e;

    invoke-virtual {p2, p0}, Ld4/e;->a(Ld4/a;)V

    invoke-virtual {p0, p2}, Li4/b;->g(Ld4/e;)V

    :cond_1
    if-eqz p1, :cond_2

    iget-object p2, p1, Lw8/h0;->c:Ljava/lang/Object;

    check-cast p2, Lg4/b;

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Lg4/b;->o()Ld4/e;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Ld4/i;

    iput-object v0, p0, Li4/j;->Q:Ld4/i;

    invoke-virtual {p2, p0}, Ld4/e;->a(Ld4/a;)V

    invoke-virtual {p0, p2}, Li4/b;->g(Ld4/e;)V

    :cond_2
    if-eqz p1, :cond_3

    iget-object p1, p1, Lw8/h0;->d:Ljava/lang/Object;

    check-cast p1, Lg4/b;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lg4/b;->o()Ld4/e;

    move-result-object p1

    move-object p2, p1

    check-cast p2, Ld4/i;

    iput-object p2, p0, Li4/j;->S:Ld4/i;

    invoke-virtual {p1, p0}, Ld4/e;->a(Ld4/a;)V

    invoke-virtual {p0, p1}, Li4/b;->g(Ld4/e;)V

    :cond_3
    return-void
.end method

.method public static t(Ljava/lang/String;Li4/i;Landroid/graphics/Canvas;)V
    .locals 8

    invoke-virtual {p1}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Paint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object v0

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    if-ne v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v3, 0x0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p2

    move-object v2, p0

    move-object v7, p1

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public static u(Landroid/graphics/Path;Li4/i;Landroid/graphics/Canvas;)V
    .locals 2

    invoke-virtual {p1}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Paint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object v0

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    if-ne v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p2, p0, p1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method public final e(Lfe/g;Ljava/lang/Object;)V
    .locals 2

    invoke-super {p0, p1, p2}, Li4/b;->e(Lfe/g;Ljava/lang/Object;)V

    sget-object v0, La4/a0;->a:Ljava/lang/Integer;

    const/4 v1, 0x0

    if-ne p2, v0, :cond_2

    iget-object p2, p0, Li4/j;->N:Ld4/t;

    if-eqz p2, :cond_0

    invoke-virtual {p0, p2}, Li4/b;->p(Ld4/e;)V

    :cond_0
    if-nez p1, :cond_1

    iput-object v1, p0, Li4/j;->N:Ld4/t;

    goto/16 :goto_0

    :cond_1
    new-instance p2, Ld4/t;

    invoke-direct {p2, p1, v1}, Ld4/t;-><init>(Lfe/g;Ljava/lang/Object;)V

    iput-object p2, p0, Li4/j;->N:Ld4/t;

    invoke-virtual {p2, p0}, Ld4/e;->a(Ld4/a;)V

    iget-object p1, p0, Li4/j;->N:Ld4/t;

    invoke-virtual {p0, p1}, Li4/b;->g(Ld4/e;)V

    goto/16 :goto_0

    :cond_2
    sget-object v0, La4/a0;->b:Ljava/lang/Integer;

    if-ne p2, v0, :cond_5

    iget-object p2, p0, Li4/j;->P:Ld4/t;

    if-eqz p2, :cond_3

    invoke-virtual {p0, p2}, Li4/b;->p(Ld4/e;)V

    :cond_3
    if-nez p1, :cond_4

    iput-object v1, p0, Li4/j;->P:Ld4/t;

    goto/16 :goto_0

    :cond_4
    new-instance p2, Ld4/t;

    invoke-direct {p2, p1, v1}, Ld4/t;-><init>(Lfe/g;Ljava/lang/Object;)V

    iput-object p2, p0, Li4/j;->P:Ld4/t;

    invoke-virtual {p2, p0}, Ld4/e;->a(Ld4/a;)V

    iget-object p1, p0, Li4/j;->P:Ld4/t;

    invoke-virtual {p0, p1}, Li4/b;->g(Ld4/e;)V

    goto/16 :goto_0

    :cond_5
    sget-object v0, La4/a0;->s:Ljava/lang/Float;

    if-ne p2, v0, :cond_8

    iget-object p2, p0, Li4/j;->R:Ld4/t;

    if-eqz p2, :cond_6

    invoke-virtual {p0, p2}, Li4/b;->p(Ld4/e;)V

    :cond_6
    if-nez p1, :cond_7

    iput-object v1, p0, Li4/j;->R:Ld4/t;

    goto/16 :goto_0

    :cond_7
    new-instance p2, Ld4/t;

    invoke-direct {p2, p1, v1}, Ld4/t;-><init>(Lfe/g;Ljava/lang/Object;)V

    iput-object p2, p0, Li4/j;->R:Ld4/t;

    invoke-virtual {p2, p0}, Ld4/e;->a(Ld4/a;)V

    iget-object p1, p0, Li4/j;->R:Ld4/t;

    invoke-virtual {p0, p1}, Li4/b;->g(Ld4/e;)V

    goto/16 :goto_0

    :cond_8
    sget-object v0, La4/a0;->t:Ljava/lang/Float;

    if-ne p2, v0, :cond_b

    iget-object p2, p0, Li4/j;->T:Ld4/t;

    if-eqz p2, :cond_9

    invoke-virtual {p0, p2}, Li4/b;->p(Ld4/e;)V

    :cond_9
    if-nez p1, :cond_a

    iput-object v1, p0, Li4/j;->T:Ld4/t;

    goto :goto_0

    :cond_a
    new-instance p2, Ld4/t;

    invoke-direct {p2, p1, v1}, Ld4/t;-><init>(Lfe/g;Ljava/lang/Object;)V

    iput-object p2, p0, Li4/j;->T:Ld4/t;

    invoke-virtual {p2, p0}, Ld4/e;->a(Ld4/a;)V

    iget-object p1, p0, Li4/j;->T:Ld4/t;

    invoke-virtual {p0, p1}, Li4/b;->g(Ld4/e;)V

    goto :goto_0

    :cond_b
    sget-object v0, La4/a0;->F:Ljava/lang/Float;

    if-ne p2, v0, :cond_e

    iget-object p2, p0, Li4/j;->U:Ld4/t;

    if-eqz p2, :cond_c

    invoke-virtual {p0, p2}, Li4/b;->p(Ld4/e;)V

    :cond_c
    if-nez p1, :cond_d

    iput-object v1, p0, Li4/j;->U:Ld4/t;

    goto :goto_0

    :cond_d
    new-instance p2, Ld4/t;

    invoke-direct {p2, p1, v1}, Ld4/t;-><init>(Lfe/g;Ljava/lang/Object;)V

    iput-object p2, p0, Li4/j;->U:Ld4/t;

    invoke-virtual {p2, p0}, Ld4/e;->a(Ld4/a;)V

    iget-object p1, p0, Li4/j;->U:Ld4/t;

    invoke-virtual {p0, p1}, Li4/b;->g(Ld4/e;)V

    goto :goto_0

    :cond_e
    sget-object v0, La4/a0;->M:Landroid/graphics/Typeface;

    if-ne p2, v0, :cond_11

    iget-object p2, p0, Li4/j;->V:Ld4/t;

    if-eqz p2, :cond_f

    invoke-virtual {p0, p2}, Li4/b;->p(Ld4/e;)V

    :cond_f
    if-nez p1, :cond_10

    iput-object v1, p0, Li4/j;->V:Ld4/t;

    goto :goto_0

    :cond_10
    new-instance p2, Ld4/t;

    invoke-direct {p2, p1, v1}, Ld4/t;-><init>(Lfe/g;Ljava/lang/Object;)V

    iput-object p2, p0, Li4/j;->V:Ld4/t;

    invoke-virtual {p2, p0}, Ld4/e;->a(Ld4/a;)V

    iget-object p1, p0, Li4/j;->V:Ld4/t;

    invoke-virtual {p0, p1}, Li4/b;->g(Ld4/e;)V

    goto :goto_0

    :cond_11
    sget-object v0, La4/a0;->O:Ljava/lang/String;

    if-ne p2, v0, :cond_12

    iget-object p0, p0, Li4/j;->J:Ld4/r;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Ln4/b;

    invoke-direct {p2}, Ln4/b;-><init>()V

    new-instance v0, Lf4/b;

    invoke-direct {v0}, Lf4/b;-><init>()V

    new-instance v1, Ld4/q;

    invoke-direct {v1, p2, p1, v0}, Ld4/q;-><init>(Ln4/b;Lfe/g;Lf4/b;)V

    invoke-virtual {p0, v1}, Ld4/e;->k(Lfe/g;)V

    :cond_12
    :goto_0
    return-void
.end method

.method public final f(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Li4/b;->f(Landroid/graphics/RectF;Landroid/graphics/Matrix;Z)V

    iget-object p0, p0, Li4/j;->L:La4/j;

    iget-object p2, p0, La4/j;->j:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result p2

    int-to-float p2, p2

    iget-object p0, p0, La4/j;->j:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    int-to-float p0, p0

    const/4 p3, 0x0

    invoke-virtual {p1, p3, p3, p2, p0}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method public final k(Landroid/graphics/Canvas;Landroid/graphics/Matrix;I)V
    .locals 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget-object v2, v0, Li4/j;->K:La4/x;

    iget-object v3, v2, La4/x;->e:La4/j;

    iget-object v3, v3, La4/j;->g:Landroidx/collection/l;

    invoke-virtual {v3}, Landroidx/collection/l;->d()I

    move-result v3

    if-lez v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-nez v3, :cond_1

    invoke-virtual/range {p1 .. p2}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    :cond_1
    iget-object v3, v0, Li4/j;->J:Ld4/r;

    invoke-virtual {v3}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf4/b;

    iget-object v6, v0, Li4/j;->L:La4/j;

    iget-object v7, v6, La4/j;->e:Ljava/util/Map;

    iget-object v8, v3, Lf4/b;->b:Ljava/lang/String;

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lf4/c;

    if-nez v7, :cond_2

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void

    :cond_2
    iget-object v8, v0, Li4/j;->N:Ld4/t;

    iget-object v9, v0, Li4/j;->F:Li4/i;

    if-eqz v8, :cond_3

    invoke-virtual {v8}, Ld4/t;->f()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_1

    :cond_3
    iget-object v8, v0, Li4/j;->M:Ld4/e;

    if-eqz v8, :cond_4

    invoke-virtual {v8}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_1

    :cond_4
    iget v8, v3, Lf4/b;->h:I

    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setColor(I)V

    :goto_1
    iget-object v8, v0, Li4/j;->P:Ld4/t;

    iget-object v10, v0, Li4/j;->G:Li4/i;

    if-eqz v8, :cond_5

    invoke-virtual {v8}, Ld4/t;->f()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_2

    :cond_5
    iget-object v8, v0, Li4/j;->O:Ld4/e;

    if-eqz v8, :cond_6

    invoke-virtual {v8}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_2

    :cond_6
    iget v8, v3, Lf4/b;->i:I

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setColor(I)V

    :goto_2
    iget-object v8, v0, Li4/b;->w:Ld4/s;

    iget-object v8, v8, Ld4/s;->j:Ld4/e;

    const/16 v11, 0x64

    if-nez v8, :cond_7

    move v8, v11

    goto :goto_3

    :cond_7
    invoke-virtual {v8}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    :goto_3
    mul-int/lit16 v8, v8, 0xff

    div-int/2addr v8, v11

    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v8, v0, Li4/j;->R:Ld4/t;

    if-eqz v8, :cond_8

    invoke-virtual {v8}, Ld4/t;->f()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Float;

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v8

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    goto :goto_4

    :cond_8
    iget-object v8, v0, Li4/j;->Q:Ld4/i;

    if-eqz v8, :cond_9

    invoke-virtual {v8}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Float;

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v8

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    goto :goto_4

    :cond_9
    invoke-static/range {p2 .. p2}, Lm4/g;->d(Landroid/graphics/Matrix;)F

    move-result v8

    iget v11, v3, Lf4/b;->j:F

    invoke-static {}, Lm4/g;->c()F

    move-result v12

    mul-float/2addr v12, v11

    mul-float/2addr v12, v8

    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    :goto_4
    iget-object v8, v2, La4/x;->e:La4/j;

    iget-object v8, v8, La4/j;->g:Landroidx/collection/l;

    invoke-virtual {v8}, Landroidx/collection/l;->d()I

    move-result v8

    if-lez v8, :cond_a

    const/4 v8, 0x1

    goto :goto_5

    :cond_a
    const/4 v8, 0x0

    :goto_5
    const-string v12, "\n"

    const-string v13, "\r"

    const-string v14, "\r\n"

    const/high16 v16, 0x40000000    # 2.0f

    const/high16 v17, 0x42c80000    # 100.0f

    iget-object v11, v0, Li4/j;->S:Ld4/i;

    iget-object v15, v7, Lf4/c;->b:Ljava/lang/String;

    iget-object v7, v7, Lf4/c;->a:Ljava/lang/String;

    if-eqz v8, :cond_19

    iget-object v8, v0, Li4/j;->U:Ld4/t;

    if-eqz v8, :cond_b

    invoke-virtual {v8}, Ld4/t;->f()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Float;

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v8

    goto :goto_6

    :cond_b
    iget v8, v3, Lf4/b;->c:F

    :goto_6
    div-float v8, v8, v17

    invoke-static/range {p2 .. p2}, Lm4/g;->d(Landroid/graphics/Matrix;)F

    move-result v4

    iget-object v5, v3, Lf4/b;->a:Ljava/lang/String;

    move-object/from16 v18, v11

    iget v11, v3, Lf4/b;->f:F

    invoke-static {}, Lm4/g;->c()F

    move-result v17

    mul-float v17, v17, v11

    invoke-virtual {v5, v14, v13}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v12, v13}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v11

    const/4 v12, 0x0

    :goto_7
    if-ge v12, v11, :cond_36

    invoke-interface {v5, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    move-object/from16 v19, v5

    move-object/from16 v20, v10

    const/4 v5, 0x0

    const/4 v14, 0x0

    :goto_8
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v14, v10, :cond_d

    invoke-virtual {v13, v14}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10, v7, v15}, Lf4/d;->a(CLjava/lang/String;Ljava/lang/String;)I

    move-result v10

    move-object/from16 v21, v9

    iget-object v9, v6, La4/j;->g:Landroidx/collection/l;

    move-object/from16 v22, v2

    const/4 v2, 0x0

    invoke-virtual {v9, v10, v2}, Landroidx/collection/l;->b(ILjava/lang/Integer;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lf4/d;

    move-object v2, v6

    if-nez v9, :cond_c

    move/from16 v24, v8

    move v10, v12

    move-object/from16 v23, v13

    goto :goto_9

    :cond_c
    float-to-double v5, v5

    move v10, v12

    move-object/from16 v23, v13

    float-to-double v12, v8

    move/from16 v24, v8

    iget-wide v8, v9, Lf4/d;->c:D

    mul-double/2addr v8, v12

    invoke-static {}, Lm4/g;->c()F

    move-result v12

    float-to-double v12, v12

    mul-double/2addr v8, v12

    float-to-double v12, v4

    mul-double/2addr v8, v12

    add-double/2addr v8, v5

    double-to-float v5, v8

    :goto_9
    add-int/lit8 v14, v14, 0x1

    move-object v6, v2

    move v12, v10

    move-object/from16 v9, v21

    move-object/from16 v2, v22

    move-object/from16 v13, v23

    move/from16 v8, v24

    goto :goto_8

    :cond_d
    move-object/from16 v22, v2

    move-object v2, v6

    move/from16 v24, v8

    move-object/from16 v21, v9

    move v10, v12

    move-object/from16 v23, v13

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget v6, v3, Lf4/b;->d:I

    if-eqz v6, :cond_18

    add-int/lit8 v6, v6, -0x1

    const/4 v8, 0x1

    if-eq v6, v8, :cond_f

    const/4 v8, 0x2

    if-eq v6, v8, :cond_e

    goto :goto_a

    :cond_e
    neg-float v5, v5

    div-float v5, v5, v16

    const/4 v6, 0x0

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_a

    :cond_f
    const/4 v6, 0x0

    neg-float v5, v5

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Canvas;->translate(FF)V

    :goto_a
    add-int/lit8 v5, v11, -0x1

    int-to-float v5, v5

    mul-float v5, v5, v17

    div-float v5, v5, v16

    int-to-float v6, v10

    mul-float v6, v6, v17

    sub-float/2addr v6, v5

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 v5, 0x0

    :goto_b
    invoke-virtual/range {v23 .. v23}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_17

    move-object/from16 v13, v23

    invoke-virtual {v13, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6, v7, v15}, Lf4/d;->a(CLjava/lang/String;Ljava/lang/String;)I

    move-result v6

    iget-object v8, v2, La4/j;->g:Landroidx/collection/l;

    const/4 v9, 0x0

    invoke-virtual {v8, v6, v9}, Landroidx/collection/l;->b(ILjava/lang/Integer;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lf4/d;

    if-nez v6, :cond_10

    move-object/from16 v23, v2

    move/from16 v25, v11

    move-object/from16 v26, v13

    move-object/from16 v11, v21

    move-object/from16 v12, v22

    move/from16 v8, v24

    goto/16 :goto_11

    :cond_10
    iget-object v8, v0, Li4/j;->H:Ljava/util/HashMap;

    invoke-virtual {v8, v6}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_11

    invoke-virtual {v8, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    move-object/from16 v23, v2

    move/from16 v25, v11

    move-object/from16 v12, v22

    goto :goto_d

    :cond_11
    iget-object v9, v6, Lf4/d;->a:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v12

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14, v12}, Ljava/util/ArrayList;-><init>(I)V

    move-object/from16 v23, v2

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v12, :cond_12

    invoke-interface {v9, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v25

    move-object/from16 v26, v9

    move-object/from16 v9, v25

    check-cast v9, Lh4/m;

    move/from16 v25, v11

    new-instance v11, Lc4/e;

    move/from16 v27, v12

    move-object/from16 v12, v22

    invoke-direct {v11, v12, v0, v9}, Lc4/e;-><init>(La4/x;Li4/b;Lh4/m;)V

    invoke-virtual {v14, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    move/from16 v11, v25

    move-object/from16 v9, v26

    move/from16 v12, v27

    goto :goto_c

    :cond_12
    move/from16 v25, v11

    move-object/from16 v12, v22

    invoke-virtual {v8, v6, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v8, v14

    :goto_d
    const/4 v2, 0x0

    :goto_e
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    if-ge v2, v9, :cond_14

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lc4/e;

    invoke-virtual {v9}, Lc4/e;->b()Landroid/graphics/Path;

    move-result-object v9

    iget-object v11, v0, Li4/j;->D:Landroid/graphics/RectF;

    const/4 v14, 0x0

    invoke-virtual {v9, v11, v14}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    iget-object v11, v0, Li4/j;->E:Landroid/graphics/Matrix;

    move-object/from16 v14, p2

    invoke-virtual {v11, v14}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    move-object/from16 v22, v8

    iget v8, v3, Lf4/b;->g:F

    neg-float v8, v8

    invoke-static {}, Lm4/g;->c()F

    move-result v26

    mul-float v8, v8, v26

    move-object/from16 v26, v13

    const/4 v13, 0x0

    invoke-virtual {v11, v13, v8}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    move/from16 v8, v24

    invoke-virtual {v11, v8, v8}, Landroid/graphics/Matrix;->preScale(FF)Z

    invoke-virtual {v9, v11}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    iget-boolean v11, v3, Lf4/b;->k:Z

    if-eqz v11, :cond_13

    move-object/from16 v11, v21

    invoke-static {v9, v11, v1}, Li4/j;->u(Landroid/graphics/Path;Li4/i;Landroid/graphics/Canvas;)V

    move-object/from16 v13, v20

    invoke-static {v9, v13, v1}, Li4/j;->u(Landroid/graphics/Path;Li4/i;Landroid/graphics/Canvas;)V

    goto :goto_f

    :cond_13
    move-object/from16 v13, v20

    move-object/from16 v11, v21

    invoke-static {v9, v13, v1}, Li4/j;->u(Landroid/graphics/Path;Li4/i;Landroid/graphics/Canvas;)V

    invoke-static {v9, v11, v1}, Li4/j;->u(Landroid/graphics/Path;Li4/i;Landroid/graphics/Canvas;)V

    :goto_f
    add-int/lit8 v2, v2, 0x1

    move/from16 v24, v8

    move-object/from16 v21, v11

    move-object/from16 v20, v13

    move-object/from16 v8, v22

    move-object/from16 v13, v26

    goto :goto_e

    :cond_14
    move-object/from16 v26, v13

    move-object/from16 v11, v21

    move/from16 v8, v24

    iget-wide v13, v6, Lf4/d;->c:D

    double-to-float v2, v13

    mul-float/2addr v2, v8

    invoke-static {}, Lm4/g;->c()F

    move-result v6

    mul-float/2addr v6, v2

    mul-float/2addr v6, v4

    iget v2, v3, Lf4/b;->e:I

    int-to-float v2, v2

    const/high16 v9, 0x41200000    # 10.0f

    div-float/2addr v2, v9

    iget-object v9, v0, Li4/j;->T:Ld4/t;

    if-eqz v9, :cond_15

    invoke-virtual {v9}, Ld4/t;->f()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Float;

    invoke-virtual {v9}, Ljava/lang/Float;->floatValue()F

    move-result v9

    goto :goto_10

    :cond_15
    if-eqz v18, :cond_16

    invoke-virtual/range {v18 .. v18}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Float;

    invoke-virtual {v9}, Ljava/lang/Float;->floatValue()F

    move-result v9

    :goto_10
    add-float/2addr v2, v9

    :cond_16
    mul-float/2addr v2, v4

    add-float/2addr v2, v6

    const/4 v6, 0x0

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Canvas;->translate(FF)V

    :goto_11
    add-int/lit8 v5, v5, 0x1

    move/from16 v24, v8

    move-object/from16 v21, v11

    move-object/from16 v22, v12

    move-object/from16 v2, v23

    move/from16 v11, v25

    move-object/from16 v23, v26

    goto/16 :goto_b

    :cond_17
    move-object/from16 v23, v2

    move/from16 v25, v11

    move-object/from16 v11, v21

    move-object/from16 v12, v22

    move/from16 v8, v24

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    add-int/lit8 v2, v10, 0x1

    move-object v9, v11

    move-object/from16 v5, v19

    move-object/from16 v10, v20

    move-object/from16 v6, v23

    move/from16 v11, v25

    move-object/from16 v28, v12

    move v12, v2

    move-object/from16 v2, v28

    goto/16 :goto_7

    :cond_18
    const/4 v2, 0x0

    throw v2

    :cond_19
    move-object v4, v10

    move-object/from16 v18, v11

    move-object v11, v9

    move-object/from16 v28, v12

    move-object v12, v2

    move-object/from16 v2, v28

    iget-object v5, v0, Li4/j;->V:Ld4/t;

    if-eqz v5, :cond_1a

    invoke-virtual {v5}, Ld4/t;->f()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Typeface;

    if-eqz v5, :cond_1a

    goto/16 :goto_17

    :cond_1a
    invoke-virtual {v12}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v5

    if-nez v5, :cond_1b

    const/4 v5, 0x0

    goto :goto_12

    :cond_1b
    iget-object v5, v12, La4/x;->o:Ly1/a;

    if-nez v5, :cond_1c

    new-instance v5, Ly1/a;

    invoke-virtual {v12}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v6

    invoke-direct {v5, v6}, Ly1/a;-><init>(Landroid/graphics/drawable/Drawable$Callback;)V

    iput-object v5, v12, La4/x;->o:Ly1/a;

    :cond_1c
    iget-object v5, v12, La4/x;->o:Ly1/a;

    :goto_12
    if-eqz v5, :cond_23

    iget-object v6, v5, Ly1/a;->a:Ljava/lang/Object;

    check-cast v6, Landroid/support/v4/media/n;

    iput-object v7, v6, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    iput-object v15, v6, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    iget-object v8, v5, Ly1/a;->b:Ljava/lang/Object;

    check-cast v8, Ljava/util/Map;

    invoke-interface {v8, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/graphics/Typeface;

    if-eqz v9, :cond_1d

    move-object v5, v9

    goto :goto_16

    :cond_1d
    iget-object v9, v5, Ly1/a;->c:Ljava/lang/Object;

    check-cast v9, Ljava/util/Map;

    invoke-interface {v9, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/graphics/Typeface;

    if-eqz v10, :cond_1e

    goto :goto_13

    :cond_1e
    iget-object v10, v5, Ly1/a;->e:Ljava/lang/Object;

    invoke-static {v10}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    iget-object v10, v5, Ly1/a;->e:Ljava/lang/Object;

    invoke-static {v10}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v12, "fonts/"

    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v5, Ly1/a;->f:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    iget-object v5, v5, Ly1/a;->d:Ljava/lang/Object;

    check-cast v5, Landroid/content/res/AssetManager;

    invoke-static {v5, v10}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-interface {v9, v7, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_13
    const-string v5, "Italic"

    invoke-virtual {v15, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    const-string v7, "Bold"

    invoke-virtual {v15, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v5, :cond_1f

    if-eqz v7, :cond_1f

    const/4 v5, 0x3

    goto :goto_14

    :cond_1f
    if-eqz v5, :cond_20

    const/4 v5, 0x2

    goto :goto_14

    :cond_20
    if-eqz v7, :cond_21

    const/4 v5, 0x1

    goto :goto_14

    :cond_21
    const/4 v5, 0x0

    :goto_14
    invoke-virtual {v10}, Landroid/graphics/Typeface;->getStyle()I

    move-result v7

    if-ne v7, v5, :cond_22

    move-object v5, v10

    goto :goto_15

    :cond_22
    invoke-static {v10, v5}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v5

    :goto_15
    invoke-interface {v8, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_16

    :cond_23
    const/4 v5, 0x0

    :goto_16
    if-eqz v5, :cond_24

    goto :goto_17

    :cond_24
    const/4 v5, 0x0

    :goto_17
    if-nez v5, :cond_25

    goto/16 :goto_25

    :cond_25
    iget-object v6, v3, Lf4/b;->a:Ljava/lang/String;

    invoke-virtual {v11, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v5, v0, Li4/j;->U:Ld4/t;

    if-eqz v5, :cond_26

    invoke-virtual {v5}, Ld4/t;->f()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    goto :goto_18

    :cond_26
    iget v5, v3, Lf4/b;->c:F

    :goto_18
    invoke-static {}, Lm4/g;->c()F

    move-result v7

    mul-float/2addr v7, v5

    invoke-virtual {v11, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v11}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {v11}, Landroid/graphics/Paint;->getTextSize()F

    move-result v7

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    iget v7, v3, Lf4/b;->f:F

    invoke-static {}, Lm4/g;->c()F

    move-result v8

    mul-float/2addr v8, v7

    iget v7, v3, Lf4/b;->e:I

    int-to-float v7, v7

    const/high16 v9, 0x41200000    # 10.0f

    div-float/2addr v7, v9

    iget-object v9, v0, Li4/j;->T:Ld4/t;

    if-eqz v9, :cond_27

    invoke-virtual {v9}, Ld4/t;->f()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Float;

    invoke-virtual {v9}, Ljava/lang/Float;->floatValue()F

    move-result v9

    goto :goto_19

    :cond_27
    if-eqz v18, :cond_28

    invoke-virtual/range {v18 .. v18}, Ld4/e;->f()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Float;

    invoke-virtual {v9}, Ljava/lang/Float;->floatValue()F

    move-result v9

    :goto_19
    add-float/2addr v7, v9

    :cond_28
    invoke-static {}, Lm4/g;->c()F

    move-result v9

    mul-float/2addr v9, v7

    mul-float/2addr v9, v5

    div-float v9, v9, v17

    invoke-virtual {v6, v14, v13}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v2, v13}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    const/4 v14, 0x0

    :goto_1a
    if-ge v14, v5, :cond_36

    invoke-interface {v2, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v10

    const/4 v12, 0x1

    sub-int/2addr v10, v12

    int-to-float v10, v10

    mul-float/2addr v10, v9

    add-float/2addr v10, v7

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget v7, v3, Lf4/b;->d:I

    if-eqz v7, :cond_35

    add-int/lit8 v7, v7, -0x1

    if-eq v7, v12, :cond_2a

    const/4 v13, 0x2

    if-eq v7, v13, :cond_29

    goto :goto_1b

    :cond_29
    neg-float v7, v10

    div-float v7, v7, v16

    const/4 v15, 0x0

    invoke-virtual {v1, v7, v15}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_1b

    :cond_2a
    const/4 v13, 0x2

    const/4 v15, 0x0

    neg-float v7, v10

    invoke-virtual {v1, v7, v15}, Landroid/graphics/Canvas;->translate(FF)V

    :goto_1b
    add-int/lit8 v7, v5, -0x1

    int-to-float v7, v7

    mul-float/2addr v7, v8

    div-float v7, v7, v16

    int-to-float v10, v14

    mul-float/2addr v10, v8

    sub-float/2addr v10, v7

    const/4 v7, 0x0

    invoke-virtual {v1, v7, v10}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 v7, 0x0

    :goto_1c
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v7, v10, :cond_34

    invoke-virtual {v6, v7}, Ljava/lang/String;->codePointAt(I)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->charCount(I)I

    move-result v15

    add-int/2addr v15, v7

    :goto_1d
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v12

    if-ge v15, v12, :cond_2e

    invoke-virtual {v6, v15}, Ljava/lang/String;->codePointAt(I)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Character;->getType(I)I

    move-result v13

    move-object/from16 p2, v2

    const/16 v2, 0x10

    if-eq v13, v2, :cond_2c

    invoke-static {v12}, Ljava/lang/Character;->getType(I)I

    move-result v2

    const/16 v13, 0x1b

    if-eq v2, v13, :cond_2c

    invoke-static {v12}, Ljava/lang/Character;->getType(I)I

    move-result v2

    const/4 v13, 0x6

    if-eq v2, v13, :cond_2c

    invoke-static {v12}, Ljava/lang/Character;->getType(I)I

    move-result v2

    const/16 v13, 0x1c

    if-eq v2, v13, :cond_2c

    invoke-static {v12}, Ljava/lang/Character;->getType(I)I

    move-result v2

    const/16 v13, 0x8

    if-eq v2, v13, :cond_2c

    invoke-static {v12}, Ljava/lang/Character;->getType(I)I

    move-result v2

    const/16 v13, 0x13

    if-ne v2, v13, :cond_2b

    goto :goto_1e

    :cond_2b
    const/4 v2, 0x0

    goto :goto_1f

    :cond_2c
    :goto_1e
    const/4 v2, 0x1

    :goto_1f
    if-nez v2, :cond_2d

    goto :goto_20

    :cond_2d
    invoke-static {v12}, Ljava/lang/Character;->charCount(I)I

    move-result v2

    add-int/2addr v15, v2

    mul-int/lit8 v10, v10, 0x1f

    add-int/2addr v10, v12

    move-object/from16 v2, p2

    const/4 v13, 0x2

    goto :goto_1d

    :cond_2e
    move-object/from16 p2, v2

    :goto_20
    int-to-long v12, v10

    iget-object v2, v0, Li4/j;->I:Landroidx/collection/d;

    iget-boolean v10, v2, Landroidx/collection/d;->e:Z

    if-eqz v10, :cond_2f

    invoke-virtual {v2}, Landroidx/collection/d;->c()V

    :cond_2f
    iget-object v10, v2, Landroidx/collection/d;->h:[J

    move/from16 p3, v5

    iget v5, v2, Landroidx/collection/d;->j:I

    invoke-static {v10, v5, v12, v13}, Lk9/c;->g([JIJ)I

    move-result v5

    if-ltz v5, :cond_30

    const/4 v5, 0x1

    goto :goto_21

    :cond_30
    const/4 v5, 0x0

    :goto_21
    if-eqz v5, :cond_31

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v12, v13}, Landroidx/collection/d;->d(Ljava/lang/Long;J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_23

    :cond_31
    iget-object v5, v0, Li4/j;->C:Ljava/lang/StringBuilder;

    const/4 v10, 0x0

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->setLength(I)V

    move v10, v7

    :goto_22
    if-ge v10, v15, :cond_32

    invoke-virtual {v6, v10}, Ljava/lang/String;->codePointAt(I)I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v0

    add-int/2addr v10, v0

    move-object/from16 v0, p0

    goto :goto_22

    :cond_32
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0, v12, v13}, Landroidx/collection/d;->e(Ljava/lang/Object;J)V

    move-object v2, v0

    :goto_23
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v7, v0

    iget-boolean v0, v3, Lf4/b;->k:Z

    if-eqz v0, :cond_33

    invoke-static {v2, v11, v1}, Li4/j;->t(Ljava/lang/String;Li4/i;Landroid/graphics/Canvas;)V

    invoke-static {v2, v4, v1}, Li4/j;->t(Ljava/lang/String;Li4/i;Landroid/graphics/Canvas;)V

    goto :goto_24

    :cond_33
    invoke-static {v2, v4, v1}, Li4/j;->t(Ljava/lang/String;Li4/i;Landroid/graphics/Canvas;)V

    invoke-static {v2, v11, v1}, Li4/j;->t(Ljava/lang/String;Li4/i;Landroid/graphics/Canvas;)V

    :goto_24
    invoke-virtual {v11, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    add-float/2addr v0, v9

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 v12, 0x1

    const/4 v13, 0x2

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move/from16 v5, p3

    goto/16 :goto_1c

    :cond_34
    move-object/from16 p2, v2

    move/from16 p3, v5

    const/4 v2, 0x0

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    goto/16 :goto_1a

    :cond_35
    const/4 v0, 0x0

    throw v0

    :cond_36
    :goto_25
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method
