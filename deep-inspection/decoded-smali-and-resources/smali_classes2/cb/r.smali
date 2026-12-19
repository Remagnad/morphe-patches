.class public final Lcb/r;
.super Lcb/q;
.source "SourceFile"


# instance fields
.field public final B:I

.field public final C:I

.field public final D:I

.field public final E:I

.field public final F:I

.field public final G:I

.field public final H:I


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcb/q;-><init>(Landroid/content/Context;II)V

    const p1, 0x7f090058

    invoke-virtual {p0, p1, p3}, Lcb/i;->F(II)I

    move-result p1

    iput p1, p0, Lcb/r;->B:I

    const p1, 0x7f090117

    invoke-virtual {p0, p1, p3}, Lcb/i;->F(II)I

    move-result p1

    iput p1, p0, Lcb/r;->C:I

    const p1, 0x7f090184

    invoke-virtual {p0, p1, p2}, Lcb/i;->F(II)I

    move-result p1

    iput p1, p0, Lcb/r;->D:I

    const p1, 0x7f0902f3

    invoke-virtual {p0, p1, p3}, Lcb/i;->F(II)I

    move-result p1

    iput p1, p0, Lcb/r;->E:I

    const p1, 0x7f090302

    invoke-virtual {p0, p1, p3}, Lcb/i;->F(II)I

    move-result p1

    iput p1, p0, Lcb/r;->F:I

    const p1, 0x7f090232

    invoke-virtual {p0, p1, p2}, Lcb/i;->F(II)I

    move-result p1

    iput p1, p0, Lcb/r;->G:I

    const p1, 0x7f0901e0

    invoke-virtual {p0, p1, p3}, Lcb/i;->F(II)I

    move-result p1

    iput p1, p0, Lcb/r;->H:I

    return-void
.end method


# virtual methods
.method public final A()I
    .locals 0

    iget p0, p0, Lcb/r;->E:I

    return p0
.end method

.method public final D()I
    .locals 0

    iget p0, p0, Lcb/r;->F:I

    return p0
.end method

.method public final c()I
    .locals 0

    iget p0, p0, Lcb/r;->B:I

    return p0
.end method

.method public final f()I
    .locals 0

    iget p0, p0, Lcb/r;->C:I

    return p0
.end method

.method public final m()I
    .locals 0

    iget p0, p0, Lcb/r;->D:I

    return p0
.end method

.method public final n()I
    .locals 0

    iget p0, p0, Lcb/r;->H:I

    return p0
.end method

.method public final u()I
    .locals 0

    iget p0, p0, Lcb/r;->G:I

    return p0
.end method
