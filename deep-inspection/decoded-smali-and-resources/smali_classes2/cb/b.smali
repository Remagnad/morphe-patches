.class public final Lcb/b;
.super Lcb/d;
.source "SourceFile"


# instance fields
.field public final D:I

.field public final E:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IIZ)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p2, p1, p3, v0}, Lcb/d;-><init>(ILandroid/content/Context;II)V

    const p1, 0x7f09011c

    invoke-virtual {p0, p1, p2}, Lcb/i;->F(II)I

    move-result p1

    iput p1, p0, Lcb/b;->D:I

    if-eqz p4, :cond_0

    const p1, 0x7f090105

    invoke-virtual {p0, p1, p2}, Lcb/i;->F(II)I

    move-result p1

    goto :goto_0

    :cond_0
    const p1, 0x7f090108

    invoke-virtual {p0, p1, p2}, Lcb/i;->F(II)I

    move-result p1

    :goto_0
    iput p1, p0, Lcb/b;->E:I

    return-void
.end method


# virtual methods
.method public final e()I
    .locals 0

    iget p0, p0, Lcb/b;->E:I

    return p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Lcb/b;->D:I

    return p0
.end method
