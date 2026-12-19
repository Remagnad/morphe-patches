.class public final Lwa/b;
.super Lwa/e;
.source "SourceFile"


# instance fields
.field public final n:I

.field public final o:I

.field public final p:I

.field public final q:I

.field public final r:I

.field public final s:F

.field public final t:F

.field public final u:I

.field public final v:F


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lwa/e;-><init>(Landroid/content/Context;II)V

    const v0, 0x7f0900ed

    invoke-virtual {p0, v0, p3}, Lwa/c;->l(II)I

    move-result v0

    iput v0, p0, Lwa/b;->n:I

    const v0, 0x7f090177

    invoke-virtual {p0, v0, p3}, Lwa/c;->l(II)I

    const p3, 0x7f070193

    invoke-virtual {p0, p3}, Lwa/c;->k(I)I

    move-result p3

    iput p3, p0, Lwa/b;->o:I

    const p3, 0x7f090096

    invoke-virtual {p0, p3, p2}, Lwa/c;->l(II)I

    move-result p3

    iput p3, p0, Lwa/b;->p:I

    const p3, 0x7f090093

    invoke-virtual {p0, p3, p2}, Lwa/c;->l(II)I

    iget-object p3, p0, Lwa/e;->b:Lmm/j;

    invoke-virtual {p3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {p3, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout(Landroid/content/Context;)Landroid/graphics/Insets;

    move-result-object p3

    iget p3, p3, Landroid/graphics/Insets;->bottom:I

    iput p3, p0, Lwa/b;->q:I

    iget-object p3, p0, Lwa/e;->b:Lmm/j;

    invoke-virtual {p3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {p3, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout(Landroid/content/Context;)Landroid/graphics/Insets;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Insets;->top:I

    iput p1, p0, Lwa/b;->r:I

    const p1, 0x7f070b5e

    invoke-virtual {p0, p1}, Lwa/c;->n(I)F

    move-result p1

    iput p1, p0, Lwa/b;->s:F

    const p1, 0x7f070b5b

    invoke-virtual {p0, p1}, Lwa/c;->n(I)F

    move-result p1

    iput p1, p0, Lwa/b;->t:F

    const p1, 0x7f090240

    invoke-virtual {p0, p1, p2}, Lwa/c;->l(II)I

    move-result p1

    iput p1, p0, Lwa/b;->u:I

    const p1, 0x7f070b61

    invoke-virtual {p0, p1}, Lwa/c;->n(I)F

    move-result p1

    iput p1, p0, Lwa/b;->v:F

    return-void
.end method


# virtual methods
.method public final a()F
    .locals 0

    iget p0, p0, Lwa/b;->t:F

    return p0
.end method

.method public final b()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final c()I
    .locals 0

    iget p0, p0, Lwa/b;->o:I

    return p0
.end method

.method public final d()F
    .locals 0

    iget p0, p0, Lwa/b;->s:F

    return p0
.end method

.method public final e()I
    .locals 0

    iget p0, p0, Lwa/b;->p:I

    return p0
.end method

.method public final f()I
    .locals 0

    iget p0, p0, Lwa/b;->n:I

    return p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Lwa/b;->q:I

    return p0
.end method

.method public final h()I
    .locals 0

    iget p0, p0, Lwa/b;->r:I

    return p0
.end method

.method public final i()I
    .locals 0

    iget p0, p0, Lwa/b;->u:I

    return p0
.end method

.method public final j()Ljava/lang/Float;
    .locals 0

    iget p0, p0, Lwa/b;->v:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method public final m()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
