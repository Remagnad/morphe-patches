.class public Lta/j;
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

.field public final n:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/common/utils/SupportedGridStyle;I)V
    .locals 6

    const/4 v0, 0x1

    const/4 v1, -0x1

    const/16 v2, 0x51

    const-string v3, "supportedGridStyle"

    const-string v4, "windowBounds"

    const-string v5, "context"

    if-eq p6, v0, :cond_0

    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p4, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p5, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p5}, Lta/k;-><init>(Landroid/content/Context;Lcom/honeyspace/common/utils/SupportedGridStyle;)V

    const p1, 0x7f0902a0

    invoke-virtual {p0, p1, p3}, Lta/k;->l(II)I

    move-result p1

    iput p1, p0, Lta/j;->d:I

    const p1, 0x7f09029c

    invoke-virtual {p0, p1, p2}, Lta/k;->l(II)I

    move-result p1

    iput p1, p0, Lta/j;->e:I

    const p1, 0x7f090251

    invoke-virtual {p0, p1, p3}, Lta/k;->l(II)I

    move-result p1

    iput p1, p0, Lta/j;->f:I

    const p1, 0x7f090266

    invoke-virtual {p0, p1, p2}, Lta/k;->l(II)I

    move-result p1

    iput p1, p0, Lta/j;->g:I

    const p1, 0x7f090262

    invoke-virtual {p0, p1, p3}, Lta/k;->l(II)I

    move-result p1

    iput p1, p0, Lta/j;->h:I

    const p1, 0x7f09026a

    invoke-virtual {p0, p1, p3}, Lta/k;->l(II)I

    move-result p1

    iput p1, p0, Lta/j;->i:I

    iput v2, p0, Lta/j;->j:I

    iput v1, p0, Lta/j;->k:I

    const p1, 0x7f090278

    invoke-virtual {p0, p1, p3}, Lta/k;->l(II)I

    move-result p1

    iput p1, p0, Lta/j;->l:I

    const p1, 0x7f090273

    invoke-virtual {p0, p1, p2}, Lta/k;->l(II)I

    move-result p1

    iput p1, p0, Lta/j;->m:I

    return-void

    :cond_0
    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p4, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p5, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p5}, Lta/k;-><init>(Landroid/content/Context;Lcom/honeyspace/common/utils/SupportedGridStyle;)V

    const p4, 0x7f09029e

    invoke-virtual {p0, p4, p3}, Lta/k;->l(II)I

    move-result p4

    iput p4, p0, Lta/j;->d:I

    const p4, 0x7f09029a

    invoke-virtual {p0, p4, p2}, Lta/k;->l(II)I

    move-result p4

    iput p4, p0, Lta/j;->e:I

    const p4, 0x7f09024f

    invoke-virtual {p0, p4, p3}, Lta/k;->l(II)I

    move-result p4

    iput p4, p0, Lta/j;->f:I

    const p4, 0x7f090264

    invoke-virtual {p0, p4, p2}, Lta/k;->l(II)I

    move-result p4

    iput p4, p0, Lta/j;->g:I

    const p4, 0x7f090260

    invoke-virtual {p0, p4, p3}, Lta/k;->l(II)I

    move-result p4

    iput p4, p0, Lta/j;->h:I

    const p4, 0x7f090268

    invoke-virtual {p0, p4, p3}, Lta/k;->l(II)I

    move-result p4

    iput p4, p0, Lta/j;->i:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p4

    iget p4, p4, Landroid/content/res/Configuration;->orientation:I

    const/4 p5, 0x2

    if-ne p4, p5, :cond_1

    const v2, 0x800035

    :cond_1
    iput v2, p0, Lta/j;->j:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    if-ne p1, p5, :cond_2

    const/4 v1, -0x2

    :cond_2
    iput v1, p0, Lta/j;->k:I

    const p1, 0x7f090276

    invoke-virtual {p0, p1, p3}, Lta/k;->l(II)I

    move-result p1

    iput p1, p0, Lta/j;->l:I

    const p1, 0x7f090271

    invoke-virtual {p0, p1, p2}, Lta/k;->l(II)I

    move-result p1

    iput p1, p0, Lta/j;->m:I

    const p1, 0x7f090274

    invoke-virtual {p0, p1, p2}, Lta/k;->l(II)I

    move-result p1

    iput p1, p0, Lta/j;->n:I

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 0

    iget p0, p0, Lta/j;->n:I

    return p0
.end method

.method public b()I
    .locals 0

    iget p0, p0, Lta/j;->j:I

    return p0
.end method

.method public c()I
    .locals 0

    iget p0, p0, Lta/j;->m:I

    return p0
.end method

.method public final d()I
    .locals 0

    iget p0, p0, Lta/j;->l:I

    return p0
.end method

.method public e()I
    .locals 0

    iget p0, p0, Lta/j;->k:I

    return p0
.end method

.method public f()I
    .locals 0

    iget p0, p0, Lta/j;->f:I

    return p0
.end method

.method public g()I
    .locals 0

    iget p0, p0, Lta/j;->h:I

    return p0
.end method

.method public h()I
    .locals 0

    iget p0, p0, Lta/j;->g:I

    return p0
.end method

.method public i()I
    .locals 0

    iget p0, p0, Lta/j;->i:I

    return p0
.end method

.method public j()I
    .locals 0

    iget p0, p0, Lta/j;->e:I

    return p0
.end method

.method public k()I
    .locals 0

    iget p0, p0, Lta/j;->d:I

    return p0
.end method
