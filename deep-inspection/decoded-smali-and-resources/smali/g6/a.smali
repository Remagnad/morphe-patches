.class public final Lg6/a;
.super Landroid/graphics/drawable/Drawable;
.source "SourceFile"

# interfaces
.implements Lr6/l;


# instance fields
.field public final e:Ljava/lang/ref/WeakReference;

.field public final h:Lw6/h;

.field public final i:Lr6/m;

.field public final j:Landroid/graphics/Rect;

.field public final k:Lg6/c;

.field public l:F

.field public m:F

.field public n:I

.field public o:F

.field public p:F

.field public q:F

.field public r:Ljava/lang/ref/WeakReference;

.field public s:Ljava/lang/ref/WeakReference;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 8

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lg6/a;->e:Ljava/lang/ref/WeakReference;

    sget-object v1, Ltm/a;->r:[I

    const-string v2, "Theme.MaterialComponents"

    invoke-static {p1, v1, v2}, Ltm/a;->k(Landroid/content/Context;[ILjava/lang/String;)V

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lg6/a;->j:Landroid/graphics/Rect;

    new-instance v1, Lw6/h;

    invoke-direct {v1}, Lw6/h;-><init>()V

    iput-object v1, p0, Lg6/a;->h:Lw6/h;

    new-instance v2, Lr6/m;

    invoke-direct {v2, p0}, Lr6/m;-><init>(Lr6/l;)V

    iput-object v2, p0, Lg6/a;->i:Lr6/m;

    iget-object v3, v2, Lr6/m;->a:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/Context;

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    new-instance v5, Lt6/e;

    const v6, 0x7f140364

    invoke-direct {v5, v4, v6}, Lt6/e;-><init>(Landroid/content/Context;I)V

    iget-object v4, v2, Lr6/m;->f:Lt6/e;

    if-ne v4, v5, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v2, v5, v0}, Lr6/m;->b(Lt6/e;Landroid/content/Context;)V

    invoke-virtual {p0}, Lg6/a;->g()V

    :goto_0
    new-instance v0, Lg6/c;

    invoke-direct {v0, p1}, Lg6/c;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lg6/a;->k:Lg6/c;

    iget-object p1, v0, Lg6/c;->b:Lg6/b;

    iget v0, p1, Lg6/b;->l:I

    int-to-double v4, v0

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v4, v6

    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-int v0, v4

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lg6/a;->n:I

    const/4 v0, 0x1

    iput-boolean v0, v2, Lr6/m;->d:Z

    invoke-virtual {p0}, Lg6/a;->g()V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    iput-boolean v0, v2, Lr6/m;->d:Z

    invoke-virtual {p0}, Lg6/a;->g()V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    invoke-virtual {p0}, Lg6/a;->getAlpha()I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    iget-object v0, p1, Lg6/b;->h:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    iget-object v2, v1, Lw6/h;->e:Lw6/g;

    iget-object v2, v2, Lw6/g;->c:Landroid/content/res/ColorStateList;

    if-eq v2, v0, :cond_3

    invoke-virtual {v1, v0}, Lw6/h;->k(Landroid/content/res/ColorStateList;)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_3
    iget-object v0, p1, Lg6/b;->i:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    iget-object v0, p0, Lg6/a;->r:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lg6/a;->r:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iget-object v1, p0, Lg6/a;->s:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    goto :goto_1

    :cond_4
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {p0, v0, v1}, Lg6/a;->f(Landroid/view/View;Landroid/widget/FrameLayout;)V

    :cond_5
    invoke-virtual {p0}, Lg6/a;->g()V

    iget-object p1, p1, Lg6/b;->r:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public final b()Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, Lg6/a;->d()I

    move-result v0

    iget v1, p0, Lg6/a;->n:I

    iget-object v2, p0, Lg6/a;->k:Lg6/c;

    if-gt v0, v1, :cond_0

    iget-object v0, v2, Lg6/c;->b:Lg6/b;

    iget-object v0, v0, Lg6/b;->m:Ljava/util/Locale;

    invoke-static {v0}, Ljava/text/NumberFormat;->getInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v0

    invoke-virtual {p0}, Lg6/a;->d()I

    move-result p0

    int-to-long v1, p0

    invoke-virtual {v0, v1, v2}, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    iget-object v0, p0, Lg6/a;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    if-nez v0, :cond_1

    const-string p0, ""

    return-object p0

    :cond_1
    iget-object v1, v2, Lg6/c;->b:Lg6/b;

    iget-object v1, v1, Lg6/b;->m:Ljava/util/Locale;

    const v2, 0x7f130175

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    iget p0, p0, Lg6/a;->n:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 p0, 0x1

    const-string v3, "+"

    aput-object v3, v2, p0

    invoke-static {v1, v0, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final c()Landroid/widget/FrameLayout;
    .locals 0

    iget-object p0, p0, Lg6/a;->s:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/FrameLayout;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final d()I
    .locals 1

    invoke-virtual {p0}, Lg6/a;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lg6/a;->k:Lg6/c;

    iget-object p0, p0, Lg6/c;->b:Lg6/b;

    iget p0, p0, Lg6/b;->k:I

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final draw(Landroid/graphics/Canvas;)V
    .locals 6

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lg6/a;->getAlpha()I

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lg6/a;->h:Lw6/h;

    invoke-virtual {v0, p1}, Lw6/h;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lg6/a;->e()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p0}, Lg6/a;->b()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lg6/a;->i:Lr6/m;

    iget-object v3, v2, Lr6/m;->a:Landroid/text/TextPaint;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v3, v1, v5, v4, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    iget v3, p0, Lg6/a;->l:F

    iget p0, p0, Lg6/a;->m:F

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    add-float/2addr p0, v0

    iget-object v0, v2, Lr6/m;->a:Landroid/text/TextPaint;

    invoke-virtual {p1, v1, v3, p0, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final e()Z
    .locals 1

    iget-object p0, p0, Lg6/a;->k:Lg6/c;

    iget-object p0, p0, Lg6/c;->b:Lg6/b;

    iget p0, p0, Lg6/b;->k:I

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final f(Landroid/view/View;Landroid/widget/FrameLayout;)V
    .locals 1

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lg6/a;->r:Ljava/lang/ref/WeakReference;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lg6/a;->s:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {p0}, Lg6/a;->g()V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public final g()V
    .locals 11

    iget-object v0, p0, Lg6/a;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    iget-object v1, p0, Lg6/a;->r:Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    if-eqz v0, :cond_d

    if-nez v1, :cond_1

    goto/16 :goto_a

    :cond_1
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    iget-object v4, p0, Lg6/a;->j:Landroid/graphics/Rect;

    invoke-virtual {v3, v4}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v1, v5}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    iget-object v6, p0, Lg6/a;->s:Ljava/lang/ref/WeakReference;

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    :cond_2
    if-nez v2, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v2, v1, v5}, Landroid/view/ViewGroup;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    :goto_1
    invoke-virtual {p0}, Lg6/a;->e()Z

    move-result v2

    iget-object v6, p0, Lg6/a;->k:Lg6/c;

    if-eqz v2, :cond_4

    iget-object v2, v6, Lg6/c;->b:Lg6/b;

    iget-object v2, v2, Lg6/b;->v:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_2

    :cond_4
    iget-object v2, v6, Lg6/c;->b:Lg6/b;

    iget-object v2, v2, Lg6/b;->t:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :goto_2
    iget-object v7, v6, Lg6/c;->b:Lg6/b;

    iget-object v7, v7, Lg6/b;->x:Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    add-int/2addr v7, v2

    iget-object v2, v6, Lg6/c;->b:Lg6/b;

    iget-object v8, v2, Lg6/b;->q:Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const v9, 0x800053

    if-eq v8, v9, :cond_5

    const v10, 0x800055

    if-eq v8, v10, :cond_5

    iget v8, v5, Landroid/graphics/Rect;->top:I

    add-int/2addr v8, v7

    int-to-float v7, v8

    iput v7, p0, Lg6/a;->m:F

    goto :goto_3

    :cond_5
    iget v8, v5, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v8, v7

    int-to-float v7, v8

    iput v7, p0, Lg6/a;->m:F

    :goto_3
    invoke-virtual {p0}, Lg6/a;->d()I

    move-result v7

    const/16 v8, 0x9

    iget v10, v6, Lg6/c;->d:F

    if-gt v7, v8, :cond_7

    invoke-virtual {p0}, Lg6/a;->e()Z

    move-result v7

    if-nez v7, :cond_6

    iget v10, v6, Lg6/c;->c:F

    :cond_6
    iput v10, p0, Lg6/a;->o:F

    iput v10, p0, Lg6/a;->q:F

    iput v10, p0, Lg6/a;->p:F

    goto :goto_4

    :cond_7
    iput v10, p0, Lg6/a;->o:F

    iput v10, p0, Lg6/a;->q:F

    invoke-virtual {p0}, Lg6/a;->b()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lg6/a;->i:Lr6/m;

    invoke-virtual {v8, v7}, Lr6/m;->a(Ljava/lang/String;)F

    move-result v7

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v7, v8

    iget v6, v6, Lg6/c;->e:F

    add-float/2addr v7, v6

    iput v7, p0, Lg6/a;->p:F

    :goto_4
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lg6/a;->e()Z

    move-result v6

    if-eqz v6, :cond_8

    const v6, 0x7f070413

    goto :goto_5

    :cond_8
    const v6, 0x7f070410

    :goto_5
    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {p0}, Lg6/a;->e()Z

    move-result v6

    if-eqz v6, :cond_9

    iget-object v6, v2, Lg6/b;->u:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_6

    :cond_9
    iget-object v6, v2, Lg6/b;->s:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    :goto_6
    iget-object v7, v2, Lg6/b;->w:Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    add-int/2addr v7, v6

    iget-object v2, v2, Lg6/b;->q:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const v6, 0x800033

    if-eq v2, v6, :cond_b

    if-eq v2, v9, :cond_b

    sget-object v2, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v1}, Ly0/l0;->d(Landroid/view/View;)I

    move-result v1

    if-nez v1, :cond_a

    iget v1, v5, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    iget v2, p0, Lg6/a;->p:F

    add-float/2addr v1, v2

    int-to-float v0, v0

    sub-float/2addr v1, v0

    int-to-float v0, v7

    sub-float/2addr v1, v0

    goto :goto_7

    :cond_a
    iget v1, v5, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v2, p0, Lg6/a;->p:F

    sub-float/2addr v1, v2

    int-to-float v0, v0

    add-float/2addr v1, v0

    int-to-float v0, v7

    add-float/2addr v1, v0

    :goto_7
    iput v1, p0, Lg6/a;->l:F

    goto :goto_9

    :cond_b
    sget-object v2, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v1}, Ly0/l0;->d(Landroid/view/View;)I

    move-result v1

    if-nez v1, :cond_c

    iget v1, v5, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v2, p0, Lg6/a;->p:F

    sub-float/2addr v1, v2

    int-to-float v0, v0

    add-float/2addr v1, v0

    int-to-float v0, v7

    add-float/2addr v1, v0

    goto :goto_8

    :cond_c
    iget v1, v5, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    iget v2, p0, Lg6/a;->p:F

    add-float/2addr v1, v2

    int-to-float v0, v0

    sub-float/2addr v1, v0

    int-to-float v0, v7

    sub-float/2addr v1, v0

    :goto_8
    iput v1, p0, Lg6/a;->l:F

    :goto_9
    iget v0, p0, Lg6/a;->l:F

    iget v1, p0, Lg6/a;->m:F

    iget v2, p0, Lg6/a;->p:F

    iget v5, p0, Lg6/a;->q:F

    sub-float v6, v0, v2

    float-to-int v6, v6

    sub-float v7, v1, v5

    float-to-int v7, v7

    add-float/2addr v0, v2

    float-to-int v0, v0

    add-float/2addr v1, v5

    float-to-int v1, v1

    invoke-virtual {v4, v6, v7, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    iget v0, p0, Lg6/a;->o:F

    iget-object p0, p0, Lg6/a;->h:Lw6/h;

    iget-object v1, p0, Lw6/h;->e:Lw6/g;

    iget-object v1, v1, Lw6/g;->a:Lw6/k;

    invoke-virtual {v1, v0}, Lw6/k;->e(F)Lw6/k;

    move-result-object v0

    invoke-virtual {p0, v0}, Lw6/h;->setShapeAppearanceModel(Lw6/k;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {p0, v4}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    :cond_d
    :goto_a
    return-void
.end method

.method public final getAlpha()I
    .locals 0

    iget-object p0, p0, Lg6/a;->k:Lg6/c;

    iget-object p0, p0, Lg6/c;->b:Lg6/b;

    iget p0, p0, Lg6/b;->j:I

    return p0
.end method

.method public final getIntrinsicHeight()I
    .locals 0

    iget-object p0, p0, Lg6/a;->j:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    return p0
.end method

.method public final getIntrinsicWidth()I
    .locals 0

    iget-object p0, p0, Lg6/a;->j:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result p0

    return p0
.end method

.method public final getOpacity()I
    .locals 0

    const/4 p0, -0x3

    return p0
.end method

.method public final isStateful()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final onStateChange([I)Z
    .locals 0

    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onStateChange([I)Z

    move-result p0

    return p0
.end method

.method public final setAlpha(I)V
    .locals 2

    iget-object v0, p0, Lg6/a;->k:Lg6/c;

    iget-object v1, v0, Lg6/c;->a:Lg6/b;

    iput p1, v1, Lg6/b;->j:I

    iget-object v0, v0, Lg6/c;->b:Lg6/b;

    iput p1, v0, Lg6/b;->j:I

    iget-object p1, p0, Lg6/a;->i:Lr6/m;

    iget-object p1, p1, Lr6/m;->a:Landroid/text/TextPaint;

    invoke-virtual {p0}, Lg6/a;->getAlpha()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public final setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
