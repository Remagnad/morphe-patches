.class public Lha/g;
.super Lha/a0;
.source "SourceFile"


# instance fields
.field public final Q:I

.field public final R:I

.field public final S:F

.field public final T:Lmm/j;

.field public final U:Lmm/j;

.field public final V:Lmm/j;

.field public final W:I

.field public final X:I

.field public final Y:Lmm/j;

.field public final Z:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cellLayoutStyleInfo"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p7}, Lha/a0;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;I)V

    const p1, 0x7f09002c

    invoke-virtual {p0, p1, p2}, Lha/n;->J(II)I

    move-result p1

    iput p1, p0, Lha/g;->Q:I

    iput p1, p0, Lha/g;->R:I

    const p1, 0x7f0706ac

    invoke-virtual {p0, p1}, Lha/n;->H(I)Landroid/util/TypedValue;

    move-result-object p1

    invoke-virtual {p1}, Landroid/util/TypedValue;->getFloat()F

    move-result p1

    iput p1, p0, Lha/g;->S:F

    new-instance p1, Lha/f;

    const/4 p4, 0x1

    invoke-direct {p1, p0, p2, p4}, Lha/f;-><init>(Lha/g;II)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/g;->T:Lmm/j;

    new-instance p1, Lha/f;

    const/4 p4, 0x0

    invoke-direct {p1, p0, p3, p4}, Lha/f;-><init>(Lha/g;II)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/g;->U:Lmm/j;

    new-instance p1, Lha/f;

    const/4 p4, 0x2

    invoke-direct {p1, p0, p3, p4}, Lha/f;-><init>(Lha/g;II)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/g;->V:Lmm/j;

    const p1, 0x7f09027d

    invoke-virtual {p0, p1, p3}, Lha/n;->J(II)I

    move-result p1

    iput p1, p0, Lha/g;->W:I

    const p1, 0x7f09028c

    invoke-virtual {p0, p1, p2}, Lha/n;->J(II)I

    move-result p1

    iput p1, p0, Lha/g;->X:I

    new-instance p1, Lha/f;

    invoke-direct {p1, p2, p0}, Lha/f;-><init>(ILha/g;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/g;->Y:Lmm/j;

    new-instance p1, Lr9/b;

    const/4 p2, 0x4

    invoke-direct {p1, p2, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/g;->Z:Lmm/j;

    return-void
.end method


# virtual methods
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

.method public final F()I
    .locals 0

    iget-object p0, p0, Lha/g;->Z:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final i()I
    .locals 0

    iget p0, p0, Lha/g;->Q:I

    return p0
.end method

.method public final j()I
    .locals 0

    iget p0, p0, Lha/g;->R:I

    return p0
.end method

.method public final k()I
    .locals 0

    iget-object p0, p0, Lha/g;->U:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final l()I
    .locals 0

    iget-object p0, p0, Lha/g;->T:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final m()I
    .locals 0

    iget p0, p0, Lha/g;->X:I

    return p0
.end method

.method public final n()I
    .locals 0

    iget p0, p0, Lha/g;->W:I

    return p0
.end method

.method public final s()I
    .locals 0

    iget-object p0, p0, Lha/g;->V:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final u()F
    .locals 0

    iget p0, p0, Lha/g;->S:F

    return p0
.end method

.method public final v()F
    .locals 0

    iget-object p0, p0, Lha/g;->Y:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    return p0
.end method
