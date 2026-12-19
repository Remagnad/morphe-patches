.class public final Lha/s;
.super Lha/d0;
.source "SourceFile"


# instance fields
.field public final X:Lcom/honeyspace/ui/common/util/TaskbarUtil;

.field public final Y:F

.field public final Z:F

.field public final a0:I

.field public final b0:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cellLayoutStyleInfo"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarUtil"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p6}, Lha/d0;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;)V

    iput-object p7, p0, Lha/s;->X:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    const p1, 0x7f090028

    invoke-virtual {p0, p1, p3}, Lha/n;->J(II)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0}, Lha/s;->G()I

    move-result p2

    int-to-float p2, p2

    add-float/2addr p1, p2

    neg-float p1, p1

    iput p1, p0, Lha/s;->Y:F

    const p1, 0x7f090288

    invoke-virtual {p0, p1, p3}, Lha/n;->J(II)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lha/s;->Z:F

    const p1, 0x7f090022

    invoke-virtual {p0, p1, p3}, Lha/n;->J(II)I

    move-result p1

    invoke-virtual {p0}, Lha/s;->G()I

    move-result p2

    add-int/2addr p2, p1

    invoke-virtual {p4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr p2, p1

    iput p2, p0, Lha/s;->a0:I

    new-instance p1, Lr9/b;

    const/4 p2, 0x5

    invoke-direct {p1, p2, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lha/s;->b0:Lmm/j;

    return-void
.end method


# virtual methods
.method public final G()I
    .locals 1

    iget-object v0, p0, Lha/s;->X:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    iget-object p0, p0, Lha/n;->a:Landroid/content/Context;

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getTaskbarHeight(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method public final a()F
    .locals 0

    iget p0, p0, Lha/s;->Y:F

    return p0
.end method

.method public final e()I
    .locals 3

    iget v0, p0, Lha/n;->c:I

    add-int/lit8 v0, v0, 0x0

    iget v1, p0, Lha/s;->a0:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Lha/n;->d:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Insets;->top:I

    sub-int/2addr v0, v2

    iget v2, p0, Lha/n;->n:I

    sub-int/2addr v0, v2

    iget v2, p0, Lha/n;->o:I

    sub-int/2addr v0, v2

    invoke-virtual {p0}, Lha/s;->G()I

    move-result p0

    add-int/2addr p0, v0

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr p0, v0

    return p0
.end method

.method public final h()I
    .locals 0

    iget p0, p0, Lha/s;->a0:I

    return p0
.end method

.method public final p()I
    .locals 3

    iget-object v0, p0, Lha/n;->d:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Insets;->top:I

    iget v2, p0, Lha/n;->c:I

    sub-int/2addr v2, v1

    invoke-virtual {p0}, Lha/d0;->k()I

    move-result v1

    invoke-virtual {p0, v1}, Lha/n;->q(I)I

    move-result v1

    sub-int/2addr v2, v1

    invoke-virtual {p0}, Lha/s;->G()I

    move-result p0

    add-int/2addr p0, v2

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr p0, v0

    return p0
.end method

.method public final r()F
    .locals 0

    iget p0, p0, Lha/s;->Z:F

    return p0
.end method

.method public final t()F
    .locals 0

    iget-object p0, p0, Lha/s;->b0:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    return p0
.end method
