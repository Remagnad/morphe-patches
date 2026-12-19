.class public final Lpa/b;
.super Lpa/c;
.source "SourceFile"


# instance fields
.field public final e:I

.field public final f:I

.field public final g:I

.field public final h:I

.field public final i:I

.field public final j:I

.field public final k:I


# direct methods
.method public constructor <init>(ILandroid/content/Context;II)V
    .locals 4

    const/4 v0, 0x1

    const v1, 0x7f090043

    const v2, 0x7f090041

    const-string v3, "context"

    if-eq p4, v0, :cond_0

    invoke-static {p2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p2, p3}, Lpa/c;-><init>(Landroid/content/Context;I)V

    const p2, 0x7f0902b5

    invoke-virtual {p0, p2, p1}, Lpa/c;->j(II)I

    move-result p1

    iput p1, p0, Lpa/b;->f:I

    invoke-virtual {p0, v2, p3}, Lpa/c;->j(II)I

    move-result p1

    iput p1, p0, Lpa/b;->j:I

    invoke-virtual {p0, v1, p3}, Lpa/c;->j(II)I

    move-result p1

    iput p1, p0, Lpa/b;->k:I

    return-void

    :cond_0
    invoke-static {p2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p2, p3}, Lpa/c;-><init>(Landroid/content/Context;I)V

    const p2, 0x7f0902b6

    invoke-virtual {p0, p2, p3}, Lpa/c;->j(II)I

    move-result p2

    iput p2, p0, Lpa/b;->e:I

    iget-object p2, p0, Lpa/c;->a:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p4, 0x7f0706c1

    invoke-virtual {p2, p4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lpa/b;->f:I

    const p2, 0x7f0902b3

    invoke-virtual {p0, p2, p3}, Lpa/c;->j(II)I

    move-result p2

    iput p2, p0, Lpa/b;->g:I

    const p2, 0x7f0902b2

    invoke-virtual {p0, p2, p1}, Lpa/c;->j(II)I

    move-result p1

    iput p1, p0, Lpa/b;->h:I

    const p1, 0x7f0902b1

    invoke-virtual {p0, p1, p3}, Lpa/c;->j(II)I

    move-result p1

    iput p1, p0, Lpa/b;->i:I

    invoke-virtual {p0, v2, p3}, Lpa/c;->j(II)I

    move-result p1

    iput p1, p0, Lpa/b;->j:I

    invoke-virtual {p0, v1, p3}, Lpa/c;->j(II)I

    move-result p1

    iput p1, p0, Lpa/b;->k:I

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 0

    iget p0, p0, Lpa/b;->j:I

    return p0
.end method

.method public final b()I
    .locals 0

    iget p0, p0, Lpa/b;->k:I

    return p0
.end method

.method public final e()I
    .locals 0

    iget p0, p0, Lpa/b;->i:I

    return p0
.end method

.method public final f()I
    .locals 0

    iget p0, p0, Lpa/b;->h:I

    return p0
.end method

.method public final g()I
    .locals 0

    iget p0, p0, Lpa/b;->g:I

    return p0
.end method

.method public final h()I
    .locals 0

    iget p0, p0, Lpa/b;->f:I

    return p0
.end method

.method public final i()I
    .locals 0

    iget p0, p0, Lpa/b;->e:I

    return p0
.end method
