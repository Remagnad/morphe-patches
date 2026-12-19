.class public final Lxn/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lxn/h;
.implements Lxn/g;
.implements Ljava/lang/Cloneable;
.implements Ljava/nio/channels/ByteChannel;


# static fields
.field public static final i:[B


# instance fields
.field public e:Lxn/r;

.field public h:J


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x10

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lxn/f;->i:[B

    return-void

    :array_0
    .array-data 1
        0x30t
        0x31t
        0x32t
        0x33t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x61t
        0x62t
        0x63t
        0x64t
        0x65t
        0x66t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final C(Lxn/f;J)J
    .locals 4

    if-eqz p1, :cond_3

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_2

    iget-wide v2, p0, Lxn/f;->h:J

    cmp-long v0, v2, v0

    if-nez v0, :cond_0

    const-wide/16 p0, -0x1

    return-wide p0

    :cond_0
    cmp-long v0, p2, v2

    if-lez v0, :cond_1

    move-wide p2, v2

    :cond_1
    invoke-virtual {p1, p0, p2, p3}, Lxn/f;->R(Lxn/f;J)V

    return-wide p2

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "byteCount < 0: "

    invoke-static {p1, p2, p3}, Li4/e;->h(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "sink == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final D(Ljava/lang/String;)Lxn/g;
    .locals 2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, p1}, Lxn/f;->o0(IILjava/lang/String;)V

    return-object p0
.end method

.method public final E(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .locals 2

    :try_start_0
    iget-wide v0, p0, Lxn/f;->h:J

    invoke-virtual {p0, v0, v1, p1}, Lxn/f;->d0(JLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1
.end method

.method public final G()B
    .locals 8

    iget-wide v0, p0, Lxn/f;->h:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lxn/f;->e:Lxn/r;

    iget v3, v2, Lxn/r;->b:I

    iget v4, v2, Lxn/r;->c:I

    add-int/lit8 v5, v3, 0x1

    iget-object v6, v2, Lxn/r;->a:[B

    aget-byte v3, v6, v3

    const-wide/16 v6, 0x1

    sub-long/2addr v0, v6

    iput-wide v0, p0, Lxn/f;->h:J

    if-ne v5, v4, :cond_0

    invoke-virtual {v2}, Lxn/r;->a()Lxn/r;

    move-result-object v0

    iput-object v0, p0, Lxn/f;->e:Lxn/r;

    invoke-static {v2}, Lxn/s;->X(Lxn/r;)V

    goto :goto_0

    :cond_0
    iput v5, v2, Lxn/r;->b:I

    :goto_0
    return v3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "size == 0"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final bridge synthetic I(J)Lxn/g;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lxn/f;->l0(J)Lxn/f;

    return-object p0
.end method

.method public final J(J)V
    .locals 5

    :cond_0
    :goto_0
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_2

    iget-object v0, p0, Lxn/f;->e:Lxn/r;

    if-eqz v0, :cond_1

    iget v1, v0, Lxn/r;->c:I

    iget v0, v0, Lxn/r;->b:I

    sub-int/2addr v1, v0

    int-to-long v0, v1

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    iget-wide v1, p0, Lxn/f;->h:J

    int-to-long v3, v0

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lxn/f;->h:J

    sub-long/2addr p1, v3

    iget-object v1, p0, Lxn/f;->e:Lxn/r;

    iget v2, v1, Lxn/r;->b:I

    add-int/2addr v2, v0

    iput v2, v1, Lxn/r;->b:I

    iget v0, v1, Lxn/r;->c:I

    if-ne v2, v0, :cond_0

    invoke-virtual {v1}, Lxn/r;->a()Lxn/r;

    move-result-object v0

    iput-object v0, p0, Lxn/f;->e:Lxn/r;

    invoke-static {v1}, Lxn/s;->X(Lxn/r;)V

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0

    :cond_2
    return-void
.end method

.method public final K(J)Z
    .locals 2

    iget-wide v0, p0, Lxn/f;->h:J

    cmp-long p0, v0, p1

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final M()Ljava/lang/String;
    .locals 2

    const-wide v0, 0x7fffffffffffffffL

    invoke-virtual {p0, v0, v1}, Lxn/f;->w(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final N()V
    .locals 2

    :try_start_0
    iget-wide v0, p0, Lxn/f;->h:J

    invoke-virtual {p0, v0, v1}, Lxn/f;->J(J)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public final P([B)Lxn/g;
    .locals 2

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lxn/f;->j0([BII)V

    return-object p0
.end method

.method public final R(Lxn/f;J)V
    .locals 8

    if-eqz p1, :cond_d

    if-eq p1, p0, :cond_c

    iget-wide v0, p1, Lxn/f;->h:J

    const-wide/16 v2, 0x0

    move-wide v4, p2

    invoke-static/range {v0 .. v5}, Lxn/y;->a(JJJ)V

    :goto_0
    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-lez v0, :cond_b

    iget-object v0, p1, Lxn/f;->e:Lxn/r;

    iget v1, v0, Lxn/r;->c:I

    iget v2, v0, Lxn/r;->b:I

    sub-int/2addr v1, v2

    int-to-long v2, v1

    cmp-long v2, p2, v2

    const/4 v3, 0x0

    if-gez v2, :cond_5

    iget-object v2, p0, Lxn/f;->e:Lxn/r;

    if-eqz v2, :cond_0

    iget-object v2, v2, Lxn/r;->g:Lxn/r;

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_2

    iget-boolean v4, v2, Lxn/r;->e:Z

    if-eqz v4, :cond_2

    iget v4, v2, Lxn/r;->c:I

    int-to-long v4, v4

    add-long/2addr v4, p2

    iget-boolean v6, v2, Lxn/r;->d:Z

    if-eqz v6, :cond_1

    move v6, v3

    goto :goto_2

    :cond_1
    iget v6, v2, Lxn/r;->b:I

    :goto_2
    int-to-long v6, v6

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x2000

    cmp-long v4, v4, v6

    if-gtz v4, :cond_2

    long-to-int v1, p2

    invoke-virtual {v0, v2, v1}, Lxn/r;->d(Lxn/r;I)V

    iget-wide v0, p1, Lxn/f;->h:J

    sub-long/2addr v0, p2

    iput-wide v0, p1, Lxn/f;->h:J

    iget-wide v0, p0, Lxn/f;->h:J

    add-long/2addr v0, p2

    iput-wide v0, p0, Lxn/f;->h:J

    return-void

    :cond_2
    long-to-int v2, p2

    if-lez v2, :cond_4

    if-gt v2, v1, :cond_4

    const/16 v1, 0x400

    if-lt v2, v1, :cond_3

    invoke-virtual {v0}, Lxn/r;->c()Lxn/r;

    move-result-object v1

    goto :goto_3

    :cond_3
    invoke-static {}, Lxn/s;->g0()Lxn/r;

    move-result-object v1

    iget v4, v0, Lxn/r;->b:I

    iget-object v5, v1, Lxn/r;->a:[B

    iget-object v6, v0, Lxn/r;->a:[B

    invoke-static {v6, v4, v5, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_3
    iget v4, v1, Lxn/r;->b:I

    add-int/2addr v4, v2

    iput v4, v1, Lxn/r;->c:I

    iget v4, v0, Lxn/r;->b:I

    add-int/2addr v4, v2

    iput v4, v0, Lxn/r;->b:I

    iget-object v0, v0, Lxn/r;->g:Lxn/r;

    invoke-virtual {v0, v1}, Lxn/r;->b(Lxn/r;)V

    iput-object v1, p1, Lxn/f;->e:Lxn/r;

    goto :goto_4

    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    :cond_5
    :goto_4
    iget-object v0, p1, Lxn/f;->e:Lxn/r;

    iget v1, v0, Lxn/r;->c:I

    iget v2, v0, Lxn/r;->b:I

    sub-int/2addr v1, v2

    int-to-long v1, v1

    invoke-virtual {v0}, Lxn/r;->a()Lxn/r;

    move-result-object v4

    iput-object v4, p1, Lxn/f;->e:Lxn/r;

    iget-object v4, p0, Lxn/f;->e:Lxn/r;

    if-nez v4, :cond_6

    iput-object v0, p0, Lxn/f;->e:Lxn/r;

    iput-object v0, v0, Lxn/r;->g:Lxn/r;

    iput-object v0, v0, Lxn/r;->f:Lxn/r;

    goto :goto_6

    :cond_6
    iget-object v4, v4, Lxn/r;->g:Lxn/r;

    invoke-virtual {v4, v0}, Lxn/r;->b(Lxn/r;)V

    iget-object v4, v0, Lxn/r;->g:Lxn/r;

    if-eq v4, v0, :cond_a

    iget-boolean v5, v4, Lxn/r;->e:Z

    if-nez v5, :cond_7

    goto :goto_6

    :cond_7
    iget v5, v0, Lxn/r;->c:I

    iget v6, v0, Lxn/r;->b:I

    sub-int/2addr v5, v6

    iget v6, v4, Lxn/r;->c:I

    rsub-int v6, v6, 0x2000

    iget-boolean v7, v4, Lxn/r;->d:Z

    if-eqz v7, :cond_8

    goto :goto_5

    :cond_8
    iget v3, v4, Lxn/r;->b:I

    :goto_5
    add-int/2addr v6, v3

    if-le v5, v6, :cond_9

    goto :goto_6

    :cond_9
    invoke-virtual {v0, v4, v5}, Lxn/r;->d(Lxn/r;I)V

    invoke-virtual {v0}, Lxn/r;->a()Lxn/r;

    invoke-static {v0}, Lxn/s;->X(Lxn/r;)V

    :goto_6
    iget-wide v3, p1, Lxn/f;->h:J

    sub-long/2addr v3, v1

    iput-wide v3, p1, Lxn/f;->h:J

    iget-wide v3, p0, Lxn/f;->h:J

    add-long/2addr v3, v1

    iput-wide v3, p0, Lxn/f;->h:J

    sub-long/2addr p2, v1

    goto/16 :goto_0

    :cond_a
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    :cond_b
    return-void

    :cond_c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "source == this"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "source == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final S()S
    .locals 10

    iget-wide v0, p0, Lxn/f;->h:J

    const-wide/16 v2, 0x2

    cmp-long v4, v0, v2

    if-ltz v4, :cond_2

    iget-object v4, p0, Lxn/f;->e:Lxn/r;

    iget v5, v4, Lxn/r;->b:I

    iget v6, v4, Lxn/r;->c:I

    sub-int v7, v6, v5

    const/4 v8, 0x2

    if-ge v7, v8, :cond_0

    invoke-virtual {p0}, Lxn/f;->G()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    invoke-virtual {p0}, Lxn/f;->G()B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    int-to-short p0, p0

    return p0

    :cond_0
    add-int/lit8 v7, v5, 0x1

    iget-object v8, v4, Lxn/r;->a:[B

    aget-byte v5, v8, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    add-int/lit8 v9, v7, 0x1

    aget-byte v7, v8, v7

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v5, v7

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lxn/f;->h:J

    if-ne v9, v6, :cond_1

    invoke-virtual {v4}, Lxn/r;->a()Lxn/r;

    move-result-object v0

    iput-object v0, p0, Lxn/f;->e:Lxn/r;

    invoke-static {v4}, Lxn/s;->X(Lxn/r;)V

    goto :goto_0

    :cond_1
    iput v9, v4, Lxn/r;->b:I

    :goto_0
    int-to-short p0, v5

    return p0

    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "size < 2: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lxn/f;->h:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final T(J)V
    .locals 2

    iget-wide v0, p0, Lxn/f;->h:J

    cmp-long p0, v0, p1

    if-ltz p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public final U(Lxn/f;JJ)V
    .locals 6

    if-eqz p1, :cond_4

    iget-wide v0, p0, Lxn/f;->h:J

    move-wide v2, p2

    move-wide v4, p4

    invoke-static/range {v0 .. v5}, Lxn/y;->a(JJJ)V

    const-wide/16 v0, 0x0

    cmp-long v2, p4, v0

    if-nez v2, :cond_0

    return-void

    :cond_0
    iget-wide v2, p1, Lxn/f;->h:J

    add-long/2addr v2, p4

    iput-wide v2, p1, Lxn/f;->h:J

    iget-object p0, p0, Lxn/f;->e:Lxn/r;

    :goto_0
    iget v2, p0, Lxn/r;->c:I

    iget v3, p0, Lxn/r;->b:I

    sub-int/2addr v2, v3

    int-to-long v2, v2

    cmp-long v4, p2, v2

    if-ltz v4, :cond_1

    sub-long/2addr p2, v2

    iget-object p0, p0, Lxn/r;->f:Lxn/r;

    goto :goto_0

    :cond_1
    :goto_1
    cmp-long v2, p4, v0

    if-lez v2, :cond_3

    invoke-virtual {p0}, Lxn/r;->c()Lxn/r;

    move-result-object v2

    iget v3, v2, Lxn/r;->b:I

    int-to-long v3, v3

    add-long/2addr v3, p2

    long-to-int p2, v3

    iput p2, v2, Lxn/r;->b:I

    long-to-int p3, p4

    add-int/2addr p2, p3

    iget p3, v2, Lxn/r;->c:I

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    iput p2, v2, Lxn/r;->c:I

    iget-object p2, p1, Lxn/f;->e:Lxn/r;

    if-nez p2, :cond_2

    iput-object v2, v2, Lxn/r;->g:Lxn/r;

    iput-object v2, v2, Lxn/r;->f:Lxn/r;

    iput-object v2, p1, Lxn/f;->e:Lxn/r;

    goto :goto_2

    :cond_2
    iget-object p2, p2, Lxn/r;->g:Lxn/r;

    invoke-virtual {p2, v2}, Lxn/r;->b(Lxn/r;)V

    :goto_2
    iget p2, v2, Lxn/r;->c:I

    iget p3, v2, Lxn/r;->b:I

    sub-int/2addr p2, p3

    int-to-long p2, p2

    sub-long/2addr p4, p2

    iget-object p0, p0, Lxn/r;->f:Lxn/r;

    move-wide p2, v0

    goto :goto_1

    :cond_3
    return-void

    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "out == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final W()J
    .locals 14

    iget-wide v0, p0, Lxn/f;->h:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_9

    const/4 v0, 0x0

    move v1, v0

    move-wide v4, v2

    :cond_0
    iget-object v6, p0, Lxn/f;->e:Lxn/r;

    iget-object v7, v6, Lxn/r;->a:[B

    iget v8, v6, Lxn/r;->b:I

    iget v9, v6, Lxn/r;->c:I

    :goto_0
    if-ge v8, v9, :cond_6

    aget-byte v10, v7, v8

    const/16 v11, 0x30

    if-lt v10, v11, :cond_1

    const/16 v11, 0x39

    if-gt v10, v11, :cond_1

    add-int/lit8 v11, v10, -0x30

    goto :goto_2

    :cond_1
    const/16 v11, 0x61

    if-lt v10, v11, :cond_2

    const/16 v11, 0x66

    if-gt v10, v11, :cond_2

    add-int/lit8 v11, v10, -0x61

    goto :goto_1

    :cond_2
    const/16 v11, 0x41

    if-lt v10, v11, :cond_4

    const/16 v11, 0x46

    if-gt v10, v11, :cond_4

    add-int/lit8 v11, v10, -0x41

    :goto_1
    add-int/lit8 v11, v11, 0xa

    :goto_2
    const-wide/high16 v12, -0x1000000000000000L    # -3.105036184601418E231

    and-long/2addr v12, v4

    cmp-long v12, v12, v2

    if-nez v12, :cond_3

    const/4 v10, 0x4

    shl-long/2addr v4, v10

    int-to-long v10, v11

    or-long/2addr v4, v10

    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    new-instance p0, Lxn/f;

    invoke-direct {p0}, Lxn/f;-><init>()V

    invoke-virtual {p0, v4, v5}, Lxn/f;->l0(J)Lxn/f;

    invoke-virtual {p0, v10}, Lxn/f;->k0(I)V

    new-instance v0, Ljava/lang/NumberFormatException;

    invoke-virtual {p0}, Lxn/f;->e0()Ljava/lang/String;

    move-result-object p0

    const-string v1, "Number too large: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    if-eqz v0, :cond_5

    const/4 v1, 0x1

    goto :goto_3

    :cond_5
    new-instance p0, Ljava/lang/NumberFormatException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Expected leading [0-9a-fA-F] character but was 0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v10}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    :goto_3
    if-ne v8, v9, :cond_7

    invoke-virtual {v6}, Lxn/r;->a()Lxn/r;

    move-result-object v7

    iput-object v7, p0, Lxn/f;->e:Lxn/r;

    invoke-static {v6}, Lxn/s;->X(Lxn/r;)V

    goto :goto_4

    :cond_7
    iput v8, v6, Lxn/r;->b:I

    :goto_4
    if-nez v1, :cond_8

    iget-object v6, p0, Lxn/f;->e:Lxn/r;

    if-nez v6, :cond_0

    :cond_8
    iget-wide v1, p0, Lxn/f;->h:J

    int-to-long v6, v0

    sub-long/2addr v1, v6

    iput-wide v1, p0, Lxn/f;->h:J

    return-wide v4

    :cond_9
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "size == 0"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final X()Lxn/e;
    .locals 2

    new-instance v0, Lxn/e;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lxn/e;-><init>(Lxn/h;I)V

    return-object v0
.end method

.method public final Y(J)B
    .locals 6

    iget-wide v0, p0, Lxn/f;->h:J

    const-wide/16 v4, 0x1

    move-wide v2, p1

    invoke-static/range {v0 .. v5}, Lxn/y;->a(JJJ)V

    iget-wide v0, p0, Lxn/f;->h:J

    sub-long v2, v0, p1

    cmp-long v2, v2, p1

    if-lez v2, :cond_1

    iget-object p0, p0, Lxn/f;->e:Lxn/r;

    :goto_0
    iget v0, p0, Lxn/r;->c:I

    iget v1, p0, Lxn/r;->b:I

    sub-int/2addr v0, v1

    int-to-long v2, v0

    cmp-long v0, p1, v2

    if-gez v0, :cond_0

    long-to-int p1, p1

    add-int/2addr v1, p1

    iget-object p0, p0, Lxn/r;->a:[B

    aget-byte p0, p0, v1

    return p0

    :cond_0
    sub-long/2addr p1, v2

    iget-object p0, p0, Lxn/r;->f:Lxn/r;

    goto :goto_0

    :cond_1
    sub-long/2addr p1, v0

    iget-object p0, p0, Lxn/f;->e:Lxn/r;

    :cond_2
    iget-object p0, p0, Lxn/r;->g:Lxn/r;

    iget v0, p0, Lxn/r;->c:I

    iget v1, p0, Lxn/r;->b:I

    sub-int/2addr v0, v1

    int-to-long v2, v0

    add-long/2addr p1, v2

    const-wide/16 v2, 0x0

    cmp-long v0, p1, v2

    if-ltz v0, :cond_2

    long-to-int p1, p1

    add-int/2addr v1, p1

    iget-object p0, p0, Lxn/r;->a:[B

    aget-byte p0, p0, v1

    return p0
.end method

.method public final Z(BJJ)J
    .locals 14

    move-object v0, p0

    const-wide/16 v1, 0x0

    cmp-long v3, p2, v1

    if-ltz v3, :cond_9

    cmp-long v3, p4, p2

    if-ltz v3, :cond_9

    iget-wide v3, v0, Lxn/f;->h:J

    cmp-long v5, p4, v3

    if-lez v5, :cond_0

    move-wide v5, v3

    goto :goto_0

    :cond_0
    move-wide/from16 v5, p4

    :goto_0
    cmp-long v7, p2, v5

    const-wide/16 v8, -0x1

    if-nez v7, :cond_1

    return-wide v8

    :cond_1
    iget-object v0, v0, Lxn/f;->e:Lxn/r;

    if-nez v0, :cond_2

    return-wide v8

    :cond_2
    sub-long v10, v3, p2

    cmp-long v7, v10, p2

    if-gez v7, :cond_3

    :goto_1
    cmp-long v1, v3, p2

    if-lez v1, :cond_5

    iget-object v0, v0, Lxn/r;->g:Lxn/r;

    iget v1, v0, Lxn/r;->c:I

    iget v2, v0, Lxn/r;->b:I

    sub-int/2addr v1, v2

    int-to-long v1, v1

    sub-long/2addr v3, v1

    goto :goto_1

    :cond_3
    :goto_2
    iget v3, v0, Lxn/r;->c:I

    iget v4, v0, Lxn/r;->b:I

    sub-int/2addr v3, v4

    int-to-long v3, v3

    add-long/2addr v3, v1

    cmp-long v7, v3, p2

    if-gez v7, :cond_4

    iget-object v0, v0, Lxn/r;->f:Lxn/r;

    move-wide v1, v3

    goto :goto_2

    :cond_4
    move-wide v3, v1

    :cond_5
    move-object v2, v0

    move-wide/from16 v0, p2

    :goto_3
    cmp-long v7, v3, v5

    if-gez v7, :cond_8

    iget-object v7, v2, Lxn/r;->a:[B

    iget v10, v2, Lxn/r;->c:I

    int-to-long v10, v10

    iget v12, v2, Lxn/r;->b:I

    int-to-long v12, v12

    add-long/2addr v12, v5

    sub-long/2addr v12, v3

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v10, v10

    iget v11, v2, Lxn/r;->b:I

    int-to-long v11, v11

    add-long/2addr v11, v0

    sub-long/2addr v11, v3

    long-to-int v0, v11

    :goto_4
    if-ge v0, v10, :cond_7

    aget-byte v1, v7, v0

    move v11, p1

    if-ne v1, v11, :cond_6

    iget v1, v2, Lxn/r;->b:I

    sub-int/2addr v0, v1

    int-to-long v0, v0

    add-long/2addr v0, v3

    return-wide v0

    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_7
    move v11, p1

    iget v0, v2, Lxn/r;->c:I

    iget v1, v2, Lxn/r;->b:I

    sub-int/2addr v0, v1

    int-to-long v0, v0

    add-long/2addr v3, v0

    iget-object v2, v2, Lxn/r;->f:Lxn/r;

    move-wide v0, v3

    goto :goto_3

    :cond_8
    return-wide v8

    :cond_9
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    iget-wide v3, v0, Lxn/f;->h:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static/range {p2 .. p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v3, 0x1

    aput-object v0, v2, v3

    const/4 v0, 0x2

    invoke-static/range {p4 .. p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v2, v0

    const-string v0, "size=%s fromIndex=%s toIndex=%s"

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final a()Lxn/x;
    .locals 0

    sget-object p0, Lxn/x;->d:Lxn/w;

    return-object p0
.end method

.method public final a0(JLxn/i;)J
    .locals 11

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_c

    iget-object v2, p0, Lxn/f;->e:Lxn/r;

    const-wide/16 v3, -0x1

    if-nez v2, :cond_0

    return-wide v3

    :cond_0
    iget-wide v5, p0, Lxn/f;->h:J

    sub-long v7, v5, p1

    cmp-long v7, v7, p1

    if-gez v7, :cond_1

    :goto_0
    cmp-long v0, v5, p1

    if-lez v0, :cond_3

    iget-object v2, v2, Lxn/r;->g:Lxn/r;

    iget v0, v2, Lxn/r;->c:I

    iget v1, v2, Lxn/r;->b:I

    sub-int/2addr v0, v1

    int-to-long v0, v0

    sub-long/2addr v5, v0

    goto :goto_0

    :cond_1
    :goto_1
    iget v5, v2, Lxn/r;->c:I

    iget v6, v2, Lxn/r;->b:I

    sub-int/2addr v5, v6

    int-to-long v5, v5

    add-long/2addr v5, v0

    cmp-long v7, v5, p1

    if-gez v7, :cond_2

    iget-object v2, v2, Lxn/r;->f:Lxn/r;

    move-wide v0, v5

    goto :goto_1

    :cond_2
    move-wide v5, v0

    :cond_3
    iget-object p3, p3, Lxn/i;->e:[B

    array-length v0, p3

    const/4 v1, 0x2

    const/4 v7, 0x0

    if-ne v0, v1, :cond_7

    aget-byte v0, p3, v7

    const/4 v1, 0x1

    aget-byte p3, p3, v1

    :goto_2
    iget-wide v7, p0, Lxn/f;->h:J

    cmp-long v1, v5, v7

    if-gez v1, :cond_b

    iget-object v1, v2, Lxn/r;->a:[B

    iget v7, v2, Lxn/r;->b:I

    int-to-long v7, v7

    add-long/2addr v7, p1

    sub-long/2addr v7, v5

    long-to-int p1, v7

    iget p2, v2, Lxn/r;->c:I

    :goto_3
    if-ge p1, p2, :cond_6

    aget-byte v7, v1, p1

    if-eq v7, v0, :cond_5

    if-ne v7, p3, :cond_4

    goto :goto_4

    :cond_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_5
    :goto_4
    iget p0, v2, Lxn/r;->b:I

    goto :goto_8

    :cond_6
    iget p1, v2, Lxn/r;->c:I

    iget p2, v2, Lxn/r;->b:I

    sub-int/2addr p1, p2

    int-to-long p1, p1

    add-long/2addr v5, p1

    iget-object v2, v2, Lxn/r;->f:Lxn/r;

    move-wide p1, v5

    goto :goto_2

    :cond_7
    :goto_5
    iget-wide v0, p0, Lxn/f;->h:J

    cmp-long v0, v5, v0

    if-gez v0, :cond_b

    iget-object v0, v2, Lxn/r;->a:[B

    iget v1, v2, Lxn/r;->b:I

    int-to-long v8, v1

    add-long/2addr v8, p1

    sub-long/2addr v8, v5

    long-to-int p1, v8

    iget p2, v2, Lxn/r;->c:I

    :goto_6
    if-ge p1, p2, :cond_a

    aget-byte v1, v0, p1

    array-length v8, p3

    move v9, v7

    :goto_7
    if-ge v9, v8, :cond_9

    aget-byte v10, p3, v9

    if-ne v1, v10, :cond_8

    iget p0, v2, Lxn/r;->b:I

    :goto_8
    sub-int/2addr p1, p0

    int-to-long p0, p1

    add-long/2addr p0, v5

    return-wide p0

    :cond_8
    add-int/lit8 v9, v9, 0x1

    goto :goto_7

    :cond_9
    add-int/lit8 p1, p1, 0x1

    goto :goto_6

    :cond_a
    iget p1, v2, Lxn/r;->c:I

    iget p2, v2, Lxn/r;->b:I

    sub-int/2addr p1, p2

    int-to-long p1, p1

    add-long/2addr v5, p1

    iget-object v2, v2, Lxn/r;->f:Lxn/r;

    move-wide p1, v5

    goto :goto_5

    :cond_b
    return-wide v3

    :cond_c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "fromIndex < 0"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final b0([BII)I
    .locals 7

    array-length v0, p1

    int-to-long v1, v0

    int-to-long v3, p2

    int-to-long v5, p3

    invoke-static/range {v1 .. v6}, Lxn/y;->a(JJJ)V

    iget-object v0, p0, Lxn/f;->e:Lxn/r;

    if-nez v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    iget v1, v0, Lxn/r;->c:I

    iget v2, v0, Lxn/r;->b:I

    sub-int/2addr v1, v2

    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result p3

    iget-object v1, v0, Lxn/r;->a:[B

    iget v2, v0, Lxn/r;->b:I

    invoke-static {v1, v2, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, v0, Lxn/r;->b:I

    add-int/2addr p1, p3

    iput p1, v0, Lxn/r;->b:I

    iget-wide v1, p0, Lxn/f;->h:J

    int-to-long v3, p3

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lxn/f;->h:J

    iget p2, v0, Lxn/r;->c:I

    if-ne p1, p2, :cond_1

    invoke-virtual {v0}, Lxn/r;->a()Lxn/r;

    move-result-object p1

    iput-object p1, p0, Lxn/f;->e:Lxn/r;

    invoke-static {v0}, Lxn/s;->X(Lxn/r;)V

    :cond_1
    return p3
.end method

.method public final c0(J)[B
    .locals 6

    iget-wide v0, p0, Lxn/f;->h:J

    const-wide/16 v2, 0x0

    move-wide v4, p1

    invoke-static/range {v0 .. v5}, Lxn/y;->a(JJJ)V

    const-wide/32 v0, 0x7fffffff

    cmp-long v0, p1, v0

    if-gtz v0, :cond_2

    long-to-int p1, p1

    new-array p2, p1, [B

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_1

    sub-int v1, p1, v0

    invoke-virtual {p0, p2, v0, v1}, Lxn/f;->b0([BII)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    add-int/2addr v0, v1

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0

    :cond_1
    return-object p2

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "byteCount > Integer.MAX_VALUE: "

    invoke-static {v0, p1, p2}, Li4/e;->h(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final clone()Ljava/lang/Object;
    .locals 5

    new-instance v0, Lxn/f;

    invoke-direct {v0}, Lxn/f;-><init>()V

    iget-wide v1, p0, Lxn/f;->h:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lxn/f;->e:Lxn/r;

    invoke-virtual {v1}, Lxn/r;->c()Lxn/r;

    move-result-object v1

    iput-object v1, v0, Lxn/f;->e:Lxn/r;

    iput-object v1, v1, Lxn/r;->g:Lxn/r;

    iput-object v1, v1, Lxn/r;->f:Lxn/r;

    iget-object v1, p0, Lxn/f;->e:Lxn/r;

    :goto_0
    iget-object v1, v1, Lxn/r;->f:Lxn/r;

    iget-object v2, p0, Lxn/f;->e:Lxn/r;

    if-eq v1, v2, :cond_1

    iget-object v2, v0, Lxn/f;->e:Lxn/r;

    iget-object v2, v2, Lxn/r;->g:Lxn/r;

    invoke-virtual {v1}, Lxn/r;->c()Lxn/r;

    move-result-object v3

    invoke-virtual {v2, v3}, Lxn/r;->b(Lxn/r;)V

    goto :goto_0

    :cond_1
    iget-wide v1, p0, Lxn/f;->h:J

    iput-wide v1, v0, Lxn/f;->h:J

    :goto_1
    return-object v0
.end method

.method public final close()V
    .locals 0

    return-void
.end method

.method public final d0(JLjava/nio/charset/Charset;)Ljava/lang/String;
    .locals 6

    iget-wide v0, p0, Lxn/f;->h:J

    const-wide/16 v2, 0x0

    move-wide v4, p1

    invoke-static/range {v0 .. v5}, Lxn/y;->a(JJJ)V

    if-eqz p3, :cond_4

    const-wide/32 v0, 0x7fffffff

    cmp-long v0, p1, v0

    if-gtz v0, :cond_3

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    iget-object v0, p0, Lxn/f;->e:Lxn/r;

    iget v1, v0, Lxn/r;->b:I

    int-to-long v2, v1

    add-long/2addr v2, p1

    iget v4, v0, Lxn/r;->c:I

    int-to-long v4, v4

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    new-instance v0, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lxn/f;->c0(J)[B

    move-result-object p0

    invoke-direct {v0, p0, p3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0

    :cond_1
    new-instance v2, Ljava/lang/String;

    iget-object v3, v0, Lxn/r;->a:[B

    long-to-int v4, p1

    invoke-direct {v2, v3, v1, v4, p3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iget p3, v0, Lxn/r;->b:I

    int-to-long v3, p3

    add-long/2addr v3, p1

    long-to-int p3, v3

    iput p3, v0, Lxn/r;->b:I

    iget-wide v3, p0, Lxn/f;->h:J

    sub-long/2addr v3, p1

    iput-wide v3, p0, Lxn/f;->h:J

    iget p1, v0, Lxn/r;->c:I

    if-ne p3, p1, :cond_2

    invoke-virtual {v0}, Lxn/r;->a()Lxn/r;

    move-result-object p1

    iput-object p1, p0, Lxn/f;->e:Lxn/r;

    invoke-static {v0}, Lxn/s;->X(Lxn/r;)V

    :cond_2
    return-object v2

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p3, "byteCount > Integer.MAX_VALUE: "

    invoke-static {p3, p1, p2}, Li4/e;->h(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "charset == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final e0()Ljava/lang/String;
    .locals 3

    :try_start_0
    iget-wide v0, p0, Lxn/f;->h:J

    sget-object v2, Lxn/y;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0, v1, v2}, Lxn/f;->d0(JLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 13

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lxn/f;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lxn/f;

    iget-wide v3, p0, Lxn/f;->h:J

    iget-wide v5, p1, Lxn/f;->h:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-nez v1, :cond_3

    return v0

    :cond_3
    iget-object v1, p0, Lxn/f;->e:Lxn/r;

    iget-object p1, p1, Lxn/f;->e:Lxn/r;

    iget v3, v1, Lxn/r;->b:I

    iget v4, p1, Lxn/r;->b:I

    :goto_0
    iget-wide v7, p0, Lxn/f;->h:J

    cmp-long v7, v5, v7

    if-gez v7, :cond_8

    iget v7, v1, Lxn/r;->c:I

    sub-int/2addr v7, v3

    iget v8, p1, Lxn/r;->c:I

    sub-int/2addr v8, v4

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    int-to-long v7, v7

    move v9, v2

    :goto_1
    int-to-long v10, v9

    cmp-long v10, v10, v7

    if-gez v10, :cond_5

    add-int/lit8 v10, v3, 0x1

    iget-object v11, v1, Lxn/r;->a:[B

    aget-byte v3, v11, v3

    add-int/lit8 v11, v4, 0x1

    iget-object v12, p1, Lxn/r;->a:[B

    aget-byte v4, v12, v4

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    add-int/lit8 v9, v9, 0x1

    move v3, v10

    move v4, v11

    goto :goto_1

    :cond_5
    iget v9, v1, Lxn/r;->c:I

    if-ne v3, v9, :cond_6

    iget-object v1, v1, Lxn/r;->f:Lxn/r;

    iget v3, v1, Lxn/r;->b:I

    :cond_6
    iget v9, p1, Lxn/r;->c:I

    if-ne v4, v9, :cond_7

    iget-object p1, p1, Lxn/r;->f:Lxn/r;

    iget v4, p1, Lxn/r;->b:I

    :cond_7
    add-long/2addr v5, v7

    goto :goto_0

    :cond_8
    return v0
.end method

.method public final f()Lxn/f;
    .locals 0

    return-object p0
.end method

.method public final f0(J)Ljava/lang/String;
    .locals 1

    sget-object v0, Lxn/y;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p1, p2, v0}, Lxn/f;->d0(JLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final flush()V
    .locals 0

    return-void
.end method

.method public final g(J)Lxn/i;
    .locals 1

    new-instance v0, Lxn/i;

    invoke-virtual {p0, p1, p2}, Lxn/f;->c0(J)[B

    move-result-object p0

    invoke-direct {v0, p0}, Lxn/i;-><init>([B)V

    return-object v0
.end method

.method public final g0(J)Ljava/lang/String;
    .locals 6

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const-wide/16 v1, 0x1

    if-lez v0, :cond_0

    sub-long v3, p1, v1

    invoke-virtual {p0, v3, v4}, Lxn/f;->Y(J)B

    move-result v0

    const/16 v5, 0xd

    if-ne v0, v5, :cond_0

    invoke-virtual {p0, v3, v4}, Lxn/f;->f0(J)Ljava/lang/String;

    move-result-object p1

    const-wide/16 v0, 0x2

    invoke-virtual {p0, v0, v1}, Lxn/f;->J(J)V

    return-object p1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lxn/f;->f0(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, v2}, Lxn/f;->J(J)V

    return-object p1
.end method

.method public final h0(Lxn/n;Z)I
    .locals 18

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iget-object v1, v1, Lxn/f;->e:Lxn/r;

    const/4 v2, -0x2

    if-nez v1, :cond_1

    if-eqz p2, :cond_0

    return v2

    :cond_0
    sget-object v1, Lxn/i;->k:Lxn/i;

    invoke-virtual {v0, v1}, Ljava/util/AbstractList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    return v0

    :cond_1
    iget v3, v1, Lxn/r;->b:I

    iget v4, v1, Lxn/r;->c:I

    iget-object v0, v0, Lxn/n;->h:[I

    const/4 v5, 0x0

    const/4 v6, -0x1

    iget-object v7, v1, Lxn/r;->a:[B

    move-object v9, v1

    move v8, v5

    move v10, v6

    :goto_0
    add-int/lit8 v11, v8, 0x1

    aget v8, v0, v8

    add-int/lit8 v12, v11, 0x1

    aget v11, v0, v11

    if-eq v11, v6, :cond_2

    move v10, v11

    :cond_2
    if-nez v9, :cond_3

    goto :goto_3

    :cond_3
    const/4 v11, 0x0

    if-gez v8, :cond_b

    mul-int/lit8 v8, v8, -0x1

    add-int v13, v8, v12

    :goto_1
    add-int/lit8 v8, v3, 0x1

    aget-byte v3, v7, v3

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v14, v12, 0x1

    aget v12, v0, v12

    if-eq v3, v12, :cond_4

    return v10

    :cond_4
    if-ne v14, v13, :cond_5

    const/4 v3, 0x1

    goto :goto_2

    :cond_5
    move v3, v5

    :goto_2
    if-ne v8, v4, :cond_9

    iget-object v4, v9, Lxn/r;->f:Lxn/r;

    iget v7, v4, Lxn/r;->b:I

    iget v8, v4, Lxn/r;->c:I

    iget-object v9, v4, Lxn/r;->a:[B

    if-ne v4, v1, :cond_8

    if-nez v3, :cond_7

    :goto_3
    if-eqz p2, :cond_6

    return v2

    :cond_6
    return v10

    :cond_7
    move v4, v8

    move-object v8, v11

    goto :goto_4

    :cond_8
    move/from16 v16, v8

    move-object v8, v4

    move/from16 v4, v16

    goto :goto_4

    :cond_9
    move-object/from16 v16, v9

    move-object v9, v7

    move v7, v8

    move-object/from16 v8, v16

    :goto_4
    if-eqz v3, :cond_a

    aget v3, v0, v14

    move/from16 v16, v7

    move v7, v4

    move/from16 v4, v16

    move-object/from16 v17, v9

    move-object v9, v8

    move-object/from16 v8, v17

    goto :goto_6

    :cond_a
    move v3, v7

    move-object v7, v9

    move v12, v14

    move-object v9, v8

    goto :goto_1

    :cond_b
    add-int/lit8 v13, v3, 0x1

    aget-byte v3, v7, v3

    and-int/lit16 v3, v3, 0xff

    add-int v14, v12, v8

    :goto_5
    if-ne v12, v14, :cond_c

    return v10

    :cond_c
    aget v15, v0, v12

    if-ne v3, v15, :cond_10

    add-int/2addr v12, v8

    aget v3, v0, v12

    if-ne v13, v4, :cond_d

    iget-object v9, v9, Lxn/r;->f:Lxn/r;

    iget v4, v9, Lxn/r;->b:I

    iget v7, v9, Lxn/r;->c:I

    iget-object v8, v9, Lxn/r;->a:[B

    if-ne v9, v1, :cond_e

    move-object v9, v11

    goto :goto_6

    :cond_d
    move-object v8, v7

    move v7, v4

    move v4, v13

    :cond_e
    :goto_6
    if-ltz v3, :cond_f

    return v3

    :cond_f
    neg-int v3, v3

    move-object/from16 v16, v8

    move v8, v3

    move v3, v4

    move v4, v7

    move-object/from16 v7, v16

    goto/16 :goto_0

    :cond_10
    add-int/lit8 v12, v12, 0x1

    goto :goto_5
.end method

.method public final hashCode()I
    .locals 5

    iget-object v0, p0, Lxn/f;->e:Lxn/r;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 v1, 0x1

    :cond_1
    iget v2, v0, Lxn/r;->b:I

    iget v3, v0, Lxn/r;->c:I

    :goto_0
    if-ge v2, v3, :cond_2

    mul-int/lit8 v1, v1, 0x1f

    iget-object v4, v0, Lxn/r;->a:[B

    aget-byte v4, v4, v2

    add-int/2addr v1, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    iget-object v0, v0, Lxn/r;->f:Lxn/r;

    iget-object v2, p0, Lxn/f;->e:Lxn/r;

    if-ne v0, v2, :cond_1

    return v1
.end method

.method public final i0(I)Lxn/r;
    .locals 2

    const/4 v0, 0x1

    if-lt p1, v0, :cond_3

    const/16 v0, 0x2000

    if-gt p1, v0, :cond_3

    iget-object v1, p0, Lxn/f;->e:Lxn/r;

    if-nez v1, :cond_0

    invoke-static {}, Lxn/s;->g0()Lxn/r;

    move-result-object p1

    iput-object p1, p0, Lxn/f;->e:Lxn/r;

    iput-object p1, p1, Lxn/r;->g:Lxn/r;

    iput-object p1, p1, Lxn/r;->f:Lxn/r;

    return-object p1

    :cond_0
    iget-object p0, v1, Lxn/r;->g:Lxn/r;

    iget v1, p0, Lxn/r;->c:I

    add-int/2addr v1, p1

    if-gt v1, v0, :cond_1

    iget-boolean p1, p0, Lxn/r;->e:Z

    if-nez p1, :cond_2

    :cond_1
    invoke-static {}, Lxn/s;->g0()Lxn/r;

    move-result-object p1

    invoke-virtual {p0, p1}, Lxn/r;->b(Lxn/r;)V

    move-object p0, p1

    :cond_2
    return-object p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public final isOpen()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final bridge synthetic j(I)Lxn/g;
    .locals 0

    invoke-virtual {p0, p1}, Lxn/f;->n0(I)V

    return-object p0
.end method

.method public final j0([BII)V
    .locals 9

    if-eqz p1, :cond_1

    array-length v0, p1

    int-to-long v1, v0

    int-to-long v3, p2

    int-to-long v7, p3

    move-wide v5, v7

    invoke-static/range {v1 .. v6}, Lxn/y;->a(JJJ)V

    add-int/2addr p3, p2

    :goto_0
    if-ge p2, p3, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lxn/f;->i0(I)Lxn/r;

    move-result-object v0

    sub-int v1, p3, p2

    iget v2, v0, Lxn/r;->c:I

    rsub-int v2, v2, 0x2000

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v2, v0, Lxn/r;->a:[B

    iget v3, v0, Lxn/r;->c:I

    invoke-static {p1, p2, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v1

    iget v2, v0, Lxn/r;->c:I

    add-int/2addr v2, v1

    iput v2, v0, Lxn/r;->c:I

    goto :goto_0

    :cond_0
    iget-wide p1, p0, Lxn/f;->h:J

    add-long/2addr p1, v7

    iput-wide p1, p0, Lxn/f;->h:J

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "source == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final k(Lxn/i;)Z
    .locals 9

    iget-object v0, p1, Lxn/i;->e:[B

    array-length v1, v0

    const/4 v2, 0x0

    if-ltz v1, :cond_3

    iget-wide v3, p0, Lxn/f;->h:J

    const-wide/16 v5, 0x0

    sub-long/2addr v3, v5

    int-to-long v7, v1

    cmp-long v3, v3, v7

    if-ltz v3, :cond_3

    array-length v0, v0

    sub-int/2addr v0, v2

    if-ge v0, v1, :cond_0

    goto :goto_1

    :cond_0
    move v0, v2

    :goto_0
    if-ge v0, v1, :cond_2

    int-to-long v3, v0

    add-long/2addr v3, v5

    invoke-virtual {p0, v3, v4}, Lxn/f;->Y(J)B

    move-result v3

    add-int v4, v2, v0

    iget-object v7, p1, Lxn/i;->e:[B

    aget-byte v4, v7, v4

    if-eq v3, v4, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x1

    :cond_3
    :goto_1
    return v2
.end method

.method public final k0(I)V
    .locals 4

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lxn/f;->i0(I)Lxn/r;

    move-result-object v0

    iget v1, v0, Lxn/r;->c:I

    add-int/lit8 v2, v1, 0x1

    iput v2, v0, Lxn/r;->c:I

    int-to-byte p1, p1

    iget-object v0, v0, Lxn/r;->a:[B

    aput-byte p1, v0, v1

    iget-wide v0, p0, Lxn/f;->h:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lxn/f;->h:J

    return-void
.end method

.method public final l0(J)Lxn/f;
    .locals 8

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    const/16 p1, 0x30

    invoke-virtual {p0, p1}, Lxn/f;->k0(I)V

    return-object p0

    :cond_0
    invoke-static {p1, p2}, Ljava/lang/Long;->highestOneBit(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->numberOfTrailingZeros(J)I

    move-result v0

    const/4 v1, 0x4

    div-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lxn/f;->i0(I)Lxn/r;

    move-result-object v2

    iget v3, v2, Lxn/r;->c:I

    add-int v4, v3, v0

    :goto_0
    add-int/lit8 v4, v4, -0x1

    if-lt v4, v3, :cond_1

    sget-object v5, Lxn/f;->i:[B

    const-wide/16 v6, 0xf

    and-long/2addr v6, p1

    long-to-int v6, v6

    aget-byte v5, v5, v6

    iget-object v6, v2, Lxn/r;->a:[B

    aput-byte v5, v6, v4

    ushr-long/2addr p1, v1

    goto :goto_0

    :cond_1
    iget p1, v2, Lxn/r;->c:I

    add-int/2addr p1, v0

    iput p1, v2, Lxn/r;->c:I

    iget-wide p1, p0, Lxn/f;->h:J

    int-to-long v0, v0

    add-long/2addr p1, v0

    iput-wide p1, p0, Lxn/f;->h:J

    return-object p0
.end method

.method public final m0(I)V
    .locals 5

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lxn/f;->i0(I)Lxn/r;

    move-result-object v0

    iget v1, v0, Lxn/r;->c:I

    add-int/lit8 v2, v1, 0x1

    ushr-int/lit8 v3, p1, 0x18

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    iget-object v4, v0, Lxn/r;->a:[B

    aput-byte v3, v4, v1

    add-int/lit8 v1, v2, 0x1

    ushr-int/lit8 v3, p1, 0x10

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v4, v2

    add-int/lit8 v2, v1, 0x1

    ushr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v4, v1

    add-int/lit8 v1, v2, 0x1

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    aput-byte p1, v4, v2

    iput v1, v0, Lxn/r;->c:I

    iget-wide v0, p0, Lxn/f;->h:J

    const-wide/16 v2, 0x4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lxn/f;->h:J

    return-void
.end method

.method public final n()I
    .locals 10

    iget-wide v0, p0, Lxn/f;->h:J

    const-wide/16 v2, 0x4

    cmp-long v4, v0, v2

    if-ltz v4, :cond_2

    iget-object v4, p0, Lxn/f;->e:Lxn/r;

    iget v5, v4, Lxn/r;->b:I

    iget v6, v4, Lxn/r;->c:I

    sub-int v7, v6, v5

    const/4 v8, 0x4

    if-ge v7, v8, :cond_0

    invoke-virtual {p0}, Lxn/f;->G()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    invoke-virtual {p0}, Lxn/f;->G()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    invoke-virtual {p0}, Lxn/f;->G()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    invoke-virtual {p0}, Lxn/f;->G()B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0

    :cond_0
    add-int/lit8 v7, v5, 0x1

    iget-object v8, v4, Lxn/r;->a:[B

    aget-byte v5, v8, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x18

    add-int/lit8 v9, v7, 0x1

    aget-byte v7, v8, v7

    and-int/lit16 v7, v7, 0xff

    shl-int/lit8 v7, v7, 0x10

    or-int/2addr v5, v7

    add-int/lit8 v7, v9, 0x1

    aget-byte v9, v8, v9

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x8

    or-int/2addr v5, v9

    add-int/lit8 v9, v7, 0x1

    aget-byte v7, v8, v7

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v5, v7

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lxn/f;->h:J

    if-ne v9, v6, :cond_1

    invoke-virtual {v4}, Lxn/r;->a()Lxn/r;

    move-result-object v0

    iput-object v0, p0, Lxn/f;->e:Lxn/r;

    invoke-static {v4}, Lxn/s;->X(Lxn/r;)V

    goto :goto_0

    :cond_1
    iput v9, v4, Lxn/r;->b:I

    :goto_0
    return v5

    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "size < 4: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lxn/f;->h:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final n0(I)V
    .locals 5

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lxn/f;->i0(I)Lxn/r;

    move-result-object v0

    iget v1, v0, Lxn/r;->c:I

    add-int/lit8 v2, v1, 0x1

    ushr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    iget-object v4, v0, Lxn/r;->a:[B

    aput-byte v3, v4, v1

    add-int/lit8 v1, v2, 0x1

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    aput-byte p1, v4, v2

    iput v1, v0, Lxn/r;->c:I

    iget-wide v0, p0, Lxn/f;->h:J

    const-wide/16 v2, 0x2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lxn/f;->h:J

    return-void
.end method

.method public final bridge synthetic o(I)Lxn/g;
    .locals 0

    invoke-virtual {p0, p1}, Lxn/f;->m0(I)V

    return-object p0
.end method

.method public final o0(IILjava/lang/String;)V
    .locals 7

    if-eqz p3, :cond_d

    if-ltz p1, :cond_c

    if-lt p2, p1, :cond_b

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    if-gt p2, v0, :cond_a

    :goto_0
    if-ge p1, p2, :cond_9

    invoke-virtual {p3, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x80

    if-ge v0, v1, :cond_2

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lxn/f;->i0(I)Lxn/r;

    move-result-object v2

    iget v3, v2, Lxn/r;->c:I

    sub-int/2addr v3, p1

    rsub-int v4, v3, 0x2000

    invoke-static {p2, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    add-int/lit8 v5, p1, 0x1

    add-int/2addr p1, v3

    int-to-byte v0, v0

    iget-object v6, v2, Lxn/r;->a:[B

    aput-byte v0, v6, p1

    :goto_1
    move p1, v5

    if-ge p1, v4, :cond_1

    invoke-virtual {p3, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-lt v0, v1, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v5, p1, 0x1

    add-int/2addr p1, v3

    int-to-byte v0, v0

    aput-byte v0, v6, p1

    goto :goto_1

    :cond_1
    :goto_2
    add-int/2addr v3, p1

    iget v0, v2, Lxn/r;->c:I

    sub-int/2addr v3, v0

    add-int/2addr v0, v3

    iput v0, v2, Lxn/r;->c:I

    iget-wide v0, p0, Lxn/f;->h:J

    int-to-long v2, v3

    add-long/2addr v0, v2

    iput-wide v0, p0, Lxn/f;->h:J

    goto :goto_0

    :cond_2
    const/16 v2, 0x800

    if-ge v0, v2, :cond_3

    shr-int/lit8 v2, v0, 0x6

    or-int/lit16 v2, v2, 0xc0

    invoke-virtual {p0, v2}, Lxn/f;->k0(I)V

    and-int/lit8 v0, v0, 0x3f

    or-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lxn/f;->k0(I)V

    goto :goto_6

    :cond_3
    const v2, 0xd800

    const/16 v3, 0x3f

    if-lt v0, v2, :cond_8

    const v2, 0xdfff

    if-le v0, v2, :cond_4

    goto :goto_5

    :cond_4
    add-int/lit8 v4, p1, 0x1

    if-ge v4, p2, :cond_5

    invoke-virtual {p3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    goto :goto_3

    :cond_5
    const/4 v5, 0x0

    :goto_3
    const v6, 0xdbff

    if-gt v0, v6, :cond_7

    const v6, 0xdc00

    if-lt v5, v6, :cond_7

    if-le v5, v2, :cond_6

    goto :goto_4

    :cond_6
    const v2, -0xd801

    and-int/2addr v0, v2

    shl-int/lit8 v0, v0, 0xa

    const v2, -0xdc01

    and-int/2addr v2, v5

    or-int/2addr v0, v2

    const/high16 v2, 0x10000

    add-int/2addr v0, v2

    shr-int/lit8 v2, v0, 0x12

    or-int/lit16 v2, v2, 0xf0

    invoke-virtual {p0, v2}, Lxn/f;->k0(I)V

    shr-int/lit8 v2, v0, 0xc

    and-int/2addr v2, v3

    or-int/2addr v2, v1

    invoke-virtual {p0, v2}, Lxn/f;->k0(I)V

    shr-int/lit8 v2, v0, 0x6

    and-int/2addr v2, v3

    or-int/2addr v2, v1

    invoke-virtual {p0, v2}, Lxn/f;->k0(I)V

    and-int/2addr v0, v3

    or-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lxn/f;->k0(I)V

    add-int/lit8 p1, p1, 0x2

    goto/16 :goto_0

    :cond_7
    :goto_4
    invoke-virtual {p0, v3}, Lxn/f;->k0(I)V

    move p1, v4

    goto/16 :goto_0

    :cond_8
    :goto_5
    shr-int/lit8 v2, v0, 0xc

    or-int/lit16 v2, v2, 0xe0

    invoke-virtual {p0, v2}, Lxn/f;->k0(I)V

    shr-int/lit8 v2, v0, 0x6

    and-int/2addr v2, v3

    or-int/2addr v2, v1

    invoke-virtual {p0, v2}, Lxn/f;->k0(I)V

    and-int/lit8 v0, v0, 0x3f

    or-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lxn/f;->k0(I)V

    :goto_6
    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_0

    :cond_9
    return-void

    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "endIndex > string.length: "

    const-string v0, " > "

    invoke-static {p1, p2, v0}, Landroidx/appcompat/widget/b3;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p3, "endIndex < beginIndex: "

    const-string v0, " < "

    invoke-static {p3, p2, v0, p1}, Landroid/support/v4/media/e;->m(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p2, "beginIndex < 0: "

    invoke-static {p2, p1}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "string == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final p0(I)V
    .locals 3

    const/16 v0, 0x80

    if-ge p1, v0, :cond_0

    invoke-virtual {p0, p1}, Lxn/f;->k0(I)V

    goto :goto_0

    :cond_0
    const/16 v1, 0x800

    const/16 v2, 0x3f

    if-ge p1, v1, :cond_1

    shr-int/lit8 v1, p1, 0x6

    or-int/lit16 v1, v1, 0xc0

    invoke-virtual {p0, v1}, Lxn/f;->k0(I)V

    and-int/2addr p1, v2

    or-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lxn/f;->k0(I)V

    goto :goto_0

    :cond_1
    const/high16 v1, 0x10000

    if-ge p1, v1, :cond_3

    const v1, 0xd800

    if-lt p1, v1, :cond_2

    const v1, 0xdfff

    if-gt p1, v1, :cond_2

    invoke-virtual {p0, v2}, Lxn/f;->k0(I)V

    goto :goto_0

    :cond_2
    shr-int/lit8 v1, p1, 0xc

    or-int/lit16 v1, v1, 0xe0

    invoke-virtual {p0, v1}, Lxn/f;->k0(I)V

    shr-int/lit8 v1, p1, 0x6

    and-int/2addr v1, v2

    or-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lxn/f;->k0(I)V

    and-int/2addr p1, v2

    or-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lxn/f;->k0(I)V

    goto :goto_0

    :cond_3
    const v1, 0x10ffff

    if-gt p1, v1, :cond_4

    shr-int/lit8 v1, p1, 0x12

    or-int/lit16 v1, v1, 0xf0

    invoke-virtual {p0, v1}, Lxn/f;->k0(I)V

    shr-int/lit8 v1, p1, 0xc

    and-int/2addr v1, v2

    or-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lxn/f;->k0(I)V

    shr-int/lit8 v1, p1, 0x6

    and-int/2addr v1, v2

    or-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lxn/f;->k0(I)V

    and-int/2addr p1, v2

    or-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lxn/f;->k0(I)V

    :goto_0
    return-void

    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected code point: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final q()Z
    .locals 4

    iget-wide v0, p0, Lxn/f;->h:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final bridge synthetic r(I)Lxn/g;
    .locals 0

    invoke-virtual {p0, p1}, Lxn/f;->k0(I)V

    return-object p0
.end method

.method public final read(Ljava/nio/ByteBuffer;)I
    .locals 6

    iget-object v0, p0, Lxn/f;->e:Lxn/r;

    if-nez v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v1

    iget v2, v0, Lxn/r;->c:I

    iget v3, v0, Lxn/r;->b:I

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v2, v0, Lxn/r;->a:[B

    iget v3, v0, Lxn/r;->b:I

    invoke-virtual {p1, v2, v3, v1}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    iget p1, v0, Lxn/r;->b:I

    add-int/2addr p1, v1

    iput p1, v0, Lxn/r;->b:I

    iget-wide v2, p0, Lxn/f;->h:J

    int-to-long v4, v1

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lxn/f;->h:J

    iget v2, v0, Lxn/r;->c:I

    if-ne p1, v2, :cond_1

    invoke-virtual {v0}, Lxn/r;->a()Lxn/r;

    move-result-object p1

    iput-object p1, p0, Lxn/f;->e:Lxn/r;

    invoke-static {v0}, Lxn/s;->X(Lxn/r;)V

    :cond_1
    return v1
.end method

.method public final s(Lxn/i;)J
    .locals 2

    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1, p1}, Lxn/f;->a0(JLxn/i;)J

    move-result-wide p0

    return-wide p0
.end method

.method public final t(Lxn/n;)I
    .locals 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lxn/f;->h0(Lxn/n;Z)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    iget-object p1, p1, Lxn/n;->e:[Lxn/i;

    aget-object p1, p1, v0

    invoke-virtual {p1}, Lxn/i;->j()I

    move-result p1

    int-to-long v1, p1

    :try_start_0
    invoke-virtual {p0, v1, v2}, Lxn/f;->J(J)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 4

    iget-wide v0, p0, Lxn/f;->h:J

    const-wide/32 v2, 0x7fffffff

    cmp-long v2, v0, v2

    if-gtz v2, :cond_1

    long-to-int v0, v0

    if-nez v0, :cond_0

    sget-object p0, Lxn/i;->k:Lxn/i;

    goto :goto_0

    :cond_0
    new-instance v1, Lxn/t;

    invoke-direct {v1, p0, v0}, Lxn/t;-><init>(Lxn/f;I)V

    move-object p0, v1

    :goto_0
    invoke-virtual {p0}, Lxn/i;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "size > Integer.MAX_VALUE: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lxn/f;->h:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final w(J)Ljava/lang/String;
    .locals 11

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_3

    const-wide v0, 0x7fffffffffffffffL

    cmp-long v2, p1, v0

    const-wide/16 v3, 0x1

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    add-long v0, p1, v3

    :goto_0
    const/16 v6, 0xa

    const-wide/16 v7, 0x0

    move-object v5, p0

    move-wide v9, v0

    invoke-virtual/range {v5 .. v10}, Lxn/f;->Z(BJJ)J

    move-result-wide v5

    const-wide/16 v7, -0x1

    cmp-long v2, v5, v7

    if-eqz v2, :cond_1

    invoke-virtual {p0, v5, v6}, Lxn/f;->g0(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    iget-wide v5, p0, Lxn/f;->h:J

    cmp-long v2, v0, v5

    if-gez v2, :cond_2

    sub-long v2, v0, v3

    invoke-virtual {p0, v2, v3}, Lxn/f;->Y(J)B

    move-result v2

    const/16 v3, 0xd

    if-ne v2, v3, :cond_2

    invoke-virtual {p0, v0, v1}, Lxn/f;->Y(J)B

    move-result v2

    const/16 v3, 0xa

    if-ne v2, v3, :cond_2

    invoke-virtual {p0, v0, v1}, Lxn/f;->g0(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    new-instance v6, Lxn/f;

    invoke-direct {v6}, Lxn/f;-><init>()V

    const-wide/16 v2, 0x0

    iget-wide v0, p0, Lxn/f;->h:J

    const-wide/16 v4, 0x20

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    move-object v0, p0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Lxn/f;->U(Lxn/f;JJ)V

    new-instance v0, Ljava/io/EOFException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\\n not found: limit="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lxn/f;->h:J

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " content="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance p0, Lxn/i;

    :try_start_0
    iget-wide p1, v6, Lxn/f;->h:J

    invoke-virtual {v6, p1, p2}, Lxn/f;->c0(J)[B

    move-result-object p1
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-direct {p0, p1}, Lxn/i;-><init>([B)V

    invoke-virtual {p0}, Lxn/i;->f()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x2026

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "limit < 0: "

    invoke-static {v0, p1, p2}, Li4/e;->h(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final write(Ljava/nio/ByteBuffer;)I
    .locals 6

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    move v1, v0

    :goto_0
    if-lez v1, :cond_0

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lxn/f;->i0(I)Lxn/r;

    move-result-object v2

    iget v3, v2, Lxn/r;->c:I

    rsub-int v3, v3, 0x2000

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget-object v4, v2, Lxn/r;->a:[B

    iget v5, v2, Lxn/r;->c:I

    invoke-virtual {p1, v4, v5, v3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    sub-int/2addr v1, v3

    iget v4, v2, Lxn/r;->c:I

    add-int/2addr v4, v3

    iput v4, v2, Lxn/r;->c:I

    goto :goto_0

    :cond_0
    iget-wide v1, p0, Lxn/f;->h:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Lxn/f;->h:J

    return v0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "source == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
