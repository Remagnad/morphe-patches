.class public Lan/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Iterable;
.implements Lvm/a;


# instance fields
.field public final e:I

.field public final h:I

.field public final i:I


# direct methods
.method public constructor <init>(III)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p3, :cond_1

    const/high16 v0, -0x80000000

    if-eq p3, v0, :cond_0

    iput p1, p0, Lan/a;->e:I

    invoke-static {p1, p2, p3}, Lzn/a;->A(III)I

    move-result p1

    iput p1, p0, Lan/a;->h:I

    iput p3, p0, Lan/a;->i:I

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Step must be greater than Int.MIN_VALUE to avoid overflow on negation."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Step must be non-zero."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, Lan/a;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lan/a;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lan/a;

    invoke-virtual {v0}, Lan/a;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    check-cast p1, Lan/a;

    iget v0, p1, Lan/a;->e:I

    iget v1, p0, Lan/a;->e:I

    if-ne v1, v0, :cond_2

    iget v0, p0, Lan/a;->h:I

    iget v1, p1, Lan/a;->h:I

    if-ne v0, v1, :cond_2

    iget p0, p0, Lan/a;->i:I

    iget p1, p1, Lan/a;->i:I

    if-ne p0, p1, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public hashCode()I
    .locals 2

    invoke-virtual {p0}, Lan/a;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, -0x1

    goto :goto_0

    :cond_0
    iget v0, p0, Lan/a;->e:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lan/a;->h:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lan/a;->i:I

    add-int/2addr p0, v0

    :goto_0
    return p0
.end method

.method public isEmpty()Z
    .locals 4

    iget v0, p0, Lan/a;->i:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget v3, p0, Lan/a;->h:I

    iget p0, p0, Lan/a;->e:I

    if-lez v0, :cond_0

    if-le p0, v3, :cond_1

    goto :goto_0

    :cond_0
    if-ge p0, v3, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    return v1
.end method

.method public final bridge synthetic iterator()Ljava/util/Iterator;
    .locals 0

    invoke-virtual {p0}, Lan/a;->u()Lan/b;

    move-result-object p0

    return-object p0
.end method

.method public final s()I
    .locals 0

    iget p0, p0, Lan/a;->e:I

    return p0
.end method

.method public final t()I
    .locals 0

    iget p0, p0, Lan/a;->h:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    const-string v0, " step "

    iget v1, p0, Lan/a;->h:I

    iget v2, p0, Lan/a;->e:I

    iget p0, p0, Lan/a;->i:I

    new-instance v3, Ljava/lang/StringBuilder;

    if-lez p0, :cond_0

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ".."

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " downTo "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    neg-int p0, p0

    :goto_0
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final u()Lan/b;
    .locals 3

    new-instance v0, Lan/b;

    iget v1, p0, Lan/a;->i:I

    iget v2, p0, Lan/a;->e:I

    iget p0, p0, Lan/a;->h:I

    invoke-direct {v0, v2, p0, v1}, Lan/b;-><init>(III)V

    return-object v0
.end method
