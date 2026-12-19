.class public final Lsb/b;
.super Lsb/f;
.source "SourceFile"


# instance fields
.field public final w:I

.field public final x:I

.field public final y:I

.field public final z:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lsb/f;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    iget p1, p0, Lsb/f;->c:I

    const p2, 0x7f09023c

    invoke-virtual {p0, p2, p1}, Lsb/f;->m(II)I

    move-result p1

    iget p2, p0, Lsb/f;->i:I

    sub-int/2addr p1, p2

    iput p1, p0, Lsb/b;->w:I

    iget p1, p0, Lsb/f;->d:I

    const p2, 0x7f0901b5

    invoke-virtual {p0, p2, p1}, Lsb/f;->m(II)I

    move-result p1

    iput p1, p0, Lsb/b;->x:I

    iget p1, p0, Lsb/f;->d:I

    const p2, 0x7f0901b9

    invoke-virtual {p0, p2, p1}, Lsb/f;->m(II)I

    move-result p1

    iput p1, p0, Lsb/b;->y:I

    new-instance p1, Lr9/b;

    const/16 p2, 0x12

    invoke-direct {p1, p2, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lsb/b;->z:Lmm/j;

    return-void
.end method


# virtual methods
.method public final e()I
    .locals 0

    iget-object p0, p0, Lsb/b;->z:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public final f()I
    .locals 0

    iget p0, p0, Lsb/b;->x:I

    return p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Lsb/b;->y:I

    return p0
.end method

.method public final k()I
    .locals 0

    iget p0, p0, Lsb/b;->w:I

    return p0
.end method
