.class public Llf/w;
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

    const p1, 0x7f090132

    invoke-virtual {p0}, Llf/r;->j()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Llf/r;->P(II)I

    move-result p1

    iput p1, p0, Llf/w;->r0:I

    const p1, 0x7f0901f0

    invoke-virtual {p0}, Llf/r;->Q()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Llf/r;->P(II)I

    move-result p1

    iput p1, p0, Llf/w;->s0:I

    const p1, 0x7f090203

    invoke-virtual {p0}, Llf/r;->j()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Llf/r;->P(II)I

    move-result p1

    iput p1, p0, Llf/w;->t0:I

    return-void
.end method


# virtual methods
.method public C()I
    .locals 0

    iget p0, p0, Llf/w;->r0:I

    return p0
.end method

.method public g()I
    .locals 0

    iget p0, p0, Llf/w;->s0:I

    return p0
.end method

.method public i()I
    .locals 0

    iget p0, p0, Llf/w;->t0:I

    return p0
.end method
