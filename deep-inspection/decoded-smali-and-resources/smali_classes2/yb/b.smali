.class public final Lyb/b;
.super Lyb/j;
.source "SourceFile"


# instance fields
.field public final A:Lmm/j;

.field public final B:Lmm/j;

.field public final s:Lmm/j;

.field public final t:Lmm/j;

.field public final u:Lmm/j;

.field public final v:I

.field public final w:I

.field public final x:I

.field public final y:I

.field public final z:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lyb/j;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    new-instance p1, Lyb/a;

    const/4 p2, 0x5

    invoke-direct {p1, p0, p2}, Lyb/a;-><init>(Lyb/b;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lyb/b;->s:Lmm/j;

    new-instance p1, Lyb/a;

    const/4 p2, 0x4

    invoke-direct {p1, p0, p2}, Lyb/a;-><init>(Lyb/b;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lyb/b;->t:Lmm/j;

    new-instance p1, Lyb/a;

    const/4 p2, 0x3

    invoke-direct {p1, p0, p2}, Lyb/a;-><init>(Lyb/b;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lyb/b;->u:Lmm/j;

    iget p1, p0, Lyb/f;->b:I

    const p2, 0x7f090259

    invoke-virtual {p0, p2, p1}, Lyb/f;->p(II)I

    move-result p1

    iput p1, p0, Lyb/b;->v:I

    iget p1, p0, Lyb/f;->c:I

    const p2, 0x7f090254

    invoke-virtual {p0, p2, p1}, Lyb/f;->p(II)I

    move-result p1

    iput p1, p0, Lyb/b;->w:I

    iget p1, p0, Lyb/f;->b:I

    const p2, 0x7f09025d

    invoke-virtual {p0, p2, p1}, Lyb/f;->p(II)I

    move-result p1

    iput p1, p0, Lyb/b;->x:I

    iget p1, p0, Lyb/f;->c:I

    const p2, 0x7f090269

    invoke-virtual {p0, p2, p1}, Lyb/f;->p(II)I

    move-result p1

    iput p1, p0, Lyb/b;->y:I

    new-instance p1, Lyb/a;

    const/4 p2, 0x2

    invoke-direct {p1, p0, p2}, Lyb/a;-><init>(Lyb/b;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lyb/b;->z:Lmm/j;

    new-instance p1, Lyb/a;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lyb/a;-><init>(Lyb/b;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lyb/b;->A:Lmm/j;

    new-instance p1, Lyb/a;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lyb/a;-><init>(Lyb/b;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lyb/b;->B:Lmm/j;

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 0

    iget-object p0, p0, Lyb/b;->B:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final d()I
    .locals 0

    iget-object p0, p0, Lyb/b;->A:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final e()I
    .locals 0

    iget-object p0, p0, Lyb/b;->z:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final g()I
    .locals 0

    iget-object p0, p0, Lyb/b;->u:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final h()I
    .locals 0

    iget p0, p0, Lyb/b;->w:I

    return p0
.end method

.method public final i()I
    .locals 0

    iget p0, p0, Lyb/b;->v:I

    return p0
.end method

.method public final j()I
    .locals 0

    iget p0, p0, Lyb/b;->x:I

    return p0
.end method

.method public final k()I
    .locals 0

    iget p0, p0, Lyb/b;->y:I

    return p0
.end method

.method public final n()I
    .locals 0

    iget-object p0, p0, Lyb/b;->t:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final o()I
    .locals 0

    iget-object p0, p0, Lyb/b;->s:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method
