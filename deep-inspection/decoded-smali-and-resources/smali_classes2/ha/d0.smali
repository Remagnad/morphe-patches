.class public Lha/d0;
.super Lha/n;
.source "SourceFile"


# instance fields
.field public final C:Lmm/j;

.field public final D:Lmm/j;

.field public final E:I

.field public final F:I

.field public final G:I

.field public final H:I

.field public final I:I

.field public final J:F

.field public final K:I

.field public final L:I

.field public final M:I

.field public final N:F

.field public final O:F

.field public final P:I

.field public final Q:I

.field public final R:Lmm/j;

.field public final S:Lmm/j;

.field public final T:Lmm/j;

.field public final U:Lmm/j;

.field public final V:I

.field public final W:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cellLayoutStyleInfo"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p6}, Lha/n;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;)V

    new-instance p5, Lha/c0;

    const/4 p6, 0x0

    invoke-direct {p5, p4, p6}, Lha/c0;-><init>(Lcom/honeyspace/common/ui/window/WindowBounds;I)V

    invoke-static {p5}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p5

    iput-object p5, p0, Lha/d0;->C:Lmm/j;

    new-instance p5, Lha/c0;

    const/4 v0, 0x1

    invoke-direct {p5, p4, v0}, Lha/c0;-><init>(Lcom/honeyspace/common/ui/window/WindowBounds;I)V

    invoke-static {p5}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p5

    iput-object p5, p0, Lha/d0;->D:Lmm/j;

    const p5, 0x7f09002d

    invoke-virtual {p0, p5, p2}, Lha/n;->J(II)I

    move-result p5

    iput p5, p0, Lha/d0;->E:I

    invoke-virtual {p0}, Lha/d0;->i()I

    move-result p5

    iput p5, p0, Lha/d0;->F:I

    const p5, 0x7f090022

    invoke-virtual {p0, p5, p3}, Lha/n;->J(II)I

    move-result p5

    iput p5, p0, Lha/d0;->G:I

    iput p3, p0, Lha/d0;->H:I

    const p5, 0x7f090025

    invoke-virtual {p0, p5, p3}, Lha/n;->J(II)I

    move-result p5

    iput p5, p0, Lha/d0;->I:I

    const p5, 0x7f090028

    invoke-virtual {p0, p5, p3}, Lha/n;->J(II)I

    move-result p5

    int-to-float p5, p5

    invoke-virtual {p4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object p4

    iget p4, p4, Landroid/graphics/Insets;->bottom:I

    int-to-float p4, p4

    add-float/2addr p5, p4

    neg-float p4, p5

    iput p4, p0, Lha/d0;->J:F

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    const p5, 0x7f070ba8

    invoke-virtual {p4, p5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p4

    iput p4, p0, Lha/d0;->K:I

    const p4, 0x7f0702c8

    invoke-virtual {p0, p4}, Lha/n;->I(I)I

    move-result p4

    iput p4, p0, Lha/d0;->L:I

    const p4, 0x7f0702c5

    invoke-virtual {p0, p4}, Lha/n;->I(I)I

    move-result p4

    iput p4, p0, Lha/d0;->M:I

    const p4, 0x7f0706af

    invoke-virtual {p0, p4}, Lha/n;->H(I)Landroid/util/TypedValue;

    move-result-object p4

    invoke-virtual {p4}, Landroid/util/TypedValue;->getFloat()F

    move-result p4

    iput p4, p0, Lha/d0;->N:F

    const p4, 0x7f090288

    invoke-virtual {p0, p4, p3}, Lha/n;->J(II)I

    move-result p4

    int-to-float p4, p4

    iput p4, p0, Lha/d0;->O:F

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p4, 0x7f0700f0

    invoke-virtual {p1, p4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lha/d0;->P:I

    const p1, 0x7f09027e

    invoke-virtual {p0, p1, p3}, Lha/n;->J(II)I

    move-result p1

    iput p1, p0, Lha/d0;->Q:I

    new-instance p1, Lha/b0;

    invoke-direct {p1, p0, p2, v0}, Lha/b0;-><init>(Lha/d0;II)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/d0;->R:Lmm/j;

    new-instance p1, Lha/b0;

    invoke-direct {p1, p0, p3, p6}, Lha/b0;-><init>(Lha/d0;II)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/d0;->S:Lmm/j;

    new-instance p1, Lha/b0;

    const/4 p4, 0x3

    invoke-direct {p1, p0, p2, p4}, Lha/b0;-><init>(Lha/d0;II)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/d0;->T:Lmm/j;

    new-instance p1, Lha/b0;

    const/4 p4, 0x4

    invoke-direct {p1, p0, p3, p4}, Lha/b0;-><init>(Lha/d0;II)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/d0;->U:Lmm/j;

    const p1, 0x7f09028d

    invoke-virtual {p0, p1, p2}, Lha/n;->J(II)I

    move-result p1

    iput p1, p0, Lha/d0;->V:I

    new-instance p1, Lha/b0;

    const/4 p2, 0x2

    invoke-direct {p1, p0, p3, p2}, Lha/b0;-><init>(Lha/d0;II)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/d0;->W:Lmm/j;

    return-void
.end method


# virtual methods
.method public final A()I
    .locals 0

    iget-object p0, p0, Lha/d0;->C:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final B()I
    .locals 0

    iget p0, p0, Lha/d0;->I:I

    return p0
.end method

.method public final D()I
    .locals 0

    iget-object p0, p0, Lha/d0;->D:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final E()I
    .locals 1

    iget-object p0, p0, Lha/n;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0706ba

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0
.end method

.method public K()I
    .locals 0

    iget p0, p0, Lha/d0;->K:I

    return p0
.end method

.method public a()F
    .locals 0

    iget p0, p0, Lha/d0;->J:F

    return p0
.end method

.method public final c()I
    .locals 0

    iget p0, p0, Lha/d0;->P:I

    return p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Lha/d0;->H:I

    return p0
.end method

.method public h()I
    .locals 0

    iget p0, p0, Lha/d0;->G:I

    return p0
.end method

.method public i()I
    .locals 0

    iget p0, p0, Lha/d0;->E:I

    return p0
.end method

.method public j()I
    .locals 0

    iget p0, p0, Lha/d0;->F:I

    return p0
.end method

.method public final k()I
    .locals 0

    iget-object p0, p0, Lha/d0;->S:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final l()I
    .locals 0

    iget-object p0, p0, Lha/d0;->R:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final m()I
    .locals 0

    iget p0, p0, Lha/d0;->V:I

    return p0
.end method

.method public final n()I
    .locals 0

    iget p0, p0, Lha/d0;->Q:I

    return p0
.end method

.method public r()F
    .locals 0

    iget p0, p0, Lha/d0;->O:F

    return p0
.end method

.method public final s()I
    .locals 0

    iget-object p0, p0, Lha/d0;->W:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final u()F
    .locals 0

    iget p0, p0, Lha/d0;->N:F

    return p0
.end method

.method public final w()I
    .locals 0

    iget-object p0, p0, Lha/d0;->T:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final x()I
    .locals 0

    iget-object p0, p0, Lha/d0;->U:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final y()I
    .locals 0

    iget p0, p0, Lha/d0;->M:I

    return p0
.end method

.method public final z()I
    .locals 0

    iget p0, p0, Lha/d0;->L:I

    return p0
.end method
