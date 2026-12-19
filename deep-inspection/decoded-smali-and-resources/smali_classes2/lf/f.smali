.class public final Llf/f;
.super Llf/w;
.source "SourceFile"


# instance fields
.field public final A0:Lmm/j;

.field public final B0:Lmm/j;

.field public final C0:Lmm/j;

.field public final D0:Lmm/j;

.field public final E0:Lmm/j;

.field public final F0:Lmm/j;

.field public final G0:Lmm/j;

.field public final H0:Lmm/j;

.field public final I0:Lmm/j;

.field public final J0:Lmm/j;

.field public final K0:Lmm/j;

.field public final L0:Lmm/j;

.field public final M0:Lmm/j;

.field public final N0:Lmm/j;

.field public final u0:Lmm/j;

.field public final v0:F

.field public final w0:F

.field public final x0:I

.field public final y0:I

.field public final z0:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Llf/w;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    new-instance p1, Llf/e;

    const/16 p2, 0xf

    invoke-direct {p1, p0, p2}, Llf/e;-><init>(Llf/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/f;->u0:Lmm/j;

    const p1, 0x7f0706ad

    invoke-virtual {p0, p1}, Llf/r;->N(I)Landroid/util/TypedValue;

    move-result-object p1

    invoke-virtual {p1}, Landroid/util/TypedValue;->getFloat()F

    move-result p1

    iput p1, p0, Llf/f;->v0:F

    const p1, 0x7f070518

    invoke-virtual {p0, p1}, Llf/r;->N(I)Landroid/util/TypedValue;

    move-result-object p1

    invoke-virtual {p1}, Landroid/util/TypedValue;->getFloat()F

    move-result p1

    iput p1, p0, Llf/f;->w0:F

    iget p1, p0, Llf/r;->c:I

    const p2, 0x7f090204

    invoke-virtual {p0, p2, p1}, Llf/r;->P(II)I

    move-result p1

    iput p1, p0, Llf/f;->x0:I

    iget p1, p0, Llf/r;->b:I

    const p2, 0x7f0901f1

    invoke-virtual {p0, p2, p1}, Llf/r;->P(II)I

    move-result p1

    iput p1, p0, Llf/f;->y0:I

    new-instance p1, Llf/e;

    const/16 p2, 0xd

    invoke-direct {p1, p0, p2}, Llf/e;-><init>(Llf/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/f;->z0:Lmm/j;

    new-instance p1, Llf/e;

    const/16 p2, 0xa

    invoke-direct {p1, p0, p2}, Llf/e;-><init>(Llf/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/f;->A0:Lmm/j;

    new-instance p1, Llf/e;

    const/16 p2, 0xb

    invoke-direct {p1, p0, p2}, Llf/e;-><init>(Llf/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/f;->B0:Lmm/j;

    new-instance p1, Llf/e;

    const/16 p2, 0xc

    invoke-direct {p1, p0, p2}, Llf/e;-><init>(Llf/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/f;->C0:Lmm/j;

    new-instance p1, Llf/e;

    const/16 p2, 0xe

    invoke-direct {p1, p0, p2}, Llf/e;-><init>(Llf/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/f;->D0:Lmm/j;

    new-instance p1, Llf/e;

    const/4 p2, 0x6

    invoke-direct {p1, p0, p2}, Llf/e;-><init>(Llf/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/f;->E0:Lmm/j;

    new-instance p1, Llf/e;

    const/4 p2, 0x4

    invoke-direct {p1, p0, p2}, Llf/e;-><init>(Llf/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/f;->F0:Lmm/j;

    new-instance p1, Llf/e;

    const/4 p2, 0x5

    invoke-direct {p1, p0, p2}, Llf/e;-><init>(Llf/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/f;->G0:Lmm/j;

    new-instance p1, Llf/e;

    const/16 p2, 0x9

    invoke-direct {p1, p0, p2}, Llf/e;-><init>(Llf/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/f;->H0:Lmm/j;

    new-instance p1, Llf/e;

    const/16 p2, 0x8

    invoke-direct {p1, p0, p2}, Llf/e;-><init>(Llf/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/f;->I0:Lmm/j;

    new-instance p1, Llf/e;

    const/4 p2, 0x7

    invoke-direct {p1, p0, p2}, Llf/e;-><init>(Llf/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/f;->J0:Lmm/j;

    new-instance p1, Llf/e;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Llf/e;-><init>(Llf/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/f;->K0:Lmm/j;

    new-instance p1, Llf/e;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Llf/e;-><init>(Llf/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/f;->L0:Lmm/j;

    new-instance p1, Llf/e;

    const/4 p2, 0x2

    invoke-direct {p1, p0, p2}, Llf/e;-><init>(Llf/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/f;->M0:Lmm/j;

    new-instance p1, Llf/e;

    const/4 p2, 0x3

    invoke-direct {p1, p0, p2}, Llf/e;-><init>(Llf/f;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/f;->N0:Lmm/j;

    return-void
.end method


# virtual methods
.method public final A()I
    .locals 0

    iget-object p0, p0, Llf/f;->I0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final D()I
    .locals 0

    iget-object p0, p0, Llf/f;->H0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final H()I
    .locals 0

    iget-object p0, p0, Llf/f;->A0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final I()I
    .locals 0

    iget-object p0, p0, Llf/f;->B0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final J()I
    .locals 0

    iget-object p0, p0, Llf/f;->C0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final L()I
    .locals 0

    iget-object p0, p0, Llf/f;->z0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final M()I
    .locals 0

    iget-object p0, p0, Llf/f;->D0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final T()I
    .locals 0

    iget-object p0, p0, Llf/f;->u0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final a()I
    .locals 0

    iget-object p0, p0, Llf/f;->K0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final c()I
    .locals 0

    iget-object p0, p0, Llf/f;->L0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final d()I
    .locals 0

    iget-object p0, p0, Llf/f;->M0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final e()I
    .locals 0

    iget-object p0, p0, Llf/f;->N0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Llf/f;->y0:I

    return p0
.end method

.method public final i()I
    .locals 0

    iget p0, p0, Llf/f;->x0:I

    return p0
.end method

.method public final k()F
    .locals 0

    iget p0, p0, Llf/f;->v0:F

    return p0
.end method

.method public final l()I
    .locals 0

    iget-object p0, p0, Llf/f;->F0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final m()I
    .locals 0

    iget-object p0, p0, Llf/f;->G0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final r()I
    .locals 0

    iget-object p0, p0, Llf/f;->E0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final t()F
    .locals 0

    iget p0, p0, Llf/f;->w0:F

    return p0
.end method

.method public final z()I
    .locals 0

    iget-object p0, p0, Llf/f;->J0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method
