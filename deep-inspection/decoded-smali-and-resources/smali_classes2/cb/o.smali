.class public final Lcb/o;
.super Lcb/d;
.source "SourceFile"


# instance fields
.field public final D:I

.field public final E:I

.field public final F:I

.field public final G:I

.field public final H:I

.field public final I:I


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-direct {p0, p2, p1, p3, v0}, Lcb/d;-><init>(ILandroid/content/Context;II)V

    const p1, 0x7f09012a

    invoke-virtual {p0, p1, p2}, Lcb/i;->F(II)I

    move-result p1

    iput p1, p0, Lcb/o;->D:I

    const p1, 0x7f090112

    invoke-virtual {p0, p1, p3}, Lcb/i;->F(II)I

    move-result p1

    iput p1, p0, Lcb/o;->E:I

    const p1, 0x7f09011d

    invoke-virtual {p0, p1, p2}, Lcb/i;->F(II)I

    move-result p1

    iput p1, p0, Lcb/o;->F:I

    const p1, 0x7f090047

    invoke-virtual {p0, p1, p2}, Lcb/i;->F(II)I

    move-result p1

    iput p1, p0, Lcb/o;->G:I

    const p1, 0x7f090008

    invoke-virtual {p0, p1, p2}, Lcb/i;->F(II)I

    move-result p1

    iput p1, p0, Lcb/o;->H:I

    const p1, 0x7f090107

    invoke-virtual {p0, p1, p2}, Lcb/i;->F(II)I

    move-result p1

    iput p1, p0, Lcb/o;->I:I

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 0

    iget p0, p0, Lcb/o;->H:I

    return p0
.end method

.method public final b()I
    .locals 0

    iget p0, p0, Lcb/o;->G:I

    return p0
.end method

.method public final e()I
    .locals 0

    iget p0, p0, Lcb/o;->I:I

    return p0
.end method

.method public final f()I
    .locals 0

    iget p0, p0, Lcb/o;->E:I

    return p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Lcb/o;->F:I

    return p0
.end method

.method public final k()I
    .locals 0

    iget p0, p0, Lcb/o;->D:I

    return p0
.end method
