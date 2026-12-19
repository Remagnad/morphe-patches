.class public Llf/h;
.super Llf/w;
.source "SourceFile"


# instance fields
.field public final A0:Lmm/j;

.field public final B0:Lmm/j;

.field public final C0:Lmm/j;

.field public final D0:Lmm/j;

.field public final E0:I

.field public final F0:Lmm/j;

.field public final G0:Lmm/j;

.field public final H0:I

.field public final I0:I

.field public final J0:Lmm/j;

.field public final K0:Lmm/j;

.field public final L0:Lmm/j;

.field public final M0:Lmm/j;

.field public final N0:Lmm/j;

.field public final O0:Lmm/j;

.field public final P0:Lmm/j;

.field public final Q0:Lmm/j;

.field public final R0:Lmm/j;

.field public final S0:Lmm/j;

.field public final T0:Lmm/j;

.field public final U0:Lmm/j;

.field public final u0:Lmm/j;

.field public final v0:F

.field public final w0:F

.field public final x0:Lmm/j;

.field public final y0:Lmm/j;

.field public final z0:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Llf/w;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    const/16 p1, 0x15

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->u0:Lmm/j;

    const p1, 0x7f070519

    invoke-virtual {p0, p1}, Llf/r;->N(I)Landroid/util/TypedValue;

    move-result-object p1

    invoke-virtual {p1}, Landroid/util/TypedValue;->getFloat()F

    move-result p1

    iput p1, p0, Llf/h;->v0:F

    const p1, 0x7f0706ae

    invoke-virtual {p0, p1}, Llf/r;->N(I)Landroid/util/TypedValue;

    move-result-object p1

    invoke-virtual {p1}, Landroid/util/TypedValue;->getFloat()F

    move-result p1

    iput p1, p0, Llf/h;->w0:F

    const/16 p1, 0x8

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->x0:Lmm/j;

    const/16 p1, 0x12

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->y0:Lmm/j;

    const/16 p1, 0x14

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->z0:Lmm/j;

    const/4 p1, 0x6

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->A0:Lmm/j;

    const/4 p1, 0x7

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->B0:Lmm/j;

    const/16 p1, 0x10

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->C0:Lmm/j;

    const/16 p1, 0x11

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->D0:Lmm/j;

    iget p1, p0, Llf/r;->c:I

    const p2, 0x7f090133

    invoke-virtual {p0, p2, p1}, Llf/r;->P(II)I

    move-result p1

    iput p1, p0, Llf/h;->E0:I

    const/16 p1, 0xe

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->F0:Lmm/j;

    const/16 p1, 0xd

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->G0:Lmm/j;

    iget p1, p0, Llf/r;->c:I

    const p2, 0x7f090206

    invoke-virtual {p0, p2, p1}, Llf/r;->P(II)I

    move-result p1

    iput p1, p0, Llf/h;->H0:I

    iget p1, p0, Llf/r;->b:I

    const p2, 0x7f0901f2

    invoke-virtual {p0, p2, p1}, Llf/r;->P(II)I

    move-result p1

    iput p1, p0, Llf/h;->I0:I

    const/4 p1, 0x4

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->J0:Lmm/j;

    const/4 p1, 0x5

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->K0:Lmm/j;

    const/16 p1, 0x9

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->L0:Lmm/j;

    const/16 p1, 0x13

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->M0:Lmm/j;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->N0:Lmm/j;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->O0:Lmm/j;

    const/4 p1, 0x2

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->P0:Lmm/j;

    const/4 p1, 0x3

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->Q0:Lmm/j;

    const/16 p1, 0xf

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->R0:Lmm/j;

    const/16 p1, 0xb

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->S0:Lmm/j;

    const/16 p1, 0xc

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->T0:Lmm/j;

    const/16 p1, 0xa

    invoke-static {p0, p1}, Li4/e;->o(Llf/h;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/h;->U0:Lmm/j;

    return-void
.end method


# virtual methods
.method public final A()I
    .locals 0

    iget-object p0, p0, Llf/h;->S0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public B()I
    .locals 0

    iget-object p0, p0, Llf/h;->T0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public C()I
    .locals 0

    iget p0, p0, Llf/h;->E0:I

    return p0
.end method

.method public final D()I
    .locals 0

    iget-object p0, p0, Llf/h;->G0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public E()I
    .locals 0

    iget-object p0, p0, Llf/h;->F0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final F()I
    .locals 0

    iget-object p0, p0, Llf/h;->R0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public H()I
    .locals 0

    iget-object p0, p0, Llf/h;->C0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public I()I
    .locals 0

    iget-object p0, p0, Llf/h;->D0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public J()I
    .locals 0

    iget-object p0, p0, Llf/h;->y0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public L()I
    .locals 0

    iget-object p0, p0, Llf/h;->M0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public M()I
    .locals 0

    iget-object p0, p0, Llf/h;->z0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final T()I
    .locals 0

    iget-object p0, p0, Llf/h;->u0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final a()I
    .locals 0

    iget-object p0, p0, Llf/h;->N0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final c()I
    .locals 0

    iget-object p0, p0, Llf/h;->O0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public d()I
    .locals 0

    iget-object p0, p0, Llf/h;->P0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final e()I
    .locals 0

    iget-object p0, p0, Llf/h;->Q0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public g()I
    .locals 0

    iget p0, p0, Llf/h;->I0:I

    return p0
.end method

.method public i()I
    .locals 0

    iget p0, p0, Llf/h;->H0:I

    return p0
.end method

.method public final k()F
    .locals 0

    iget p0, p0, Llf/h;->w0:F

    return p0
.end method

.method public l()I
    .locals 0

    iget-object p0, p0, Llf/h;->J0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public m()I
    .locals 0

    iget-object p0, p0, Llf/h;->K0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public q()I
    .locals 0

    iget-object p0, p0, Llf/h;->A0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public r()I
    .locals 0

    iget-object p0, p0, Llf/h;->B0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final t()F
    .locals 0

    iget p0, p0, Llf/h;->v0:F

    return p0
.end method

.method public final w()I
    .locals 0

    iget-object p0, p0, Llf/h;->x0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public y()I
    .locals 0

    iget-object p0, p0, Llf/h;->L0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public z()I
    .locals 0

    iget-object p0, p0, Llf/h;->U0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method
