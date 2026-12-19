.class public final Lpa/e;
.super Lpa/c;
.source "SourceFile"


# instance fields
.field public final e:I

.field public final f:I

.field public final g:I

.field public final h:I

.field public final i:I


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p3}, Lpa/c;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lpa/c;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f0706c5

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    sub-int/2addr p2, p1

    div-int/2addr p2, v0

    goto :goto_0

    :cond_0
    const p1, 0x7f0902b5

    invoke-virtual {p0, p1, p2}, Lpa/c;->j(II)I

    move-result p2

    :goto_0
    iput p2, p0, Lpa/e;->e:I

    const p1, 0x7f090042

    invoke-virtual {p0, p1, p3}, Lpa/c;->j(II)I

    move-result p1

    iput p1, p0, Lpa/e;->f:I

    const p1, 0x7f090044

    invoke-virtual {p0, p1, p3}, Lpa/c;->j(II)I

    move-result p1

    iput p1, p0, Lpa/e;->g:I

    const p1, 0x7f09009b

    invoke-virtual {p0, p1, p3}, Lpa/c;->j(II)I

    move-result p1

    iput p1, p0, Lpa/e;->h:I

    const p1, 0x7f09009d

    invoke-virtual {p0, p1, p3}, Lpa/c;->j(II)I

    move-result p1

    iput p1, p0, Lpa/e;->i:I

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 0

    iget p0, p0, Lpa/e;->f:I

    return p0
.end method

.method public final b()I
    .locals 0

    iget p0, p0, Lpa/e;->g:I

    return p0
.end method

.method public final c()I
    .locals 0

    iget p0, p0, Lpa/e;->h:I

    return p0
.end method

.method public final d()I
    .locals 0

    iget p0, p0, Lpa/e;->i:I

    return p0
.end method

.method public final e()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final f()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final g()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final h()I
    .locals 0

    iget p0, p0, Lpa/e;->e:I

    return p0
.end method

.method public final i()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
