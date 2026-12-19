.class public final Ltn/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lxn/f;

.field public b:I

.field public c:Z

.field public d:I

.field public e:[Ltn/c;

.field public f:I

.field public g:I

.field public h:I


# direct methods
.method public constructor <init>(Lxn/f;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7fffffff

    iput v0, p0, Ltn/e;->b:I

    const/16 v0, 0x8

    new-array v0, v0, [Ltn/c;

    iput-object v0, p0, Ltn/e;->e:[Ltn/c;

    const/4 v0, 0x7

    iput v0, p0, Ltn/e;->f:I

    const/4 v0, 0x0

    iput v0, p0, Ltn/e;->g:I

    iput v0, p0, Ltn/e;->h:I

    const/16 v0, 0x1000

    iput v0, p0, Ltn/e;->d:I

    iput-object p1, p0, Ltn/e;->a:Lxn/f;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 4

    if-lez p1, :cond_1

    iget-object v0, p0, Ltn/e;->e:[Ltn/c;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    iget v2, p0, Ltn/e;->f:I

    if-lt v0, v2, :cond_0

    if-lez p1, :cond_0

    iget-object v2, p0, Ltn/e;->e:[Ltn/c;

    aget-object v2, v2, v0

    iget v2, v2, Ltn/c;->c:I

    sub-int/2addr p1, v2

    iget v3, p0, Ltn/e;->h:I

    sub-int/2addr v3, v2

    iput v3, p0, Ltn/e;->h:I

    iget v2, p0, Ltn/e;->g:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Ltn/e;->g:I

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Ltn/e;->e:[Ltn/c;

    add-int/lit8 v2, v2, 0x1

    add-int v0, v2, v1

    iget v3, p0, Ltn/e;->g:I

    invoke-static {p1, v2, p1, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Ltn/e;->e:[Ltn/c;

    iget v0, p0, Ltn/e;->f:I

    add-int/lit8 v0, v0, 0x1

    add-int v2, v0, v1

    const/4 v3, 0x0

    invoke-static {p1, v0, v2, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    iget p1, p0, Ltn/e;->f:I

    add-int/2addr p1, v1

    iput p1, p0, Ltn/e;->f:I

    :cond_1
    return-void
.end method

.method public final b(Ltn/c;)V
    .locals 6

    iget v0, p0, Ltn/e;->d:I

    const/4 v1, 0x0

    iget v2, p1, Ltn/c;->c:I

    if-le v2, v0, :cond_0

    iget-object p1, p0, Ltn/e;->e:[Ltn/c;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, p0, Ltn/e;->e:[Ltn/c;

    array-length p1, p1

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Ltn/e;->f:I

    iput v1, p0, Ltn/e;->g:I

    iput v1, p0, Ltn/e;->h:I

    return-void

    :cond_0
    iget v3, p0, Ltn/e;->h:I

    add-int/2addr v3, v2

    sub-int/2addr v3, v0

    invoke-virtual {p0, v3}, Ltn/e;->a(I)V

    iget v0, p0, Ltn/e;->g:I

    add-int/lit8 v0, v0, 0x1

    iget-object v3, p0, Ltn/e;->e:[Ltn/c;

    array-length v4, v3

    if-le v0, v4, :cond_1

    array-length v0, v3

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [Ltn/c;

    array-length v4, v3

    array-length v5, v3

    invoke-static {v3, v1, v0, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Ltn/e;->e:[Ltn/c;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Ltn/e;->f:I

    iput-object v0, p0, Ltn/e;->e:[Ltn/c;

    :cond_1
    iget v0, p0, Ltn/e;->f:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Ltn/e;->f:I

    iget-object v1, p0, Ltn/e;->e:[Ltn/c;

    aput-object p1, v1, v0

    iget p1, p0, Ltn/e;->g:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ltn/e;->g:I

    iget p1, p0, Ltn/e;->h:I

    add-int/2addr p1, v2

    iput p1, p0, Ltn/e;->h:I

    return-void
.end method

.method public final c(Lxn/i;)V
    .locals 11

    sget-object v0, Ltn/b0;->d:Ltn/b0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    move-wide v4, v0

    move v3, v2

    :goto_0
    invoke-virtual {p1}, Lxn/i;->j()I

    move-result v6

    const/16 v7, 0xff

    if-ge v3, v6, :cond_0

    invoke-virtual {p1, v3}, Lxn/i;->e(I)B

    move-result v6

    and-int/2addr v6, v7

    sget-object v7, Ltn/b0;->c:[B

    aget-byte v6, v7, v6

    int-to-long v6, v6

    add-long/2addr v4, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const-wide/16 v8, 0x7

    add-long/2addr v4, v8

    const/4 v3, 0x3

    shr-long v3, v4, v3

    long-to-int v3, v3

    invoke-virtual {p1}, Lxn/i;->j()I

    move-result v4

    iget-object v5, p0, Ltn/e;->a:Lxn/f;

    const/16 v6, 0x7f

    if-ge v3, v4, :cond_4

    new-instance v3, Lxn/f;

    invoke-direct {v3}, Lxn/f;-><init>()V

    sget-object v4, Ltn/b0;->d:Ltn/b0;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move v4, v2

    :goto_1
    invoke-virtual {p1}, Lxn/i;->j()I

    move-result v8

    if-ge v2, v8, :cond_2

    invoke-virtual {p1, v2}, Lxn/i;->e(I)B

    move-result v8

    and-int/2addr v8, v7

    sget-object v9, Ltn/b0;->b:[I

    aget v9, v9, v8

    sget-object v10, Ltn/b0;->c:[B

    aget-byte v8, v10, v8

    shl-long/2addr v0, v8

    int-to-long v9, v9

    or-long/2addr v0, v9

    add-int/2addr v4, v8

    :goto_2
    const/16 v8, 0x8

    if-lt v4, v8, :cond_1

    add-int/lit8 v4, v4, -0x8

    shr-long v8, v0, v4

    long-to-int v8, v8

    invoke-virtual {v3, v8}, Lxn/f;->k0(I)V

    goto :goto_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    if-lez v4, :cond_3

    rsub-int/lit8 p1, v4, 0x8

    shl-long/2addr v0, p1

    ushr-int p1, v7, v4

    int-to-long v7, p1

    or-long/2addr v0, v7

    long-to-int p1, v0

    invoke-virtual {v3, p1}, Lxn/f;->k0(I)V

    :cond_3
    new-instance p1, Lxn/i;

    :try_start_0
    iget-wide v0, v3, Lxn/f;->h:J

    invoke-virtual {v3, v0, v1}, Lxn/f;->c0(J)[B

    move-result-object v0
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-direct {p1, v0}, Lxn/i;-><init>([B)V

    array-length v0, v0

    const/16 v1, 0x80

    invoke-virtual {p0, v0, v6, v1}, Ltn/e;->e(III)V

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1, v5}, Lxn/i;->n(Lxn/f;)V

    goto :goto_3

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    :cond_4
    invoke-virtual {p1}, Lxn/i;->j()I

    move-result v0

    invoke-virtual {p0, v0, v6, v2}, Ltn/e;->e(III)V

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1, v5}, Lxn/i;->n(Lxn/f;)V

    :goto_3
    return-void
.end method

.method public final d(Ljava/util/ArrayList;)V
    .locals 12

    iget-boolean v0, p0, Ltn/e;->c:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget v0, p0, Ltn/e;->b:I

    iget v2, p0, Ltn/e;->d:I

    const/16 v3, 0x20

    const/16 v4, 0x1f

    if-ge v0, v2, :cond_0

    invoke-virtual {p0, v0, v4, v3}, Ltn/e;->e(III)V

    :cond_0
    iput-boolean v1, p0, Ltn/e;->c:Z

    const v0, 0x7fffffff

    iput v0, p0, Ltn/e;->b:I

    iget v0, p0, Ltn/e;->d:I

    invoke-virtual {p0, v0, v4, v3}, Ltn/e;->e(III)V

    :cond_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_b

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ltn/c;

    iget-object v4, v3, Ltn/c;->a:Lxn/i;

    invoke-virtual {v4}, Lxn/i;->l()Lxn/i;

    move-result-object v4

    sget-object v5, Ltn/f;->b:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    const/4 v6, -0x1

    const/4 v7, 0x1

    iget-object v8, v3, Ltn/c;->b:Lxn/i;

    if-eqz v5, :cond_4

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    add-int/2addr v5, v7

    if-le v5, v7, :cond_3

    const/16 v9, 0x8

    if-ge v5, v9, :cond_3

    sget-object v9, Ltn/f;->a:[Ltn/c;

    add-int/lit8 v10, v5, -0x1

    aget-object v10, v9, v10

    iget-object v10, v10, Ltn/c;->b:Lxn/i;

    invoke-static {v10, v8}, Lon/c;->j(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    goto :goto_1

    :cond_2
    aget-object v9, v9, v5

    iget-object v9, v9, Ltn/c;->b:Lxn/i;

    invoke-static {v9, v8}, Lon/c;->j(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    add-int/lit8 v9, v5, 0x1

    goto :goto_2

    :cond_3
    move v9, v6

    goto :goto_2

    :cond_4
    move v5, v6

    :goto_1
    move v9, v5

    :goto_2
    if-ne v9, v6, :cond_7

    iget v10, p0, Ltn/e;->f:I

    add-int/2addr v10, v7

    iget-object v7, p0, Ltn/e;->e:[Ltn/c;

    array-length v7, v7

    :goto_3
    if-ge v10, v7, :cond_7

    iget-object v11, p0, Ltn/e;->e:[Ltn/c;

    aget-object v11, v11, v10

    iget-object v11, v11, Ltn/c;->a:Lxn/i;

    invoke-static {v11, v4}, Lon/c;->j(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6

    iget-object v11, p0, Ltn/e;->e:[Ltn/c;

    aget-object v11, v11, v10

    iget-object v11, v11, Ltn/c;->b:Lxn/i;

    invoke-static {v11, v8}, Lon/c;->j(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_5

    iget v7, p0, Ltn/e;->f:I

    sub-int/2addr v10, v7

    sget-object v7, Ltn/f;->a:[Ltn/c;

    array-length v7, v7

    add-int v9, v7, v10

    goto :goto_4

    :cond_5
    if-ne v5, v6, :cond_6

    iget v5, p0, Ltn/e;->f:I

    sub-int v5, v10, v5

    sget-object v11, Ltn/f;->a:[Ltn/c;

    array-length v11, v11

    add-int/2addr v5, v11

    :cond_6
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_7
    :goto_4
    if-eq v9, v6, :cond_8

    const/16 v3, 0x7f

    const/16 v4, 0x80

    invoke-virtual {p0, v9, v3, v4}, Ltn/e;->e(III)V

    goto :goto_5

    :cond_8
    const/16 v7, 0x40

    if-ne v5, v6, :cond_9

    iget-object v5, p0, Ltn/e;->a:Lxn/f;

    invoke-virtual {v5, v7}, Lxn/f;->k0(I)V

    invoke-virtual {p0, v4}, Ltn/e;->c(Lxn/i;)V

    invoke-virtual {p0, v8}, Ltn/e;->c(Lxn/i;)V

    invoke-virtual {p0, v3}, Ltn/e;->b(Ltn/c;)V

    goto :goto_5

    :cond_9
    sget-object v6, Ltn/c;->d:Lxn/i;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6}, Lxn/i;->j()I

    move-result v9

    invoke-virtual {v4, v6, v9}, Lxn/i;->i(Lxn/i;I)Z

    move-result v6

    if-eqz v6, :cond_a

    sget-object v6, Ltn/c;->i:Lxn/i;

    invoke-virtual {v6, v4}, Lxn/i;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    const/16 v3, 0xf

    invoke-virtual {p0, v5, v3, v1}, Ltn/e;->e(III)V

    invoke-virtual {p0, v8}, Ltn/e;->c(Lxn/i;)V

    goto :goto_5

    :cond_a
    const/16 v4, 0x3f

    invoke-virtual {p0, v5, v4, v7}, Ltn/e;->e(III)V

    invoke-virtual {p0, v8}, Ltn/e;->c(Lxn/i;)V

    invoke-virtual {p0, v3}, Ltn/e;->b(Ltn/c;)V

    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_b
    return-void
.end method

.method public final e(III)V
    .locals 0

    iget-object p0, p0, Ltn/e;->a:Lxn/f;

    if-ge p1, p2, :cond_0

    or-int/2addr p1, p3

    invoke-virtual {p0, p1}, Lxn/f;->k0(I)V

    return-void

    :cond_0
    or-int/2addr p3, p2

    invoke-virtual {p0, p3}, Lxn/f;->k0(I)V

    sub-int/2addr p1, p2

    :goto_0
    const/16 p2, 0x80

    if-lt p1, p2, :cond_1

    and-int/lit8 p3, p1, 0x7f

    or-int/2addr p2, p3

    invoke-virtual {p0, p2}, Lxn/f;->k0(I)V

    ushr-int/lit8 p1, p1, 0x7

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1}, Lxn/f;->k0(I)V

    return-void
.end method
