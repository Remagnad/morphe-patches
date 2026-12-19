.class public Lha/a0;
.super Lha/n;
.source "SourceFile"


# instance fields
.field public final C:I

.field public final D:I

.field public final E:I

.field public final F:I

.field public final G:I

.field public final H:F

.field public final I:I

.field public final J:I

.field public final K:I

.field public final L:F

.field public final M:F

.field public final N:I

.field public final O:I

.field public final P:Lmm/j;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;)V
    .locals 8

    const/4 v7, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 1
    invoke-direct/range {v0 .. v7}, Lha/a0;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cellLayoutStyleInfo"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct/range {p0 .. p7}, Lha/n;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;I)V

    const p5, 0x7f090029

    .line 3
    invoke-virtual {p0, p5, p2}, Lha/n;->J(II)I

    move-result p2

    iput p2, p0, Lha/a0;->C:I

    .line 4
    invoke-virtual {p0}, Lha/a0;->i()I

    move-result p2

    iput p2, p0, Lha/a0;->D:I

    const p2, 0x7f090020

    .line 5
    invoke-virtual {p0, p2, p3}, Lha/n;->J(II)I

    move-result p2

    iput p2, p0, Lha/a0;->E:I

    .line 6
    iput p3, p0, Lha/a0;->F:I

    const p2, 0x7f090023

    .line 7
    invoke-virtual {p0, p2, p3}, Lha/n;->J(II)I

    move-result p2

    iput p2, p0, Lha/a0;->G:I

    const p2, 0x7f090026

    .line 8
    invoke-virtual {p0, p2, p3}, Lha/n;->J(II)I

    move-result p2

    int-to-float p2, p2

    .line 9
    invoke-virtual {p4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object p4

    iget p4, p4, Landroid/graphics/Insets;->bottom:I

    int-to-float p4, p4

    add-float/2addr p2, p4

    neg-float p2, p2

    .line 10
    iput p2, p0, Lha/a0;->H:F

    .line 11
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p4, 0x7f070ba7

    invoke-virtual {p2, p4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lha/a0;->I:I

    const p2, 0x7f0702c6

    .line 12
    invoke-virtual {p0, p2}, Lha/n;->I(I)I

    move-result p2

    iput p2, p0, Lha/a0;->J:I

    const p2, 0x7f0702c3

    .line 13
    invoke-virtual {p0, p2}, Lha/n;->I(I)I

    move-result p2

    iput p2, p0, Lha/a0;->K:I

    const p2, 0x7f0706ab

    .line 14
    invoke-virtual {p0, p2}, Lha/n;->H(I)Landroid/util/TypedValue;

    move-result-object p2

    invoke-virtual {p2}, Landroid/util/TypedValue;->getFloat()F

    move-result p2

    iput p2, p0, Lha/a0;->L:F

    const p2, 0x7f090284

    .line 15
    invoke-virtual {p0, p2, p3}, Lha/n;->J(II)I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lha/a0;->M:F

    .line 16
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0700f0

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lha/a0;->N:I

    const p1, 0x7f09027a

    .line 17
    invoke-virtual {p0, p1, p3}, Lha/n;->J(II)I

    move-result p1

    iput p1, p0, Lha/a0;->O:I

    .line 18
    new-instance p1, Lha/z;

    const/4 p2, 0x0

    invoke-direct {p1, p3, p2, p0}, Lha/z;-><init>(IILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/a0;->P:Lmm/j;

    return-void
.end method


# virtual methods
.method public final B()I
    .locals 0

    iget p0, p0, Lha/a0;->G:I

    return p0
.end method

.method public K()I
    .locals 0

    iget p0, p0, Lha/a0;->I:I

    return p0
.end method

.method public a()F
    .locals 0

    iget p0, p0, Lha/a0;->H:F

    return p0
.end method

.method public final c()I
    .locals 0

    iget p0, p0, Lha/a0;->N:I

    return p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Lha/a0;->F:I

    return p0
.end method

.method public h()I
    .locals 0

    iget p0, p0, Lha/a0;->E:I

    return p0
.end method

.method public i()I
    .locals 0

    iget p0, p0, Lha/a0;->C:I

    return p0
.end method

.method public j()I
    .locals 0

    iget p0, p0, Lha/a0;->D:I

    return p0
.end method

.method public n()I
    .locals 0

    iget p0, p0, Lha/a0;->O:I

    return p0
.end method

.method public r()F
    .locals 0

    iget p0, p0, Lha/a0;->M:F

    return p0
.end method

.method public s()I
    .locals 0

    iget-object p0, p0, Lha/a0;->P:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public u()F
    .locals 0

    iget p0, p0, Lha/a0;->L:F

    return p0
.end method

.method public final y()I
    .locals 0

    iget p0, p0, Lha/a0;->K:I

    return p0
.end method

.method public final z()I
    .locals 0

    iget p0, p0, Lha/a0;->J:I

    return p0
.end method
