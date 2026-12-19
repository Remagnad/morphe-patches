.class public Lsb/c;
.super Lsb/f;
.source "SourceFile"


# instance fields
.field public final A:I

.field public final B:I

.field public final w:I

.field public final x:I

.field public final y:I

.field public final z:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lsb/f;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    iget p1, p0, Lsb/f;->c:I

    const p2, 0x7f0901ae

    invoke-virtual {p0, p2, p1}, Lsb/f;->m(II)I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lsb/c;->w:I

    iget p2, p0, Lsb/f;->d:I

    const v0, 0x7f0901be

    invoke-virtual {p0, v0, p2}, Lsb/f;->m(II)I

    move-result p2

    iput p2, p0, Lsb/c;->x:I

    iget p2, p0, Lsb/f;->c:I

    const v0, 0x7f09023d

    invoke-virtual {p0, v0, p2}, Lsb/f;->m(II)I

    move-result p2

    sub-int/2addr p2, p1

    iput p2, p0, Lsb/c;->y:I

    iget p1, p0, Lsb/f;->d:I

    const p2, 0x7f0901b6

    invoke-virtual {p0, p2, p1}, Lsb/f;->m(II)I

    move-result p1

    iput p1, p0, Lsb/c;->z:I

    iget p1, p0, Lsb/f;->d:I

    const p2, 0x7f0901ba

    invoke-virtual {p0, p2, p1}, Lsb/f;->m(II)I

    move-result p1

    iput p1, p0, Lsb/c;->A:I

    iget p1, p0, Lsb/f;->d:I

    const p2, 0x7f0901b2

    invoke-virtual {p0, p2, p1}, Lsb/f;->m(II)I

    move-result p1

    iput p1, p0, Lsb/c;->B:I

    return-void
.end method


# virtual methods
.method public final d()I
    .locals 0

    iget p0, p0, Lsb/c;->w:I

    return p0
.end method

.method public final e()I
    .locals 0

    iget p0, p0, Lsb/c;->B:I

    return p0
.end method

.method public final f()I
    .locals 0

    iget p0, p0, Lsb/c;->z:I

    return p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Lsb/c;->A:I

    return p0
.end method

.method public j()I
    .locals 0

    iget p0, p0, Lsb/c;->x:I

    return p0
.end method

.method public final k()I
    .locals 0

    iget p0, p0, Lsb/c;->y:I

    return p0
.end method
