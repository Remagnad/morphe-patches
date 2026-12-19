.class public final Llf/k;
.super Llf/h;
.source "SourceFile"


# instance fields
.field public final V0:I

.field public final W0:I

.field public final X0:I

.field public final Y0:Lmm/j;

.field public final Z0:Lmm/j;

.field public final a1:Lmm/j;

.field public final b1:Lmm/j;

.field public final c1:Lmm/j;

.field public final d1:Lmm/j;

.field public final e1:Lmm/j;

.field public final f1:Lmm/j;

.field public final g1:Lmm/j;

.field public final h1:Lmm/j;

.field public final i1:Lmm/j;

.field public final j1:Lmm/j;

.field public final k1:Lmm/j;

.field public final l1:Lmm/j;

.field public final m1:Lmm/j;

.field public final n1:Lmm/j;

.field public final o1:Lmm/j;

.field public final p1:Lmm/j;

.field public final q1:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Llf/h;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    iget p1, p0, Llf/r;->c:I

    const p2, 0x7f090134

    invoke-virtual {p0, p2, p1}, Llf/r;->P(II)I

    move-result p1

    iput p1, p0, Llf/k;->V0:I

    iget p1, p0, Llf/r;->c:I

    const p2, 0x7f090207

    invoke-virtual {p0, p2, p1}, Llf/r;->P(II)I

    move-result p1

    iput p1, p0, Llf/k;->W0:I

    iget p1, p0, Llf/r;->b:I

    const p2, 0x7f0901f3

    invoke-virtual {p0, p2, p1}, Llf/r;->P(II)I

    move-result p1

    iput p1, p0, Llf/k;->X0:I

    new-instance p1, Llf/j;

    const/4 p2, 0x2

    invoke-direct {p1, p0, p2}, Llf/j;-><init>(Llf/k;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->Y0:Lmm/j;

    new-instance p1, Llf/j;

    const/4 p2, 0x3

    invoke-direct {p1, p0, p2}, Llf/j;-><init>(Llf/k;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->Z0:Lmm/j;

    new-instance p1, Llf/j;

    const/16 p2, 0x11

    invoke-direct {p1, p0, p2}, Llf/j;-><init>(Llf/k;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->a1:Lmm/j;

    new-instance p1, Llf/j;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Llf/j;-><init>(Llf/k;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->b1:Lmm/j;

    new-instance p1, Llf/j;

    const/4 p2, 0x4

    invoke-direct {p1, p0, p2}, Llf/j;-><init>(Llf/k;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->c1:Lmm/j;

    new-instance p1, Llf/j;

    const/4 p2, 0x5

    invoke-direct {p1, p0, p2}, Llf/j;-><init>(Llf/k;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->d1:Lmm/j;

    new-instance p1, Llf/j;

    const/16 p2, 0xb

    invoke-direct {p1, p0, p2}, Llf/j;-><init>(Llf/k;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->e1:Lmm/j;

    new-instance p1, Llf/j;

    const/16 p2, 0xc

    invoke-direct {p1, p0, p2}, Llf/j;-><init>(Llf/k;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->f1:Lmm/j;

    new-instance p1, Llf/j;

    const/16 p2, 0xd

    invoke-direct {p1, p0, p2}, Llf/j;-><init>(Llf/k;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->g1:Lmm/j;

    new-instance p1, Llf/j;

    const/16 p2, 0x10

    invoke-direct {p1, p0, p2}, Llf/j;-><init>(Llf/k;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->h1:Lmm/j;

    new-instance p1, Llf/j;

    const/4 p2, 0x7

    invoke-direct {p1, p0, p2}, Llf/j;-><init>(Llf/k;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->i1:Lmm/j;

    new-instance p1, Llf/j;

    const/16 p2, 0xf

    invoke-direct {p1, p0, p2}, Llf/j;-><init>(Llf/k;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->j1:Lmm/j;

    new-instance p1, Llf/j;

    const/4 p2, 0x6

    invoke-direct {p1, p0, p2}, Llf/j;-><init>(Llf/k;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->k1:Lmm/j;

    new-instance p1, Llf/j;

    const/16 p2, 0xe

    invoke-direct {p1, p0, p2}, Llf/j;-><init>(Llf/k;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->l1:Lmm/j;

    new-instance p1, Llf/j;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Llf/j;-><init>(Llf/k;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->m1:Lmm/j;

    new-instance p1, Llf/j;

    const/16 p2, 0xa

    invoke-direct {p1, p0, p2}, Llf/j;-><init>(Llf/k;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->n1:Lmm/j;

    new-instance p1, Llf/j;

    const/16 p2, 0x9

    invoke-direct {p1, p0, p2}, Llf/j;-><init>(Llf/k;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->o1:Lmm/j;

    new-instance p1, Llf/j;

    const/16 p2, 0x8

    invoke-direct {p1, p0, p2}, Llf/j;-><init>(Llf/k;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->p1:Lmm/j;

    sget-object p1, Lf9/y1;->E:Lf9/y1;

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/k;->q1:Lmm/j;

    return-void
.end method


# virtual methods
.method public final B()I
    .locals 0

    iget-object p0, p0, Llf/k;->o1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final C()I
    .locals 0

    iget p0, p0, Llf/k;->V0:I

    return p0
.end method

.method public final E()I
    .locals 0

    iget-object p0, p0, Llf/k;->n1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final H()I
    .locals 0

    iget-object p0, p0, Llf/k;->e1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final I()I
    .locals 0

    iget-object p0, p0, Llf/k;->f1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final J()I
    .locals 0

    iget-object p0, p0, Llf/k;->g1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final K()I
    .locals 0

    iget-object p0, p0, Llf/k;->l1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final L()I
    .locals 0

    iget-object p0, p0, Llf/k;->j1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final M()I
    .locals 0

    iget-object p0, p0, Llf/k;->h1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final R()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Llf/k;->a1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Point;

    return-object p0
.end method

.method public final b()I
    .locals 0

    iget-object p0, p0, Llf/k;->b1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final d()I
    .locals 0

    iget-object p0, p0, Llf/k;->m1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Llf/k;->X0:I

    return p0
.end method

.method public final i()I
    .locals 0

    iget p0, p0, Llf/k;->W0:I

    return p0
.end method

.method public final l()I
    .locals 0

    iget-object p0, p0, Llf/k;->Y0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final m()I
    .locals 0

    iget-object p0, p0, Llf/k;->Z0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final o()I
    .locals 0

    iget-object p0, p0, Llf/k;->q1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final q()I
    .locals 0

    iget-object p0, p0, Llf/k;->c1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final r()I
    .locals 0

    iget-object p0, p0, Llf/k;->d1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final x()I
    .locals 0

    iget-object p0, p0, Llf/k;->k1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final y()I
    .locals 0

    iget-object p0, p0, Llf/k;->i1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final z()I
    .locals 0

    iget-object p0, p0, Llf/k;->p1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method
