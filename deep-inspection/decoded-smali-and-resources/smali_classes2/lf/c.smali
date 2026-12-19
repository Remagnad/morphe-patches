.class public final Llf/c;
.super Llf/r;
.source "SourceFile"


# instance fields
.field public final r0:I

.field public final s0:I

.field public final t0:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Llf/r;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    iget p1, p0, Llf/r;->b:I

    const p2, 0x7f09031f

    invoke-virtual {p0, p2, p1}, Llf/r;->P(II)I

    move-result p1

    iput p1, p0, Llf/c;->r0:I

    iget p1, p0, Llf/r;->c:I

    const p2, 0x7f090320

    invoke-virtual {p0, p2, p1}, Llf/r;->P(II)I

    move-result p1

    iput p1, p0, Llf/c;->s0:I

    iget p1, p0, Llf/r;->c:I

    const p2, 0x7f09031e

    invoke-virtual {p0, p2, p1}, Llf/r;->P(II)I

    move-result p1

    iput p1, p0, Llf/c;->t0:I

    return-void
.end method


# virtual methods
.method public final C()I
    .locals 0

    iget p0, p0, Llf/c;->t0:I

    return p0
.end method

.method public final S()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Llf/c;->r0:I

    return p0
.end method

.method public final i()I
    .locals 0

    iget p0, p0, Llf/c;->s0:I

    return p0
.end method
