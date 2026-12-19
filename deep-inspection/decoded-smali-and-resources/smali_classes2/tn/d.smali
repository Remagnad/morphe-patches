.class public final Ltn/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public final b:Lxn/q;

.field public final c:I

.field public d:I

.field public e:[Ltn/c;

.field public f:I

.field public g:I

.field public h:I


# direct methods
.method public constructor <init>(Ltn/v;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ltn/d;->a:Ljava/util/ArrayList;

    const/16 v0, 0x8

    new-array v0, v0, [Ltn/c;

    iput-object v0, p0, Ltn/d;->e:[Ltn/c;

    const/4 v0, 0x7

    iput v0, p0, Ltn/d;->f:I

    const/4 v0, 0x0

    iput v0, p0, Ltn/d;->g:I

    iput v0, p0, Ltn/d;->h:I

    const/16 v0, 0x1000

    iput v0, p0, Ltn/d;->c:I

    iput v0, p0, Ltn/d;->d:I

    sget-object v0, Lxn/m;->a:Ljava/util/logging/Logger;

    new-instance v0, Lxn/q;

    invoke-direct {v0, p1}, Lxn/q;-><init>(Lxn/v;)V

    iput-object v0, p0, Ltn/d;->b:Lxn/q;

    return-void
.end method


# virtual methods
.method public final a(I)I
    .locals 4

    const/4 v0, 0x0

    if-lez p1, :cond_1

    iget-object v1, p0, Ltn/d;->e:[Ltn/c;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    iget v2, p0, Ltn/d;->f:I

    if-lt v1, v2, :cond_0

    if-lez p1, :cond_0

    iget-object v2, p0, Ltn/d;->e:[Ltn/c;

    aget-object v2, v2, v1

    iget v2, v2, Ltn/c;->c:I

    sub-int/2addr p1, v2

    iget v3, p0, Ltn/d;->h:I

    sub-int/2addr v3, v2

    iput v3, p0, Ltn/d;->h:I

    iget v2, p0, Ltn/d;->g:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Ltn/d;->g:I

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Ltn/d;->e:[Ltn/c;

    add-int/lit8 v1, v2, 0x1

    add-int/lit8 v2, v2, 0x1

    add-int/2addr v2, v0

    iget v3, p0, Ltn/d;->g:I

    invoke-static {p1, v1, p1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Ltn/d;->f:I

    add-int/2addr p1, v0

    iput p1, p0, Ltn/d;->f:I

    :cond_1
    return v0
.end method

.method public final b(I)Lxn/i;
    .locals 3

    const/4 v0, 0x1

    if-ltz p1, :cond_0

    sget-object v1, Ltn/f;->a:[Ltn/c;

    array-length v1, v1

    sub-int/2addr v1, v0

    if-gt p1, v1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    sget-object p0, Ltn/f;->a:[Ltn/c;

    aget-object p0, p0, p1

    iget-object p0, p0, Ltn/c;->a:Lxn/i;

    return-object p0

    :cond_1
    sget-object v1, Ltn/f;->a:[Ltn/c;

    array-length v1, v1

    sub-int v1, p1, v1

    iget v2, p0, Ltn/d;->f:I

    add-int/2addr v2, v0

    add-int/2addr v2, v1

    if-ltz v2, :cond_2

    iget-object p0, p0, Ltn/d;->e:[Ltn/c;

    array-length v1, p0

    if-ge v2, v1, :cond_2

    aget-object p0, p0, v2

    iget-object p0, p0, Ltn/c;->a:Lxn/i;

    return-object p0

    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Header index too large "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/2addr p1, v0

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final c(Ltn/c;)V
    .locals 6

    iget-object v0, p0, Ltn/d;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v0, p0, Ltn/d;->d:I

    const/4 v1, 0x0

    iget v2, p1, Ltn/c;->c:I

    if-le v2, v0, :cond_0

    iget-object p1, p0, Ltn/d;->e:[Ltn/c;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, p0, Ltn/d;->e:[Ltn/c;

    array-length p1, p1

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Ltn/d;->f:I

    iput v1, p0, Ltn/d;->g:I

    iput v1, p0, Ltn/d;->h:I

    return-void

    :cond_0
    iget v3, p0, Ltn/d;->h:I

    add-int/2addr v3, v2

    sub-int/2addr v3, v0

    invoke-virtual {p0, v3}, Ltn/d;->a(I)I

    iget v0, p0, Ltn/d;->g:I

    add-int/lit8 v0, v0, 0x1

    iget-object v3, p0, Ltn/d;->e:[Ltn/c;

    array-length v4, v3

    if-le v0, v4, :cond_1

    array-length v0, v3

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [Ltn/c;

    array-length v4, v3

    array-length v5, v3

    invoke-static {v3, v1, v0, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Ltn/d;->e:[Ltn/c;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Ltn/d;->f:I

    iput-object v0, p0, Ltn/d;->e:[Ltn/c;

    :cond_1
    iget v0, p0, Ltn/d;->f:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Ltn/d;->f:I

    iget-object v1, p0, Ltn/d;->e:[Ltn/c;

    aput-object p1, v1, v0

    iget p1, p0, Ltn/d;->g:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ltn/d;->g:I

    iget p1, p0, Ltn/d;->h:I

    add-int/2addr p1, v2

    iput p1, p0, Ltn/d;->h:I

    return-void
.end method

.method public final d()Lxn/i;
    .locals 8

    iget-object v0, p0, Ltn/d;->b:Lxn/q;

    invoke-virtual {v0}, Lxn/q;->G()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 v2, v1, 0x80

    const/16 v3, 0x80

    const/4 v4, 0x0

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    const/16 v3, 0x7f

    invoke-virtual {p0, v1, v3}, Ltn/d;->e(II)I

    move-result p0

    if-eqz v2, :cond_6

    sget-object v1, Ltn/b0;->d:Ltn/b0;

    int-to-long v2, p0

    invoke-virtual {v0, v2, v3}, Lxn/q;->T(J)V

    iget-object p0, v0, Lxn/q;->e:Lxn/f;

    invoke-virtual {p0, v2, v3}, Lxn/f;->c0(J)[B

    move-result-object p0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iget-object v1, v1, Ltn/b0;->a:Ll1/b;

    move-object v5, v1

    move v2, v4

    move v3, v2

    :goto_1
    array-length v6, p0

    if-ge v4, v6, :cond_3

    aget-byte v6, p0, v4

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v2, v6

    add-int/lit8 v3, v3, 0x8

    :goto_2
    const/16 v6, 0x8

    if-lt v3, v6, :cond_2

    add-int/lit8 v6, v3, -0x8

    ushr-int v7, v2, v6

    and-int/lit16 v7, v7, 0xff

    iget-object v5, v5, Ll1/b;->c:Ljava/lang/Object;

    check-cast v5, [Ll1/b;

    aget-object v5, v5, v7

    iget-object v7, v5, Ll1/b;->c:Ljava/lang/Object;

    check-cast v7, [Ll1/b;

    if-nez v7, :cond_1

    iget v6, v5, Ll1/b;->a:I

    invoke-virtual {v0, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    iget v5, v5, Ll1/b;->b:I

    sub-int/2addr v3, v5

    move-object v5, v1

    goto :goto_2

    :cond_1
    move v3, v6

    goto :goto_2

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    :goto_3
    if-lez v3, :cond_5

    rsub-int/lit8 p0, v3, 0x8

    shl-int p0, v2, p0

    and-int/lit16 p0, p0, 0xff

    iget-object v4, v5, Ll1/b;->c:Ljava/lang/Object;

    check-cast v4, [Ll1/b;

    aget-object p0, v4, p0

    iget-object v4, p0, Ll1/b;->c:Ljava/lang/Object;

    check-cast v4, [Ll1/b;

    if-nez v4, :cond_5

    iget v4, p0, Ll1/b;->b:I

    if-le v4, v3, :cond_4

    goto :goto_4

    :cond_4
    iget v4, p0, Ll1/b;->a:I

    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    iget p0, p0, Ll1/b;->b:I

    sub-int/2addr v3, p0

    move-object v5, v1

    goto :goto_3

    :cond_5
    :goto_4
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    invoke-static {p0}, Lxn/i;->g([B)Lxn/i;

    move-result-object p0

    return-object p0

    :cond_6
    int-to-long v1, p0

    invoke-virtual {v0, v1, v2}, Lxn/q;->g(J)Lxn/i;

    move-result-object p0

    return-object p0
.end method

.method public final e(II)I
    .locals 2

    and-int/2addr p1, p2

    if-ge p1, p2, :cond_0

    return p1

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget-object v0, p0, Ltn/d;->b:Lxn/q;

    invoke-virtual {v0}, Lxn/q;->G()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_1

    and-int/lit8 v0, v0, 0x7f

    shl-int/2addr v0, p1

    add-int/2addr p2, v0

    add-int/lit8 p1, p1, 0x7

    goto :goto_0

    :cond_1
    shl-int p0, v0, p1

    add-int/2addr p2, p0

    return p2
.end method
