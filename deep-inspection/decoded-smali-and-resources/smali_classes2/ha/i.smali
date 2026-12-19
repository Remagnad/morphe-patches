.class public Lha/i;
.super Lha/a0;
.source "SourceFile"


# instance fields
.field public final Q:I

.field public final R:I

.field public final S:F

.field public final T:F

.field public final U:I

.field public final V:I

.field public final W:I

.field public final X:Lmm/j;

.field public final Y:Lmm/j;

.field public final Z:Lmm/j;

.field public final a0:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cellLayoutStyleInfo"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p6}, Lha/a0;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;)V

    const p1, 0x7f09002b

    invoke-virtual {p0, p1, p2}, Lha/n;->J(II)I

    move-result p1

    iput p1, p0, Lha/i;->Q:I

    invoke-virtual {p0}, Lha/i;->i()I

    move-result p1

    iput p1, p0, Lha/i;->R:I

    const p1, 0x7f0706ad

    invoke-virtual {p0, p1}, Lha/n;->H(I)Landroid/util/TypedValue;

    move-result-object p1

    invoke-virtual {p1}, Landroid/util/TypedValue;->getFloat()F

    move-result p1

    iput p1, p0, Lha/i;->S:F

    const p1, 0x7f090286

    invoke-virtual {p0, p1, p3}, Lha/n;->J(II)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lha/i;->T:F

    const p1, 0x7f090033

    invoke-virtual {p0, p1, p2}, Lha/n;->J(II)I

    move-result p1

    const/4 p4, 0x2

    div-int/2addr p1, p4

    iput p1, p0, Lha/i;->U:I

    const p1, 0x7f09003b

    invoke-virtual {p0, p1, p3}, Lha/n;->J(II)I

    move-result p1

    div-int/2addr p1, p4

    iput p1, p0, Lha/i;->V:I

    const p1, 0x7f09028b

    invoke-virtual {p0, p1, p2}, Lha/n;->J(II)I

    move-result p1

    iput p1, p0, Lha/i;->W:I

    new-instance p1, Lha/h;

    const/4 p5, 0x1

    invoke-direct {p1, p0, p2, p5}, Lha/h;-><init>(Lha/i;II)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/i;->X:Lmm/j;

    new-instance p1, Lha/h;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p3, p2}, Lha/h;-><init>(Lha/i;II)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/i;->Y:Lmm/j;

    new-instance p1, Lha/h;

    invoke-direct {p1, p0, p3, p4}, Lha/h;-><init>(Lha/i;II)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/i;->Z:Lmm/j;

    const p1, 0x7f09027c

    invoke-virtual {p0, p1, p3}, Lha/n;->J(II)I

    move-result p1

    iput p1, p0, Lha/i;->a0:I

    return-void
.end method


# virtual methods
.method public i()I
    .locals 0

    iget p0, p0, Lha/i;->Q:I

    return p0
.end method

.method public j()I
    .locals 0

    iget p0, p0, Lha/i;->R:I

    return p0
.end method

.method public final k()I
    .locals 0

    iget-object p0, p0, Lha/i;->Y:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final l()I
    .locals 0

    iget-object p0, p0, Lha/i;->X:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final m()I
    .locals 0

    iget p0, p0, Lha/i;->W:I

    return p0
.end method

.method public final n()I
    .locals 0

    iget p0, p0, Lha/i;->a0:I

    return p0
.end method

.method public final r()F
    .locals 0

    iget p0, p0, Lha/i;->T:F

    return p0
.end method

.method public final s()I
    .locals 0

    iget-object p0, p0, Lha/i;->Z:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final u()F
    .locals 0

    iget p0, p0, Lha/i;->S:F

    return p0
.end method

.method public final w()I
    .locals 0

    iget p0, p0, Lha/i;->U:I

    return p0
.end method

.method public final x()I
    .locals 0

    iget p0, p0, Lha/i;->V:I

    return p0
.end method
