.class public final Ljn/y;
.super Ljn/r0;
.source "SourceFile"


# instance fields
.field public final l:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljn/z;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Ljn/r0;-><init>(Ljava/lang/String;Ljn/v;I)V

    iput-boolean v0, p0, Ljn/y;->l:Z

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    goto/16 :goto_3

    :cond_0
    instance-of v1, p1, Ljn/y;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    :goto_0
    move v0, v2

    goto/16 :goto_3

    :cond_1
    move-object v1, p1

    check-cast v1, Lhn/g;

    invoke-interface {v1}, Lhn/g;->a()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Ljn/r0;->i:Ljava/lang/String;

    invoke-static {v4, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    xor-int/2addr v3, v0

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    check-cast p1, Ljn/y;

    iget-boolean v3, p1, Ljn/y;->l:Z

    if-eqz v3, :cond_3

    invoke-virtual {p0}, Ljn/r0;->j()[Lhn/g;

    move-result-object v3

    invoke-virtual {p1}, Ljn/r0;->j()[Lhn/g;

    move-result-object p1

    invoke-static {v3, p1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    move p1, v0

    goto :goto_1

    :cond_3
    move p1, v2

    :goto_1
    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    invoke-interface {v1}, Lhn/g;->f()I

    move-result p1

    iget v3, p0, Ljn/r0;->k:I

    if-eq v3, p1, :cond_5

    goto :goto_0

    :cond_5
    move p1, v2

    :goto_2
    if-ge p1, v3, :cond_8

    invoke-virtual {p0, p1}, Ljn/r0;->h(I)Lhn/g;

    move-result-object v4

    invoke-interface {v4}, Lhn/g;->a()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, p1}, Lhn/g;->h(I)Lhn/g;

    move-result-object v5

    invoke-interface {v5}, Lhn/g;->a()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    xor-int/2addr v4, v0

    if-eqz v4, :cond_6

    goto :goto_0

    :cond_6
    invoke-virtual {p0, p1}, Ljn/r0;->h(I)Lhn/g;

    move-result-object v4

    invoke-interface {v4}, Lhn/g;->e()Lhn/k;

    move-result-object v4

    invoke-interface {v1, p1}, Lhn/g;->h(I)Lhn/g;

    move-result-object v5

    invoke-interface {v5}, Lhn/g;->e()Lhn/k;

    move-result-object v5

    invoke-static {v4, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    xor-int/2addr v4, v0

    if-eqz v4, :cond_7

    goto :goto_0

    :cond_7
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_8
    :goto_3
    return v0
.end method

.method public final hashCode()I
    .locals 0

    invoke-super {p0}, Ljn/r0;->hashCode()I

    move-result p0

    mul-int/lit8 p0, p0, 0x1f

    return p0
.end method
