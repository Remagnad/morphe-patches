.class public final Llf/u;
.super Llf/z;
.source "SourceFile"


# instance fields
.field public final b1:I

.field public final c1:I

.field public final d1:Lmm/j;

.field public final e1:Lmm/j;

.field public final f1:I

.field public final g1:Lmm/j;

.field public final h1:I

.field public final i1:Lmm/j;

.field public final j1:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarUtil"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Llf/z;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    invoke-virtual {p3, p1}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getTaskbarHeight(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Llf/u;->b1:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result p2

    sub-int/2addr p2, p1

    iput p2, p0, Llf/u;->c1:I

    new-instance p1, Llf/t;

    const/4 p3, 0x3

    invoke-direct {p1, p0, p3}, Llf/t;-><init>(Llf/u;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/u;->d1:Lmm/j;

    sget-object p1, Lf9/y1;->H:Lf9/y1;

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/u;->e1:Lmm/j;

    const p1, 0x7f09020a

    invoke-virtual {p0, p1, p2}, Llf/r;->P(II)I

    move-result p1

    iput p1, p0, Llf/u;->f1:I

    new-instance p1, Llf/t;

    const/4 p3, 0x0

    invoke-direct {p1, p0, p3}, Llf/t;-><init>(Llf/u;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/u;->g1:Lmm/j;

    const p1, 0x7f090135

    invoke-virtual {p0, p1, p2}, Llf/r;->P(II)I

    move-result p1

    iput p1, p0, Llf/u;->h1:I

    new-instance p1, Llf/t;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Llf/t;-><init>(Llf/u;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/u;->i1:Lmm/j;

    new-instance p1, Llf/t;

    const/4 p2, 0x2

    invoke-direct {p1, p0, p2}, Llf/t;-><init>(Llf/u;I)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Llf/u;->j1:Lmm/j;

    return-void
.end method


# virtual methods
.method public final A()I
    .locals 0

    iget-object p0, p0, Llf/u;->i1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final C()I
    .locals 0

    iget p0, p0, Llf/u;->h1:I

    return p0
.end method

.method public final R()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Llf/u;->j1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Point;

    return-object p0
.end method

.method public final S()I
    .locals 0

    iget-object p0, p0, Llf/u;->d1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final T()I
    .locals 0

    iget-object p0, p0, Llf/u;->e1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final f()I
    .locals 0

    iget-object p0, p0, Llf/u;->g1:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final i()I
    .locals 0

    iget p0, p0, Llf/u;->f1:I

    return p0
.end method

.method public final j()I
    .locals 0

    iget p0, p0, Llf/u;->c1:I

    return p0
.end method
