.class public abstract Lha/n;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final A:Lmm/j;

.field public final B:Lmm/j;

.field public final a:Landroid/content/Context;

.field public final b:I

.field public final c:I

.field public final d:Lcom/honeyspace/common/ui/window/WindowBounds;

.field public final e:I

.field public final f:Z

.field public final g:Z

.field public final h:Lmm/j;

.field public final i:Lmm/j;

.field public final j:Lmm/j;

.field public final k:I

.field public final l:I

.field public final m:F

.field public final n:I

.field public final o:I

.field public final p:I

.field public final q:I

.field public final r:I

.field public final s:Lmm/j;

.field public final t:Lmm/j;

.field public final u:Lmm/j;

.field public final v:Lmm/j;

.field public final w:Lmm/j;

.field public final x:Lmm/j;

.field public final y:Lmm/j;

.field public final z:Lmm/j;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;)V
    .locals 8

    const/4 v7, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 1
    invoke-direct/range {v0 .. v7}, Lha/n;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;I)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cellLayoutStyleInfo"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lha/n;->a:Landroid/content/Context;

    .line 4
    iput p2, p0, Lha/n;->b:I

    .line 5
    iput p3, p0, Lha/n;->c:I

    .line 6
    iput-object p4, p0, Lha/n;->d:Lcom/honeyspace/common/ui/window/WindowBounds;

    .line 7
    iput p7, p0, Lha/n;->e:I

    .line 8
    invoke-static {p1}, Landroid/support/v4/media/e;->i(Landroid/content/Context;)I

    move-result p7

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p7, v1, :cond_0

    move p7, v1

    goto :goto_0

    :cond_0
    move p7, v0

    .line 9
    :goto_0
    iput-boolean p7, p0, Lha/n;->f:Z

    .line 10
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p7

    invoke-virtual {p7}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p7

    iget p7, p7, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x2

    if-ne p7, v2, :cond_1

    move p7, v1

    goto :goto_1

    :cond_1
    move p7, v0

    :goto_1
    iput-boolean p7, p0, Lha/n;->g:Z

    .line 11
    new-instance p7, Lha/m;

    const/16 v3, 0xd

    invoke-direct {p7, p0, v3}, Lha/m;-><init>(Lha/n;I)V

    invoke-static {p7}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p7

    iput-object p7, p0, Lha/n;->h:Lmm/j;

    .line 12
    new-instance p7, Lha/m;

    const/16 v3, 0x8

    invoke-direct {p7, p0, v3}, Lha/m;-><init>(Lha/n;I)V

    invoke-static {p7}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p7

    iput-object p7, p0, Lha/n;->i:Lmm/j;

    .line 13
    new-instance p7, Lha/m;

    const/16 v3, 0xa

    invoke-direct {p7, p0, v3}, Lha/m;-><init>(Lha/n;I)V

    invoke-static {p7}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p7

    iput-object p7, p0, Lha/n;->j:Lmm/j;

    .line 14
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p7, 0x7f070ba9

    invoke-virtual {p1, p7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lha/n;->k:I

    .line 15
    invoke-virtual {p4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result p4

    mul-int/2addr p1, v2

    sub-int/2addr p4, p1

    const/4 p1, 0x4

    div-int/2addr p4, p1

    const/4 p7, 0x3

    mul-int/2addr p4, p7

    .line 16
    iput p4, p0, Lha/n;->l:I

    const p4, 0x7f07070e

    .line 17
    invoke-virtual {p0, p4}, Lha/n;->H(I)Landroid/util/TypedValue;

    move-result-object p4

    invoke-virtual {p4}, Landroid/util/TypedValue;->getFloat()F

    move-result p4

    iput p4, p0, Lha/n;->m:F

    if-le p2, p3, :cond_2

    .line 18
    invoke-virtual {p5, p6}, Landroidx/appcompat/widget/j4;->c(Landroid/graphics/Point;)Lha/b;

    move-result-object p4

    int-to-float v3, p3

    iget p4, p4, Lha/b;->c:F

    mul-float/2addr p4, v3

    float-to-int p4, p4

    .line 19
    invoke-virtual {p0}, Lha/n;->E()I

    move-result v3

    goto :goto_2

    .line 20
    :cond_2
    invoke-virtual {p5, p6}, Landroidx/appcompat/widget/j4;->c(Landroid/graphics/Point;)Lha/b;

    move-result-object p4

    int-to-float v3, p3

    iget p4, p4, Lha/b;->a:F

    mul-float/2addr p4, v3

    float-to-int p4, p4

    .line 21
    invoke-virtual {p0}, Lha/n;->E()I

    move-result v3

    :goto_2
    add-int/2addr v3, p4

    .line 22
    iput v3, p0, Lha/n;->n:I

    if-le p2, p3, :cond_3

    .line 23
    invoke-virtual {p5, p6}, Landroidx/appcompat/widget/j4;->c(Landroid/graphics/Point;)Lha/b;

    int-to-float p4, p3

    const/4 p5, 0x0

    goto :goto_3

    .line 24
    :cond_3
    invoke-virtual {p5, p6}, Landroidx/appcompat/widget/j4;->c(Landroid/graphics/Point;)Lha/b;

    move-result-object p4

    int-to-float p5, p3

    iget p4, p4, Lha/b;->b:F

    :goto_3
    mul-float/2addr p4, p5

    float-to-int p4, p4

    .line 25
    iput p4, p0, Lha/n;->o:I

    const p4, 0x7f090032

    .line 26
    invoke-virtual {p0, p4, p2}, Lha/n;->J(II)I

    move-result p4

    div-int/2addr p4, v2

    iput p4, p0, Lha/n;->p:I

    const p4, 0x7f09003a

    .line 27
    invoke-virtual {p0, p4, p3}, Lha/n;->J(II)I

    move-result p3

    div-int/2addr p3, v2

    iput p3, p0, Lha/n;->q:I

    const p3, 0x7f090289

    .line 28
    invoke-virtual {p0, p3, p2}, Lha/n;->J(II)I

    move-result p2

    iput p2, p0, Lha/n;->r:I

    .line 29
    new-instance p2, Lha/m;

    const/4 p3, 0x6

    invoke-direct {p2, p0, p3}, Lha/m;-><init>(Lha/n;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lha/n;->s:Lmm/j;

    .line 30
    new-instance p2, Lha/m;

    const/16 p3, 0xb

    invoke-direct {p2, p0, p3}, Lha/m;-><init>(Lha/n;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lha/n;->t:Lmm/j;

    .line 31
    new-instance p2, Lha/m;

    const/16 p3, 0x9

    invoke-direct {p2, p0, p3}, Lha/m;-><init>(Lha/n;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lha/n;->u:Lmm/j;

    .line 32
    new-instance p2, Lha/m;

    invoke-direct {p2, p0, v2}, Lha/m;-><init>(Lha/n;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lha/n;->v:Lmm/j;

    .line 33
    new-instance p2, Lha/m;

    invoke-direct {p2, p0, p7}, Lha/m;-><init>(Lha/n;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lha/n;->w:Lmm/j;

    .line 34
    new-instance p2, Lha/m;

    invoke-direct {p2, p0, v1}, Lha/m;-><init>(Lha/n;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lha/n;->x:Lmm/j;

    .line 35
    new-instance p2, Lha/m;

    invoke-direct {p2, p0, v0}, Lha/m;-><init>(Lha/n;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lha/n;->y:Lmm/j;

    .line 36
    new-instance p2, Lha/m;

    const/4 p3, 0x5

    invoke-direct {p2, p0, p3}, Lha/m;-><init>(Lha/n;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lha/n;->z:Lmm/j;

    .line 37
    new-instance p2, Lha/m;

    invoke-direct {p2, p0, p1}, Lha/m;-><init>(Lha/n;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    .line 38
    new-instance p1, Lha/m;

    const/16 p2, 0xc

    invoke-direct {p1, p0, p2}, Lha/m;-><init>(Lha/n;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/n;->A:Lmm/j;

    .line 39
    new-instance p1, Lha/m;

    const/4 p2, 0x7

    invoke-direct {p1, p0, p2}, Lha/m;-><init>(Lha/n;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/n;->B:Lmm/j;

    return-void
.end method


# virtual methods
.method public A()I
    .locals 0

    iget-object p0, p0, Lha/n;->i:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public abstract B()I
.end method

.method public final C()I
    .locals 0

    iget-object p0, p0, Lha/n;->u:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public D()I
    .locals 0

    iget-object p0, p0, Lha/n;->j:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public E()I
    .locals 1

    iget-object p0, p0, Lha/n;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0706b8

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0
.end method

.method public F()I
    .locals 0

    iget-object p0, p0, Lha/n;->t:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public G()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final H(I)Landroid/util/TypedValue;
    .locals 2

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iget-object p0, p0, Lha/n;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v1}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    return-object v0
.end method

.method public final I(I)I
    .locals 0

    iget-object p0, p0, Lha/n;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method public final J(II)I
    .locals 1

    iget-object p0, p0, Lha/n;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method public abstract K()I
.end method

.method public abstract a()F
.end method

.method public b()I
    .locals 0

    iget p0, p0, Lha/n;->o:I

    return p0
.end method

.method public abstract c()I
.end method

.method public d()I
    .locals 0

    iget p0, p0, Lha/n;->n:I

    return p0
.end method

.method public e()I
    .locals 2

    iget v0, p0, Lha/n;->c:I

    add-int/lit8 v0, v0, 0x0

    invoke-virtual {p0}, Lha/n;->h()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lha/n;->d:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Insets;->top:I

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lha/n;->d()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lha/n;->b()I

    move-result p0

    sub-int/2addr v0, p0

    return v0
.end method

.method public final f()I
    .locals 4

    iget v0, p0, Lha/n;->b:I

    invoke-virtual {p0}, Lha/n;->i()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lha/n;->j()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lha/n;->i()I

    move-result v1

    iget v2, p0, Lha/n;->e:I

    add-int/lit8 v3, v2, -0x1

    mul-int/2addr v3, v1

    sub-int/2addr v0, v3

    div-int/2addr v0, v2

    invoke-virtual {p0}, Lha/n;->c()I

    move-result p0

    mul-int/lit8 p0, p0, 0x2

    sub-int/2addr v0, p0

    return v0
.end method

.method public abstract g()I
.end method

.method public abstract h()I
.end method

.method public abstract i()I
.end method

.method public abstract j()I
.end method

.method public k()I
    .locals 0

    iget-object p0, p0, Lha/n;->y:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public l()I
    .locals 0

    iget-object p0, p0, Lha/n;->x:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public m()I
    .locals 0

    iget p0, p0, Lha/n;->r:I

    return p0
.end method

.method public abstract n()I
.end method

.method public final o()I
    .locals 0

    iget-object p0, p0, Lha/n;->w:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public p()I
    .locals 2

    iget-object v0, p0, Lha/n;->d:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->top:I

    iget v1, p0, Lha/n;->c:I

    sub-int/2addr v1, v0

    invoke-virtual {p0}, Lha/n;->k()I

    move-result v0

    invoke-virtual {p0, v0}, Lha/n;->q(I)I

    move-result p0

    sub-int/2addr v1, p0

    return v1
.end method

.method public final q(I)I
    .locals 0

    int-to-float p1, p1

    invoke-virtual {p0}, Lha/n;->u()F

    move-result p0

    div-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public abstract r()F
.end method

.method public abstract s()I
.end method

.method public t()F
    .locals 0

    iget-object p0, p0, Lha/n;->z:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    return p0
.end method

.method public abstract u()F
.end method

.method public v()F
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public w()I
    .locals 0

    iget p0, p0, Lha/n;->p:I

    return p0
.end method

.method public x()I
    .locals 0

    iget p0, p0, Lha/n;->q:I

    return p0
.end method

.method public abstract y()I
.end method

.method public abstract z()I
.end method
