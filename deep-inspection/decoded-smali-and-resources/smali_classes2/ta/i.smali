.class public final Lta/i;
.super Lta/j;
.source "SourceFile"


# instance fields
.field public final o:I

.field public final p:I

.field public final q:I

.field public final r:I

.field public final s:I

.field public final t:I

.field public final u:I

.field public final v:I

.field public final w:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/common/utils/SupportedGridStyle;)V
    .locals 8

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "supportedGridStyle"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v7, 0x1

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v7}, Lta/j;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/common/utils/SupportedGridStyle;I)V

    const p4, 0x7f09029f

    invoke-virtual {p0, p4, p3}, Lta/k;->l(II)I

    move-result p4

    iput p4, p0, Lta/i;->o:I

    const p4, 0x7f09029b

    invoke-virtual {p0, p4, p2}, Lta/k;->l(II)I

    move-result p4

    iput p4, p0, Lta/i;->p:I

    const p4, 0x7f090250

    invoke-virtual {p0, p4, p3}, Lta/k;->l(II)I

    move-result p4

    iput p4, p0, Lta/i;->q:I

    const p4, 0x7f090265

    invoke-virtual {p0, p4, p2}, Lta/k;->l(II)I

    move-result p4

    iput p4, p0, Lta/i;->r:I

    const p4, 0x7f090261

    invoke-virtual {p0, p4, p3}, Lta/k;->l(II)I

    move-result p4

    iput p4, p0, Lta/i;->s:I

    const p4, 0x7f090269

    invoke-virtual {p0, p4, p3}, Lta/k;->l(II)I

    move-result p3

    iput p3, p0, Lta/i;->t:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p3

    iget p3, p3, Landroid/content/res/Configuration;->orientation:I

    const/4 p4, 0x2

    if-ne p3, p4, :cond_0

    const p3, 0x800035

    goto :goto_0

    :cond_0
    const/16 p3, 0x51

    :goto_0
    iput p3, p0, Lta/i;->u:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    if-ne p1, p4, :cond_1

    const/4 p1, -0x2

    goto :goto_1

    :cond_1
    const/4 p1, -0x1

    :goto_1
    iput p1, p0, Lta/i;->v:I

    const p1, 0x7f090272

    invoke-virtual {p0, p1, p2}, Lta/k;->l(II)I

    move-result p1

    iput p1, p0, Lta/i;->w:I

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 0

    iget p0, p0, Lta/i;->u:I

    return p0
.end method

.method public final c()I
    .locals 0

    iget p0, p0, Lta/i;->w:I

    return p0
.end method

.method public final e()I
    .locals 0

    iget p0, p0, Lta/i;->v:I

    return p0
.end method

.method public final f()I
    .locals 0

    iget p0, p0, Lta/i;->q:I

    return p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Lta/i;->s:I

    return p0
.end method

.method public final h()I
    .locals 0

    iget p0, p0, Lta/i;->r:I

    return p0
.end method

.method public final i()I
    .locals 0

    iget p0, p0, Lta/i;->t:I

    return p0
.end method

.method public final j()I
    .locals 0

    iget p0, p0, Lta/i;->p:I

    return p0
.end method

.method public final k()I
    .locals 0

    iget p0, p0, Lta/i;->o:I

    return p0
.end method
