.class public final Lta/m;
.super Lta/k;
.source "SourceFile"


# instance fields
.field public final d:I

.field public final e:I

.field public final f:I

.field public final g:I

.field public final h:I

.field public final i:I

.field public final j:I

.field public final k:I

.field public final l:I

.field public final m:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/common/utils/SupportedGridStyle;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p4, "supportedGridStyle"

    invoke-static {p5, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p5}, Lta/k;-><init>(Landroid/content/Context;Lcom/honeyspace/common/utils/SupportedGridStyle;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p4

    iget p4, p4, Landroid/content/res/Configuration;->orientation:I

    const/4 p5, 0x2

    if-ne p4, p5, :cond_0

    const/4 p4, 0x1

    goto :goto_0

    :cond_0
    const/4 p4, 0x0

    :goto_0
    const p5, 0x7f0902a1

    invoke-virtual {p0, p5, p3}, Lta/k;->l(II)I

    move-result p5

    iput p5, p0, Lta/m;->d:I

    const p5, 0x7f09029d

    invoke-virtual {p0, p5, p2}, Lta/k;->l(II)I

    move-result p5

    iput p5, p0, Lta/m;->e:I

    if-eqz p4, :cond_1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p4, 0x7f0706a9

    invoke-virtual {p1, p4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    goto :goto_1

    :cond_1
    const p1, 0x7f090252

    invoke-virtual {p0, p1, p3}, Lta/k;->l(II)I

    move-result p1

    :goto_1
    iput p1, p0, Lta/m;->f:I

    const p1, 0x7f090267

    invoke-virtual {p0, p1, p2}, Lta/k;->l(II)I

    move-result p1

    iput p1, p0, Lta/m;->g:I

    const p1, 0x7f090263

    invoke-virtual {p0, p1, p3}, Lta/k;->l(II)I

    move-result p1

    iput p1, p0, Lta/m;->h:I

    const p1, 0x7f09026b

    invoke-virtual {p0, p1, p3}, Lta/k;->l(II)I

    move-result p1

    iput p1, p0, Lta/m;->i:I

    const/16 p1, 0x51

    iput p1, p0, Lta/m;->j:I

    const/4 p1, -0x1

    iput p1, p0, Lta/m;->k:I

    const p1, 0x7f090279

    invoke-virtual {p0, p1, p3}, Lta/k;->l(II)I

    move-result p1

    iput p1, p0, Lta/m;->l:I

    const p1, 0x7f09026d

    invoke-virtual {p0, p1, p2}, Lta/k;->l(II)I

    move-result p1

    iput p1, p0, Lta/m;->m:I

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final b()I
    .locals 0

    iget p0, p0, Lta/m;->j:I

    return p0
.end method

.method public final c()I
    .locals 0

    iget p0, p0, Lta/m;->m:I

    return p0
.end method

.method public final d()I
    .locals 0

    iget p0, p0, Lta/m;->l:I

    return p0
.end method

.method public final e()I
    .locals 0

    iget p0, p0, Lta/m;->k:I

    return p0
.end method

.method public final f()I
    .locals 0

    iget p0, p0, Lta/m;->f:I

    return p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Lta/m;->h:I

    return p0
.end method

.method public final h()I
    .locals 0

    iget p0, p0, Lta/m;->g:I

    return p0
.end method

.method public final i()I
    .locals 0

    iget p0, p0, Lta/m;->i:I

    return p0
.end method

.method public final j()I
    .locals 0

    iget p0, p0, Lta/m;->e:I

    return p0
.end method

.method public final k()I
    .locals 0

    iget p0, p0, Lta/m;->d:I

    return p0
.end method
