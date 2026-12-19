.class public final Lxn/q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lxn/h;


# instance fields
.field public final e:Lxn/f;

.field public final h:Lxn/v;

.field public i:Z


# direct methods
.method public constructor <init>(Lxn/v;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lxn/f;

    invoke-direct {v0}, Lxn/f;-><init>()V

    iput-object v0, p0, Lxn/q;->e:Lxn/f;

    if-eqz p1, :cond_0

    iput-object p1, p0, Lxn/q;->h:Lxn/v;

    return-void

    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "source == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final C(Lxn/f;J)J
    .locals 5

    if-eqz p1, :cond_3

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_2

    iget-boolean v2, p0, Lxn/q;->i:Z

    if-nez v2, :cond_1

    iget-object v2, p0, Lxn/q;->e:Lxn/f;

    iget-wide v3, v2, Lxn/f;->h:J

    cmp-long v0, v3, v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lxn/q;->h:Lxn/v;

    const-wide/16 v0, 0x2000

    invoke-interface {p0, v2, v0, v1}, Lxn/v;->C(Lxn/f;J)J

    move-result-wide v0

    const-wide/16 v3, -0x1

    cmp-long p0, v0, v3

    if-nez p0, :cond_0

    return-wide v3

    :cond_0
    iget-wide v0, v2, Lxn/f;->h:J

    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    invoke-virtual {v2, p1, p2, p3}, Lxn/f;->C(Lxn/f;J)J

    move-result-wide p0

    return-wide p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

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

.method public final E(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .locals 5

    if-eqz p1, :cond_2

    iget-object v0, p0, Lxn/q;->e:Lxn/f;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Lxn/q;->h:Lxn/v;

    if-eqz p0, :cond_1

    :goto_0
    const-wide/16 v1, 0x2000

    invoke-interface {p0, v0, v1, v2}, Lxn/v;->C(Lxn/f;J)J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v1, v1, v3

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lxn/f;->E(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "source == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "charset == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final G()B
    .locals 2

    const-wide/16 v0, 0x1

    invoke-virtual {p0, v0, v1}, Lxn/q;->T(J)V

    iget-object p0, p0, Lxn/q;->e:Lxn/f;

    invoke-virtual {p0}, Lxn/f;->G()B

    move-result p0

    return p0
.end method

.method public final J(J)V
    .locals 5

    iget-boolean v0, p0, Lxn/q;->i:Z

    if-nez v0, :cond_3

    :goto_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_2

    iget-object v2, p0, Lxn/q;->e:Lxn/f;

    iget-wide v3, v2, Lxn/f;->h:J

    cmp-long v0, v3, v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lxn/q;->h:Lxn/v;

    const-wide/16 v3, 0x2000

    invoke-interface {v0, v2, v3, v4}, Lxn/v;->C(Lxn/f;J)J

    move-result-wide v0

    const-wide/16 v3, -0x1

    cmp-long v0, v0, v3

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0

    :cond_1
    :goto_1
    iget-wide v0, v2, Lxn/f;->h:J

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-virtual {v2, v0, v1}, Lxn/f;->J(J)V

    sub-long/2addr p1, v0

    goto :goto_0

    :cond_2
    return-void

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final K(J)Z
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_3

    iget-boolean v0, p0, Lxn/q;->i:Z

    if-nez v0, :cond_2

    :cond_0
    iget-object v0, p0, Lxn/q;->e:Lxn/f;

    iget-wide v1, v0, Lxn/f;->h:J

    cmp-long v1, v1, p1

    if-gez v1, :cond_1

    iget-object v1, p0, Lxn/q;->h:Lxn/v;

    const-wide/16 v2, 0x2000

    invoke-interface {v1, v0, v2, v3}, Lxn/v;->C(Lxn/f;J)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "byteCount < 0: "

    invoke-static {v0, p1, p2}, Li4/e;->h(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final M()Ljava/lang/String;
    .locals 2

    const-wide v0, 0x7fffffffffffffffL

    invoke-virtual {p0, v0, v1}, Lxn/q;->w(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final N(BJJ)J
    .locals 9

    iget-boolean p2, p0, Lxn/q;->i:Z

    if-nez p2, :cond_4

    const-wide/16 p2, 0x0

    cmp-long v0, p4, p2

    if-ltz v0, :cond_3

    :goto_0
    cmp-long v0, p2, p4

    const-wide/16 v7, -0x1

    if-gez v0, :cond_2

    iget-object v1, p0, Lxn/q;->e:Lxn/f;

    move v2, p1

    move-wide v3, p2

    move-wide v5, p4

    invoke-virtual/range {v1 .. v6}, Lxn/f;->Z(BJJ)J

    move-result-wide v0

    cmp-long v2, v0, v7

    if-eqz v2, :cond_0

    return-wide v0

    :cond_0
    iget-object v0, p0, Lxn/q;->e:Lxn/f;

    iget-wide v1, v0, Lxn/f;->h:J

    cmp-long v3, v1, p4

    if-gez v3, :cond_2

    iget-object v3, p0, Lxn/q;->h:Lxn/v;

    const-wide/16 v4, 0x2000

    invoke-interface {v3, v0, v4, v5}, Lxn/v;->C(Lxn/f;J)J

    move-result-wide v3

    cmp-long v0, v3, v7

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {p2, p3, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    goto :goto_0

    :cond_2
    :goto_1
    return-wide v7

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    aput-object p2, p1, v0

    const/4 p2, 0x1

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    aput-object p3, p1, p2

    const-string p2, "fromIndex=%s toIndex=%s"

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final S()S
    .locals 2

    const-wide/16 v0, 0x2

    invoke-virtual {p0, v0, v1}, Lxn/q;->T(J)V

    iget-object p0, p0, Lxn/q;->e:Lxn/f;

    invoke-virtual {p0}, Lxn/f;->S()S

    move-result p0

    return p0
.end method

.method public final T(J)V
    .locals 0

    invoke-virtual {p0, p1, p2}, Lxn/q;->K(J)Z

    move-result p0

    if-eqz p0, :cond_0

    return-void

    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public final U()Lxn/q;
    .locals 1

    new-instance v0, Lxn/o;

    invoke-direct {v0, p0}, Lxn/o;-><init>(Lxn/h;)V

    new-instance p0, Lxn/q;

    invoke-direct {p0, v0}, Lxn/q;-><init>(Lxn/v;)V

    return-object p0
.end method

.method public final W()J
    .locals 7

    const-wide/16 v0, 0x1

    invoke-virtual {p0, v0, v1}, Lxn/q;->T(J)V

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    add-int/lit8 v2, v1, 0x1

    int-to-long v3, v2

    invoke-virtual {p0, v3, v4}, Lxn/q;->K(J)Z

    move-result v3

    iget-object v4, p0, Lxn/q;->e:Lxn/f;

    if-eqz v3, :cond_5

    int-to-long v5, v1

    invoke-virtual {v4, v5, v6}, Lxn/f;->Y(J)B

    move-result v3

    const/16 v5, 0x30

    if-lt v3, v5, :cond_0

    const/16 v5, 0x39

    if-le v3, v5, :cond_2

    :cond_0
    const/16 v5, 0x61

    if-lt v3, v5, :cond_1

    const/16 v5, 0x66

    if-le v3, v5, :cond_2

    :cond_1
    const/16 v5, 0x41

    if-lt v3, v5, :cond_3

    const/16 v5, 0x46

    if-le v3, v5, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    goto :goto_0

    :cond_3
    :goto_1
    if-eqz v1, :cond_4

    goto :goto_2

    :cond_4
    new-instance p0, Ljava/lang/NumberFormatException;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    aput-object v2, v1, v0

    const-string v0, "Expected leading [0-9a-fA-F] character but was %#x"

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    :goto_2
    invoke-virtual {v4}, Lxn/f;->W()J

    move-result-wide v0

    return-wide v0
.end method

.method public final X()Lxn/e;
    .locals 2

    new-instance v0, Lxn/e;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lxn/e;-><init>(Lxn/h;I)V

    return-object v0
.end method

.method public final Y([B)V
    .locals 7

    iget-object v0, p0, Lxn/q;->e:Lxn/f;

    const/4 v1, -0x1

    const/4 v2, 0x0

    :try_start_0
    array-length v3, p1

    int-to-long v3, v3

    invoke-virtual {p0, v3, v4}, Lxn/q;->T(J)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_0
    array-length p0, p1

    if-ge v2, p0, :cond_1

    array-length p0, p1

    sub-int/2addr p0, v2

    invoke-virtual {v0, p1, v2, p0}, Lxn/f;->b0([BII)I

    move-result p0

    if-eq p0, v1, :cond_0

    add-int/2addr v2, p0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0

    :cond_1
    return-void

    :catch_0
    move-exception p0

    :goto_1
    iget-wide v3, v0, Lxn/f;->h:J

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-lez v5, :cond_3

    long-to-int v3, v3

    invoke-virtual {v0, p1, v2, v3}, Lxn/f;->b0([BII)I

    move-result v3

    if-eq v3, v1, :cond_2

    add-int/2addr v2, v3

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    :cond_3
    throw p0
.end method

.method public final a()Lxn/x;
    .locals 0

    iget-object p0, p0, Lxn/q;->h:Lxn/v;

    invoke-interface {p0}, Lxn/v;->a()Lxn/x;

    move-result-object p0

    return-object p0
.end method

.method public final close()V
    .locals 1

    iget-boolean v0, p0, Lxn/q;->i:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lxn/q;->i:Z

    iget-object v0, p0, Lxn/q;->h:Lxn/v;

    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    iget-object p0, p0, Lxn/q;->e:Lxn/f;

    invoke-virtual {p0}, Lxn/f;->N()V

    return-void
.end method

.method public final f()Lxn/f;
    .locals 0

    iget-object p0, p0, Lxn/q;->e:Lxn/f;

    return-object p0
.end method

.method public final g(J)Lxn/i;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lxn/q;->T(J)V

    iget-object p0, p0, Lxn/q;->e:Lxn/f;

    invoke-virtual {p0, p1, p2}, Lxn/f;->g(J)Lxn/i;

    move-result-object p0

    return-object p0
.end method

.method public final isOpen()Z
    .locals 0

    iget-boolean p0, p0, Lxn/q;->i:Z

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public final k(Lxn/i;)Z
    .locals 7

    iget-object v0, p1, Lxn/i;->e:[B

    array-length v1, v0

    iget-boolean v2, p0, Lxn/q;->i:Z

    if-nez v2, :cond_5

    const/4 v2, 0x0

    if-ltz v1, :cond_4

    array-length v0, v0

    sub-int/2addr v0, v2

    if-ge v0, v1, :cond_0

    goto :goto_1

    :cond_0
    move v0, v2

    :goto_0
    if-ge v0, v1, :cond_3

    int-to-long v3, v0

    const-wide/16 v5, 0x0

    add-long/2addr v3, v5

    const-wide/16 v5, 0x1

    add-long/2addr v5, v3

    invoke-virtual {p0, v5, v6}, Lxn/q;->K(J)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    iget-object v5, p0, Lxn/q;->e:Lxn/f;

    invoke-virtual {v5, v3, v4}, Lxn/f;->Y(J)B

    move-result v3

    add-int v4, v2, v0

    iget-object v5, p1, Lxn/i;->e:[B

    aget-byte v4, v5, v4

    if-eq v3, v4, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    const/4 v2, 0x1

    :cond_4
    :goto_1
    return v2

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final n()I
    .locals 2

    const-wide/16 v0, 0x4

    invoke-virtual {p0, v0, v1}, Lxn/q;->T(J)V

    iget-object p0, p0, Lxn/q;->e:Lxn/f;

    invoke-virtual {p0}, Lxn/f;->n()I

    move-result p0

    return p0
.end method

.method public final q()Z
    .locals 4

    iget-boolean v0, p0, Lxn/q;->i:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lxn/q;->e:Lxn/f;

    invoke-virtual {v0}, Lxn/f;->q()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object p0, p0, Lxn/q;->h:Lxn/v;

    const-wide/16 v1, 0x2000

    invoke-interface {p0, v0, v1, v2}, Lxn/v;->C(Lxn/f;J)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long p0, v0, v2

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final read(Ljava/nio/ByteBuffer;)I
    .locals 5

    iget-object v0, p0, Lxn/q;->e:Lxn/f;

    iget-wide v1, v0, Lxn/f;->h:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    iget-object p0, p0, Lxn/q;->h:Lxn/v;

    const-wide/16 v1, 0x2000

    invoke-interface {p0, v0, v1, v2}, Lxn/v;->C(Lxn/f;J)J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long p0, v1, v3

    if-nez p0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    invoke-virtual {v0, p1}, Lxn/f;->read(Ljava/nio/ByteBuffer;)I

    move-result p0

    return p0
.end method

.method public final s(Lxn/i;)J
    .locals 10

    iget-boolean v0, p0, Lxn/q;->i:Z

    if-nez v0, :cond_2

    const-wide/16 v0, 0x0

    :goto_0
    iget-object v2, p0, Lxn/q;->e:Lxn/f;

    invoke-virtual {v2, v0, v1, p1}, Lxn/f;->a0(JLxn/i;)J

    move-result-wide v3

    const-wide/16 v5, -0x1

    cmp-long v7, v3, v5

    if-eqz v7, :cond_0

    goto :goto_1

    :cond_0
    iget-wide v3, v2, Lxn/f;->h:J

    iget-object v7, p0, Lxn/q;->h:Lxn/v;

    const-wide/16 v8, 0x2000

    invoke-interface {v7, v2, v8, v9}, Lxn/v;->C(Lxn/f;J)J

    move-result-wide v7

    cmp-long v2, v7, v5

    if-nez v2, :cond_1

    move-wide v3, v5

    :goto_1
    return-wide v3

    :cond_1
    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final t(Lxn/n;)I
    .locals 5

    iget-boolean v0, p0, Lxn/q;->i:Z

    if-nez v0, :cond_3

    :cond_0
    const/4 v0, 0x1

    iget-object v1, p0, Lxn/q;->e:Lxn/f;

    invoke-virtual {v1, p1, v0}, Lxn/f;->h0(Lxn/n;Z)I

    move-result v0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_1

    return v2

    :cond_1
    const/4 v3, -0x2

    if-ne v0, v3, :cond_2

    iget-object v0, p0, Lxn/q;->h:Lxn/v;

    const-wide/16 v3, 0x2000

    invoke-interface {v0, v1, v3, v4}, Lxn/v;->C(Lxn/f;J)J

    move-result-wide v0

    const-wide/16 v3, -0x1

    cmp-long v0, v0, v3

    if-nez v0, :cond_0

    return v2

    :cond_2
    iget-object p0, p1, Lxn/n;->e:[Lxn/i;

    aget-object p0, p0, v0

    invoke-virtual {p0}, Lxn/i;->j()I

    move-result p0

    int-to-long p0, p0

    invoke-virtual {v1, p0, p1}, Lxn/f;->J(J)V

    return v0

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "buffer("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lxn/q;->h:Lxn/v;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final w(J)Ljava/lang/String;
    .locals 21

    move-object/from16 v0, p0

    move-wide/from16 v7, p1

    const-wide/16 v1, 0x0

    cmp-long v1, v7, v1

    if-ltz v1, :cond_3

    const-wide v9, 0x7fffffffffffffffL

    cmp-long v1, v7, v9

    const-wide/16 v11, 0x1

    if-nez v1, :cond_0

    move-wide v13, v9

    goto :goto_0

    :cond_0
    add-long v1, v7, v11

    move-wide v13, v1

    :goto_0
    const/16 v2, 0xa

    const-wide/16 v3, 0x0

    move-object/from16 v1, p0

    move-wide v5, v13

    invoke-virtual/range {v1 .. v6}, Lxn/q;->N(BJJ)J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v3, v1, v3

    iget-object v4, v0, Lxn/q;->e:Lxn/f;

    if-eqz v3, :cond_1

    invoke-virtual {v4, v1, v2}, Lxn/f;->g0(J)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    cmp-long v1, v13, v9

    if-gez v1, :cond_2

    invoke-virtual {v0, v13, v14}, Lxn/q;->K(J)Z

    move-result v1

    if-eqz v1, :cond_2

    sub-long v1, v13, v11

    invoke-virtual {v4, v1, v2}, Lxn/f;->Y(J)B

    move-result v1

    const/16 v2, 0xd

    if-ne v1, v2, :cond_2

    add-long/2addr v11, v13

    invoke-virtual {v0, v11, v12}, Lxn/q;->K(J)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v4, v13, v14}, Lxn/f;->Y(J)B

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_2

    invoke-virtual {v4, v13, v14}, Lxn/f;->g0(J)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    new-instance v0, Lxn/f;

    invoke-direct {v0}, Lxn/f;-><init>()V

    const-wide/16 v17, 0x0

    iget-wide v1, v4, Lxn/f;->h:J

    const-wide/16 v5, 0x20

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v19

    move-object v15, v4

    move-object/from16 v16, v0

    invoke-virtual/range {v15 .. v20}, Lxn/f;->U(Lxn/f;JJ)V

    new-instance v1, Ljava/io/EOFException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\\n not found: limit="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, v4, Lxn/f;->h:J

    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " content="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v3, Lxn/i;

    :try_start_0
    iget-wide v4, v0, Lxn/f;->h:J

    invoke-virtual {v0, v4, v5}, Lxn/f;->c0(J)[B

    move-result-object v0
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-direct {v3, v0}, Lxn/i;-><init>([B)V

    invoke-virtual {v3}, Lxn/i;->f()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x2026

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v1

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1

    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "limit < 0: "

    invoke-static {v1, v7, v8}, Li4/e;->h(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
