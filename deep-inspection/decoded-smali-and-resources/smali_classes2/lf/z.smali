.class public Llf/z;
.super Llf/w;
.source "SourceFile"


# instance fields
.field public final A0:Lmm/j;

.field public final B0:Lmm/j;

.field public final C0:Lmm/j;

.field public final D0:Lmm/j;

.field public final E0:Lmm/j;

.field public final F0:F

.field public final G0:Lmm/j;

.field public final H0:Lmm/j;

.field public final I0:Lmm/j;

.field public final J0:Lmm/j;

.field public final K0:I

.field public final L0:I

.field public final M0:Lmm/j;

.field public final N0:Lmm/j;

.field public final O0:Lmm/j;

.field public final P0:Lmm/j;

.field public final Q0:Lmm/j;

.field public final R0:Lmm/j;

.field public final S0:Lmm/j;

.field public final T0:Lmm/j;

.field public final U0:F

.field public final V0:Lmm/j;

.field public final W0:Lmm/j;

.field public final X0:Lmm/j;

.field public final Y0:Lmm/j;

.field public final Z0:Lmm/j;

.field public final a1:Lmm/j;

.field public final u0:I

.field public final v0:I

.field public final w0:Lmm/j;

.field public final x0:Lmm/j;

.field public final y0:Lmm/j;

.field public final z0:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Llf/w;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getScreenSizeIncludeCutout()Landroid/graphics/Point;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Point;->x:I

    iput p1, p0, Llf/z;->u0:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getScreenSizeIncludeCutout()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->y:I

    iput v0, p0, Llf/z;->v0:I

    new-instance v0, Lha/c0;

    const/16 v1, 0xc

    invoke-direct {v0, p2, v1}, Lha/c0;-><init>(Lcom/honeyspace/common/ui/window/WindowBounds;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Llf/z;->w0:Lmm/j;

    new-instance v0, Lha/c0;

    const/16 v2, 0xd

    invoke-direct {v0, p2, v2}, Lha/c0;-><init>(Lcom/honeyspace/common/ui/window/WindowBounds;I)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/z;->x0:Lmm/j;

    const/16 p2, 0x17

    invoke-static {p0, p2}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/z;->y0:Lmm/j;

    const p2, 0x7f090136

    invoke-virtual {p0}, Llf/z;->j()I

    move-result v0

    invoke-virtual {p0, p2, v0}, Llf/r;->P(II)I

    move-result p2

    iput p2, p0, Llf/z;->z0:I

    const/4 p2, 0x4

    invoke-static {p0, p2}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/z;->A0:Lmm/j;

    const/4 p2, 0x0

    invoke-static {p0, p2}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/z;->B0:Lmm/j;

    const/4 p2, 0x1

    invoke-static {p0, p2}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/z;->C0:Lmm/j;

    const/4 p2, 0x2

    invoke-static {p0, p2}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/z;->D0:Lmm/j;

    const/4 p2, 0x3

    invoke-static {p0, p2}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/z;->E0:Lmm/j;

    const p2, 0x7f07051a

    invoke-virtual {p0, p2}, Llf/r;->N(I)Landroid/util/TypedValue;

    move-result-object p2

    invoke-virtual {p2}, Landroid/util/TypedValue;->getFloat()F

    move-result p2

    iput p2, p0, Llf/z;->F0:F

    const/16 p2, 0xa

    invoke-static {p0, p2}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/z;->G0:Lmm/j;

    const/16 p2, 0x8

    invoke-static {p0, p2}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/z;->H0:Lmm/j;

    const/16 p2, 0x9

    invoke-static {p0, p2}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/z;->I0:Lmm/j;

    const/16 p2, 0x10

    invoke-static {p0, p2}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Llf/z;->J0:Lmm/j;

    const p2, 0x7f09020b

    invoke-virtual {p0}, Llf/z;->j()I

    move-result v0

    invoke-virtual {p0, p2, v0}, Llf/r;->P(II)I

    move-result p2

    iput p2, p0, Llf/z;->K0:I

    const p2, 0x7f0901f4

    invoke-virtual {p0, p2, p1}, Llf/r;->P(II)I

    move-result p1

    iput p1, p0, Llf/z;->L0:I

    const/4 p1, 0x5

    invoke-static {p0, p1}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/z;->M0:Lmm/j;

    const/4 p1, 0x6

    invoke-static {p0, p1}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/z;->N0:Lmm/j;

    const/16 p1, 0xb

    invoke-static {p0, p1}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/z;->O0:Lmm/j;

    const/16 p1, 0x11

    invoke-static {p0, p1}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/z;->P0:Lmm/j;

    invoke-static {p0, v2}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/z;->Q0:Lmm/j;

    const/16 p1, 0xe

    invoke-static {p0, p1}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/z;->R0:Lmm/j;

    invoke-static {p0, v1}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/z;->S0:Lmm/j;

    const/16 p1, 0xf

    invoke-static {p0, p1}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/z;->T0:Lmm/j;

    const p1, 0x7f0706b0

    invoke-virtual {p0, p1}, Llf/r;->N(I)Landroid/util/TypedValue;

    move-result-object p1

    invoke-virtual {p1}, Landroid/util/TypedValue;->getFloat()F

    move-result p1

    iput p1, p0, Llf/z;->U0:F

    const/16 p1, 0x12

    invoke-static {p0, p1}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/z;->V0:Lmm/j;

    const/16 p1, 0x13

    invoke-static {p0, p1}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/z;->W0:Lmm/j;

    const/16 p1, 0x15

    invoke-static {p0, p1}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/z;->X0:Lmm/j;

    const/16 p1, 0x14

    invoke-static {p0, p1}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/z;->Y0:Lmm/j;

    const/16 p1, 0x16

    invoke-static {p0, p1}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/z;->Z0:Lmm/j;

    const/4 p1, 0x7

    invoke-static {p0, p1}, Li4/e;->q(Llf/z;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/z;->a1:Lmm/j;

    return-void
.end method


# virtual methods
.method public A()I
    .locals 0

    iget-object p0, p0, Llf/z;->Q0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final B()I
    .locals 0

    iget-object p0, p0, Llf/z;->R0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public C()I
    .locals 0

    iget p0, p0, Llf/z;->z0:I

    return p0
.end method

.method public final D()I
    .locals 0

    iget-object p0, p0, Llf/z;->T0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final E()I
    .locals 0

    iget-object p0, p0, Llf/z;->J0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final F()I
    .locals 0

    iget-object p0, p0, Llf/z;->P0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final G()I
    .locals 0

    iget-object p0, p0, Llf/z;->x0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final H()I
    .locals 0

    iget-object p0, p0, Llf/z;->V0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final I()I
    .locals 0

    iget-object p0, p0, Llf/z;->W0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final J()I
    .locals 0

    iget-object p0, p0, Llf/z;->Y0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final L()I
    .locals 0

    iget-object p0, p0, Llf/z;->X0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final M()I
    .locals 0

    iget-object p0, p0, Llf/z;->Z0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final Q()I
    .locals 0

    iget p0, p0, Llf/z;->u0:I

    return p0
.end method

.method public T()I
    .locals 0

    iget-object p0, p0, Llf/z;->y0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final a()I
    .locals 0

    iget-object p0, p0, Llf/z;->B0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final c()I
    .locals 0

    iget-object p0, p0, Llf/z;->C0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final d()I
    .locals 0

    iget-object p0, p0, Llf/z;->D0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final e()I
    .locals 0

    iget-object p0, p0, Llf/z;->E0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public f()I
    .locals 0

    iget-object p0, p0, Llf/z;->A0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Llf/z;->L0:I

    return p0
.end method

.method public i()I
    .locals 0

    iget p0, p0, Llf/z;->K0:I

    return p0
.end method

.method public j()I
    .locals 0

    iget p0, p0, Llf/z;->v0:I

    return p0
.end method

.method public final k()F
    .locals 0

    iget p0, p0, Llf/z;->U0:F

    return p0
.end method

.method public final l()I
    .locals 0

    iget-object p0, p0, Llf/z;->M0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final m()I
    .locals 0

    iget-object p0, p0, Llf/z;->N0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final n()I
    .locals 0

    iget-object p0, p0, Llf/z;->w0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final p()I
    .locals 0

    iget-object p0, p0, Llf/z;->a1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final q()I
    .locals 0

    iget-object p0, p0, Llf/z;->H0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final r()I
    .locals 0

    iget-object p0, p0, Llf/z;->I0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final t()F
    .locals 0

    iget p0, p0, Llf/z;->F0:F

    return p0
.end method

.method public final w()I
    .locals 0

    iget-object p0, p0, Llf/z;->G0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final y()I
    .locals 0

    iget-object p0, p0, Llf/z;->O0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final z()I
    .locals 0

    iget-object p0, p0, Llf/z;->S0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method
