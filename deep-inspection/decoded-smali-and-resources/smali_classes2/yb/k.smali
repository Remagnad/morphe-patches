.class public Lyb/k;
.super Lyb/f;
.source "SourceFile"


# instance fields
.field public final g:I

.field public final h:Lmm/j;

.field public final i:Lmm/j;

.field public final j:I

.field public final k:I

.field public final l:I

.field public final m:I

.field public final n:I

.field public final o:I

.field public final p:I

.field public final q:I

.field public final r:Lmm/j;

.field public final s:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lyb/f;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getScreenSizeIncludeCutout()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->x:I

    iput v0, p0, Lyb/k;->g:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getScreenSizeIncludeCutout()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->y:I

    new-instance v2, Lha/c0;

    const/4 v3, 0x7

    invoke-direct {v2, p2, v3}, Lha/c0;-><init>(Lcom/honeyspace/common/ui/window/WindowBounds;I)V

    invoke-static {v2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v2

    iput-object v2, p0, Lyb/k;->h:Lmm/j;

    new-instance v2, Lha/c0;

    const/16 v3, 0x8

    invoke-direct {v2, p2, v3}, Lha/c0;-><init>(Lcom/honeyspace/common/ui/window/WindowBounds;I)V

    invoke-static {v2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lyb/k;->i:Lmm/j;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    iget p2, p2, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x2

    if-ne p2, v2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0706a9

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    goto :goto_1

    :cond_1
    const p1, 0x7f090252

    invoke-virtual {p0, p1, v1}, Lyb/f;->p(II)I

    move-result p1

    :goto_1
    iput p1, p0, Lyb/k;->j:I

    const p1, 0x7f0902a1

    invoke-virtual {p0, p1, v1}, Lyb/f;->p(II)I

    move-result p1

    iput p1, p0, Lyb/k;->k:I

    const p1, 0x7f09029d

    invoke-virtual {p0, p1, v0}, Lyb/f;->p(II)I

    move-result p1

    iput p1, p0, Lyb/k;->l:I

    const p1, 0x7f09025b

    invoke-virtual {p0, p1, v0}, Lyb/f;->p(II)I

    move-result p1

    iput p1, p0, Lyb/k;->m:I

    const p1, 0x7f090257

    invoke-virtual {p0, p1, v1}, Lyb/f;->p(II)I

    move-result p1

    iput p1, p0, Lyb/k;->n:I

    const p1, 0x7f09026b

    invoke-virtual {p0, p1, v1}, Lyb/f;->p(II)I

    move-result p1

    iput p1, p0, Lyb/k;->o:I

    const/16 p1, 0x51

    iput p1, p0, Lyb/k;->p:I

    const/4 p1, -0x1

    iput p1, p0, Lyb/k;->q:I

    new-instance p1, Lr9/b;

    const/16 p2, 0x1b

    invoke-direct {p1, p2, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lyb/k;->r:Lmm/j;

    const p1, 0x7f090279

    invoke-virtual {p0, p1, v1}, Lyb/f;->p(II)I

    move-result p1

    iput p1, p0, Lyb/k;->s:I

    return-void
.end method


# virtual methods
.method public final c()I
    .locals 0

    iget p0, p0, Lyb/k;->p:I

    return p0
.end method

.method public final d()I
    .locals 0

    iget-object p0, p0, Lyb/k;->r:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final e()I
    .locals 0

    iget p0, p0, Lyb/k;->s:I

    return p0
.end method

.method public final f()I
    .locals 0

    iget p0, p0, Lyb/k;->q:I

    return p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Lyb/k;->j:I

    return p0
.end method

.method public final h()I
    .locals 0

    iget p0, p0, Lyb/k;->n:I

    return p0
.end method

.method public final i()I
    .locals 0

    iget p0, p0, Lyb/k;->m:I

    return p0
.end method

.method public final j()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final k()I
    .locals 0

    iget p0, p0, Lyb/k;->o:I

    return p0
.end method

.method public final l()I
    .locals 0

    iget-object p0, p0, Lyb/k;->h:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final m()I
    .locals 0

    iget-object p0, p0, Lyb/k;->i:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final n()I
    .locals 0

    iget p0, p0, Lyb/k;->l:I

    return p0
.end method

.method public final o()I
    .locals 0

    iget p0, p0, Lyb/k;->k:I

    return p0
.end method
