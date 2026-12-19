.class public Lha/k;
.super Lha/n;
.source "SourceFile"


# instance fields
.field public final C:I

.field public final D:I

.field public final E:I

.field public final F:I

.field public final G:I

.field public final H:F

.field public final I:I

.field public final J:I

.field public final K:I

.field public final L:F

.field public final M:F

.field public final N:I

.field public final O:I

.field public final P:I

.field public final Q:I

.field public final R:I

.field public final S:Lmm/j;

.field public final T:Lmm/j;

.field public final U:Lmm/j;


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

    const p5, 0x7f09002a

    invoke-virtual {p0, p5, p2}, Lha/n;->J(II)I

    move-result p5

    iput p5, p0, Lha/k;->C:I

    invoke-virtual {p0}, Lha/k;->i()I

    move-result p5

    iput p5, p0, Lha/k;->D:I

    const p5, 0x7f090021

    invoke-virtual {p0, p5, p3}, Lha/n;->J(II)I

    move-result p5

    iput p5, p0, Lha/k;->E:I

    iput p3, p0, Lha/k;->F:I

    const p5, 0x7f090024

    invoke-virtual {p0, p5, p3}, Lha/n;->J(II)I

    move-result p5

    iput p5, p0, Lha/k;->G:I

    const p5, 0x7f090027

    invoke-virtual {p0, p5, p3}, Lha/n;->J(II)I

    move-result p5

    int-to-float p5, p5

    invoke-virtual {p4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object p4

    iget p4, p4, Landroid/graphics/Insets;->bottom:I

    int-to-float p4, p4

    add-float/2addr p5, p4

    neg-float p4, p5

    iput p4, p0, Lha/k;->H:F

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    const p5, 0x7f070ba7

    invoke-virtual {p4, p5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p4

    iput p4, p0, Lha/k;->I:I

    const p4, 0x7f0702c7

    invoke-virtual {p0, p4}, Lha/n;->I(I)I

    move-result p4

    iput p4, p0, Lha/k;->J:I

    const p4, 0x7f0702c4

    invoke-virtual {p0, p4}, Lha/n;->I(I)I

    move-result p4

    iput p4, p0, Lha/k;->K:I

    const p4, 0x7f0706ac

    invoke-virtual {p0, p4}, Lha/n;->H(I)Landroid/util/TypedValue;

    move-result-object p4

    invoke-virtual {p4}, Landroid/util/TypedValue;->getFloat()F

    move-result p4

    iput p4, p0, Lha/k;->L:F

    const p4, 0x7f090285

    invoke-virtual {p0, p4, p3}, Lha/n;->J(II)I

    move-result p4

    int-to-float p4, p4

    iput p4, p0, Lha/k;->M:F

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p4, 0x7f0700f0

    invoke-virtual {p1, p4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lha/k;->N:I

    const p1, 0x7f09027b

    invoke-virtual {p0, p1, p3}, Lha/n;->J(II)I

    move-result p1

    iput p1, p0, Lha/k;->O:I

    const p1, 0x7f090035

    invoke-virtual {p0, p1, p2}, Lha/n;->J(II)I

    move-result p1

    const/4 p4, 0x2

    div-int/2addr p1, p4

    iput p1, p0, Lha/k;->P:I

    const p1, 0x7f09003c

    invoke-virtual {p0, p1, p3}, Lha/n;->J(II)I

    move-result p1

    div-int/2addr p1, p4

    iput p1, p0, Lha/k;->Q:I

    const p1, 0x7f09028a

    invoke-virtual {p0, p1, p2}, Lha/n;->J(II)I

    move-result p1

    iput p1, p0, Lha/k;->R:I

    new-instance p1, Lha/j;

    const/4 p5, 0x1

    invoke-direct {p1, p0, p2, p5}, Lha/j;-><init>(Lha/k;II)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/k;->S:Lmm/j;

    new-instance p1, Lha/j;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p3, p2}, Lha/j;-><init>(Lha/k;II)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/k;->T:Lmm/j;

    new-instance p1, Lha/j;

    invoke-direct {p1, p0, p3, p4}, Lha/j;-><init>(Lha/k;II)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/k;->U:Lmm/j;

    return-void
.end method


# virtual methods
.method public final B()I
    .locals 0

    iget p0, p0, Lha/k;->G:I

    return p0
.end method

.method public final E()I
    .locals 1

    iget-object p0, p0, Lha/n;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0706b9

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0
.end method

.method public K()I
    .locals 0

    iget p0, p0, Lha/k;->I:I

    return p0
.end method

.method public a()F
    .locals 0

    iget p0, p0, Lha/k;->H:F

    return p0
.end method

.method public final c()I
    .locals 0

    iget p0, p0, Lha/k;->N:I

    return p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Lha/k;->F:I

    return p0
.end method

.method public h()I
    .locals 0

    iget p0, p0, Lha/k;->E:I

    return p0
.end method

.method public i()I
    .locals 0

    iget p0, p0, Lha/k;->C:I

    return p0
.end method

.method public j()I
    .locals 0

    iget p0, p0, Lha/k;->D:I

    return p0
.end method

.method public final k()I
    .locals 0

    iget-object p0, p0, Lha/k;->T:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final l()I
    .locals 0

    iget-object p0, p0, Lha/k;->S:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final m()I
    .locals 0

    iget p0, p0, Lha/k;->R:I

    return p0
.end method

.method public final n()I
    .locals 0

    iget p0, p0, Lha/k;->O:I

    return p0
.end method

.method public final r()F
    .locals 0

    iget p0, p0, Lha/k;->M:F

    return p0
.end method

.method public final s()I
    .locals 0

    iget-object p0, p0, Lha/k;->U:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final u()F
    .locals 0

    iget p0, p0, Lha/k;->L:F

    return p0
.end method

.method public final w()I
    .locals 0

    iget p0, p0, Lha/k;->P:I

    return p0
.end method

.method public x()I
    .locals 0

    iget p0, p0, Lha/k;->Q:I

    return p0
.end method

.method public final y()I
    .locals 0

    iget p0, p0, Lha/k;->K:I

    return p0
.end method

.method public final z()I
    .locals 0

    iget p0, p0, Lha/k;->J:I

    return p0
.end method
