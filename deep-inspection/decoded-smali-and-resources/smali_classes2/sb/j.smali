.class public Lsb/j;
.super Lsb/f;
.source "SourceFile"


# instance fields
.field public final A:I

.field public final B:Lmm/j;

.field public final C:I

.field public final D:I

.field public final E:Lmm/j;

.field public final F:Lmm/j;

.field public final G:Lmm/j;

.field public final w:I

.field public final x:I

.field public final y:Lmm/j;

.field public final z:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lsb/f;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getScreenSizeIncludeCutout()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->x:I

    iput v0, p0, Lsb/j;->w:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getScreenSizeIncludeCutout()Landroid/graphics/Point;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Point;->y:I

    iput v1, p0, Lsb/j;->x:I

    new-instance v1, Lha/c0;

    const/4 v2, 0x2

    invoke-direct {v1, p2, v2}, Lha/c0;-><init>(Lcom/honeyspace/common/ui/window/WindowBounds;I)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, p0, Lsb/j;->y:Lmm/j;

    new-instance v1, Lha/c0;

    const/4 v3, 0x3

    invoke-direct {v1, p2, v3}, Lha/c0;-><init>(Lcom/honeyspace/common/ui/window/WindowBounds;I)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lsb/j;->z:Lmm/j;

    const p2, 0x7f0901af

    invoke-virtual {p0, p2, v0}, Lsb/f;->m(II)I

    move-result p2

    div-int/2addr p2, v2

    iput p2, p0, Lsb/j;->A:I

    new-instance v1, Lsb/i;

    invoke-direct {v1, p0, v3}, Lsb/i;-><init>(Lsb/j;I)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, p0, Lsb/j;->B:Lmm/j;

    const v1, 0x7f09023e

    invoke-virtual {p0, v1, v0}, Lsb/f;->m(II)I

    move-result v0

    sub-int/2addr v0, p2

    iput v0, p0, Lsb/j;->C:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f070516

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    sget-object p2, Lcom/honeyspace/ui/common/FontScaleMapper;->INSTANCE:Lcom/honeyspace/ui/common/FontScaleMapper;

    iget-object v0, p0, Lsb/f;->a:Landroid/content/Context;

    invoke-virtual {p2, v0}, Lcom/honeyspace/ui/common/FontScaleMapper;->getScaleValue(Landroid/content/Context;)F

    move-result p2

    mul-float/2addr p2, p1

    float-to-int p1, p2

    iput p1, p0, Lsb/j;->D:I

    new-instance p1, Lsb/i;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lsb/i;-><init>(Lsb/j;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lsb/j;->E:Lmm/j;

    new-instance p1, Lsb/i;

    invoke-direct {p1, p0, v2}, Lsb/i;-><init>(Lsb/j;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lsb/j;->F:Lmm/j;

    new-instance p1, Lsb/i;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lsb/i;-><init>(Lsb/j;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lsb/j;->G:Lmm/j;

    return-void
.end method


# virtual methods
.method public b()I
    .locals 0

    iget p0, p0, Lsb/j;->x:I

    return p0
.end method

.method public final c()I
    .locals 0

    iget-object p0, p0, Lsb/j;->y:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final d()I
    .locals 0

    iget p0, p0, Lsb/j;->A:I

    return p0
.end method

.method public final e()I
    .locals 0

    iget-object p0, p0, Lsb/j;->E:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final f()I
    .locals 0

    iget-object p0, p0, Lsb/j;->G:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final g()I
    .locals 0

    iget-object p0, p0, Lsb/j;->F:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final h()I
    .locals 0

    iget p0, p0, Lsb/j;->D:I

    return p0
.end method

.method public final j()I
    .locals 0

    iget-object p0, p0, Lsb/j;->B:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final k()I
    .locals 0

    iget p0, p0, Lsb/j;->C:I

    return p0
.end method

.method public final l()I
    .locals 0

    iget-object p0, p0, Lsb/j;->z:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final n()I
    .locals 0

    iget p0, p0, Lsb/j;->w:I

    return p0
.end method
