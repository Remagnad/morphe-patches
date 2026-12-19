.class public Lyb/j;
.super Lyb/f;
.source "SourceFile"


# instance fields
.field public final g:Lmm/j;

.field public final h:Lmm/j;

.field public final i:Lmm/j;

.field public final j:I

.field public final k:I

.field public final l:I

.field public final m:I

.field public final n:I

.field public final o:I

.field public final p:Lmm/j;

.field public final q:Lmm/j;

.field public final r:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lyb/f;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    new-instance p2, Lyb/i;

    const/4 v0, 0x5

    invoke-direct {p2, p0, v0}, Lyb/i;-><init>(Lyb/j;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lyb/j;->g:Lmm/j;

    new-instance p2, Lyb/i;

    const/4 v0, 0x4

    invoke-direct {p2, p0, v0}, Lyb/i;-><init>(Lyb/j;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lyb/j;->h:Lmm/j;

    new-instance p2, Lyb/i;

    const/4 v0, 0x3

    invoke-direct {p2, p0, v0}, Lyb/i;-><init>(Lyb/j;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lyb/j;->i:Lmm/j;

    iget p2, p0, Lyb/f;->b:I

    const v0, 0x7f090258

    invoke-virtual {p0, v0, p2}, Lyb/f;->p(II)I

    move-result p2

    iput p2, p0, Lyb/j;->j:I

    iget p2, p0, Lyb/f;->c:I

    const v0, 0x7f090253

    invoke-virtual {p0, v0, p2}, Lyb/f;->p(II)I

    move-result p2

    iput p2, p0, Lyb/j;->k:I

    iget p2, p0, Lyb/f;->c:I

    const v0, 0x7f090268

    invoke-virtual {p0, v0, p2}, Lyb/f;->p(II)I

    move-result p2

    iput p2, p0, Lyb/j;->l:I

    iget p2, p0, Lyb/f;->b:I

    const v0, 0x7f09025c

    invoke-virtual {p0, v0, p2}, Lyb/f;->p(II)I

    move-result p2

    iput p2, p0, Lyb/j;->m:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    iget p2, p2, Landroid/content/res/Configuration;->orientation:I

    const/4 v0, 0x2

    if-ne p2, v0, :cond_0

    const p2, 0x800035

    goto :goto_0

    :cond_0
    const/16 p2, 0x51

    :goto_0
    iput p2, p0, Lyb/j;->n:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    if-ne p1, v0, :cond_1

    const/4 p1, -0x2

    goto :goto_1

    :cond_1
    const/4 p1, -0x1

    :goto_1
    iput p1, p0, Lyb/j;->o:I

    new-instance p1, Lyb/i;

    invoke-direct {p1, p0, v0}, Lyb/i;-><init>(Lyb/j;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lyb/j;->p:Lmm/j;

    new-instance p1, Lyb/i;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lyb/i;-><init>(Lyb/j;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lyb/j;->q:Lmm/j;

    new-instance p1, Lyb/i;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lyb/i;-><init>(Lyb/j;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lyb/j;->r:Lmm/j;

    return-void
.end method


# virtual methods
.method public b()I
    .locals 0

    iget-object p0, p0, Lyb/j;->r:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public c()I
    .locals 0

    iget p0, p0, Lyb/j;->n:I

    return p0
.end method

.method public d()I
    .locals 0

    iget-object p0, p0, Lyb/j;->q:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public e()I
    .locals 0

    iget-object p0, p0, Lyb/j;->p:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public f()I
    .locals 0

    iget p0, p0, Lyb/j;->o:I

    return p0
.end method

.method public g()I
    .locals 0

    iget-object p0, p0, Lyb/j;->i:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public h()I
    .locals 0

    iget p0, p0, Lyb/j;->k:I

    return p0
.end method

.method public i()I
    .locals 0

    iget p0, p0, Lyb/j;->j:I

    return p0
.end method

.method public j()I
    .locals 0

    iget p0, p0, Lyb/j;->m:I

    return p0
.end method

.method public k()I
    .locals 0

    iget p0, p0, Lyb/j;->l:I

    return p0
.end method

.method public n()I
    .locals 0

    iget-object p0, p0, Lyb/j;->h:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public o()I
    .locals 0

    iget-object p0, p0, Lyb/j;->g:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method
