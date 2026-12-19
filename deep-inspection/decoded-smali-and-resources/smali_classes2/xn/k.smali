.class public final Lxn/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lxn/v;


# instance fields
.field public e:I

.field public final h:Lxn/q;

.field public final i:Ljava/util/zip/Inflater;

.field public final j:Lxn/l;

.field public final k:Ljava/util/zip/CRC32;


# direct methods
.method public constructor <init>(Lxn/v;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lxn/k;->e:I

    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    iput-object v0, p0, Lxn/k;->k:Ljava/util/zip/CRC32;

    if-eqz p1, :cond_0

    new-instance v0, Ljava/util/zip/Inflater;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/zip/Inflater;-><init>(Z)V

    iput-object v0, p0, Lxn/k;->i:Ljava/util/zip/Inflater;

    sget-object v1, Lxn/m;->a:Ljava/util/logging/Logger;

    new-instance v1, Lxn/q;

    invoke-direct {v1, p1}, Lxn/q;-><init>(Lxn/v;)V

    iput-object v1, p0, Lxn/k;->h:Lxn/q;

    new-instance p1, Lxn/l;

    invoke-direct {p1, v1, v0}, Lxn/l;-><init>(Lxn/q;Ljava/util/zip/Inflater;)V

    iput-object p1, p0, Lxn/k;->j:Lxn/l;

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "source == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static N(IILjava/lang/String;)V
    .locals 3

    if-ne p1, p0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const/4 p2, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, p2

    const/4 p1, 0x2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v1, p1

    const-string p0, "%s: actual 0x%08x != expected 0x%08x"

    invoke-static {p0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final C(Lxn/f;J)J
    .locals 27

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-wide/from16 v8, p2

    const-wide/16 v0, 0x0

    cmp-long v2, v8, v0

    if-ltz v2, :cond_12

    if-nez v2, :cond_0

    return-wide v0

    :cond_0
    iget v0, v6, Lxn/k;->e:I

    iget-object v10, v6, Lxn/k;->k:Ljava/util/zip/CRC32;

    const/4 v11, 0x1

    const v12, 0xff00

    const-wide/16 v13, -0x1

    iget-object v15, v6, Lxn/k;->h:Lxn/q;

    if-nez v0, :cond_d

    const-wide/16 v0, 0xa

    invoke-virtual {v15, v0, v1}, Lxn/q;->T(J)V

    const-wide/16 v0, 0x3

    iget-object v4, v15, Lxn/q;->e:Lxn/f;

    invoke-virtual {v4, v0, v1}, Lxn/f;->Y(J)B

    move-result v21

    shr-int/lit8 v0, v21, 0x1

    and-int/2addr v0, v11

    if-ne v0, v11, :cond_1

    move/from16 v22, v11

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    move/from16 v22, v0

    :goto_0
    if-eqz v22, :cond_2

    iget-object v1, v15, Lxn/q;->e:Lxn/f;

    const-wide/16 v2, 0x0

    const-wide/16 v16, 0xa

    move-object/from16 v0, p0

    move-object/from16 v23, v4

    move-wide/from16 v4, v16

    invoke-virtual/range {v0 .. v5}, Lxn/k;->U(Lxn/f;JJ)V

    goto :goto_1

    :cond_2
    move-object/from16 v23, v4

    :goto_1
    invoke-virtual {v15}, Lxn/q;->S()S

    move-result v0

    const-string v1, "ID1ID2"

    const/16 v2, 0x1f8b

    invoke-static {v2, v0, v1}, Lxn/k;->N(IILjava/lang/String;)V

    const-wide/16 v0, 0x8

    invoke-virtual {v15, v0, v1}, Lxn/q;->J(J)V

    shr-int/lit8 v0, v21, 0x2

    and-int/2addr v0, v11

    const v24, 0xffff

    const-wide/16 v1, 0x2

    if-ne v0, v11, :cond_5

    invoke-virtual {v15, v1, v2}, Lxn/q;->T(J)V

    if-eqz v22, :cond_3

    iget-object v1, v15, Lxn/q;->e:Lxn/f;

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x2

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lxn/k;->U(Lxn/f;JJ)V

    :cond_3
    invoke-virtual/range {v23 .. v23}, Lxn/f;->S()S

    move-result v0

    sget-object v1, Lxn/y;->a:Ljava/nio/charset/Charset;

    and-int v0, v0, v24

    and-int v1, v0, v12

    ushr-int/lit8 v1, v1, 0x8

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v1

    int-to-short v0, v0

    int-to-long v4, v0

    invoke-virtual {v15, v4, v5}, Lxn/q;->T(J)V

    if-eqz v22, :cond_4

    iget-object v1, v15, Lxn/q;->e:Lxn/f;

    const-wide/16 v2, 0x0

    move-object/from16 v0, p0

    move-wide/from16 v16, v4

    invoke-virtual/range {v0 .. v5}, Lxn/k;->U(Lxn/f;JJ)V

    move-wide/from16 v0, v16

    goto :goto_2

    :cond_4
    move-wide v0, v4

    :goto_2
    invoke-virtual {v15, v0, v1}, Lxn/q;->J(J)V

    :cond_5
    shr-int/lit8 v0, v21, 0x3

    and-int/2addr v0, v11

    const-wide/16 v25, 0x1

    if-ne v0, v11, :cond_8

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const-wide v19, 0x7fffffffffffffffL

    move-object v12, v15

    invoke-virtual/range {v15 .. v20}, Lxn/q;->N(BJJ)J

    move-result-wide v15

    cmp-long v0, v15, v13

    if-eqz v0, :cond_7

    if-eqz v22, :cond_6

    iget-object v1, v12, Lxn/q;->e:Lxn/f;

    const-wide/16 v2, 0x0

    add-long v4, v15, v25

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lxn/k;->U(Lxn/f;JJ)V

    :cond_6
    add-long v0, v15, v25

    invoke-virtual {v12, v0, v1}, Lxn/q;->J(J)V

    goto :goto_3

    :cond_7
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_8
    move-object v12, v15

    :goto_3
    shr-int/lit8 v0, v21, 0x4

    and-int/2addr v0, v11

    if-ne v0, v11, :cond_b

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const-wide v19, 0x7fffffffffffffffL

    move-object v15, v12

    invoke-virtual/range {v15 .. v20}, Lxn/q;->N(BJJ)J

    move-result-wide v15

    cmp-long v0, v15, v13

    if-eqz v0, :cond_a

    if-eqz v22, :cond_9

    iget-object v1, v12, Lxn/q;->e:Lxn/f;

    const-wide/16 v2, 0x0

    add-long v4, v15, v25

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lxn/k;->U(Lxn/f;JJ)V

    :cond_9
    add-long v0, v15, v25

    invoke-virtual {v12, v0, v1}, Lxn/q;->J(J)V

    goto :goto_4

    :cond_a
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_b
    :goto_4
    if-eqz v22, :cond_c

    const-wide/16 v0, 0x2

    invoke-virtual {v12, v0, v1}, Lxn/q;->T(J)V

    invoke-virtual/range {v23 .. v23}, Lxn/f;->S()S

    move-result v0

    sget-object v1, Lxn/y;->a:Ljava/nio/charset/Charset;

    and-int v0, v0, v24

    const v1, 0xff00

    and-int/2addr v1, v0

    ushr-int/lit8 v1, v1, 0x8

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v1

    int-to-short v0, v0

    invoke-virtual {v10}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v1

    long-to-int v1, v1

    int-to-short v1, v1

    const-string v2, "FHCRC"

    invoke-static {v0, v1, v2}, Lxn/k;->N(IILjava/lang/String;)V

    invoke-virtual {v10}, Ljava/util/zip/CRC32;->reset()V

    :cond_c
    iput v11, v6, Lxn/k;->e:I

    goto :goto_5

    :cond_d
    move-object v12, v15

    :goto_5
    iget v0, v6, Lxn/k;->e:I

    const/4 v1, 0x2

    if-ne v0, v11, :cond_f

    iget-wide v2, v7, Lxn/f;->h:J

    iget-object v0, v6, Lxn/k;->j:Lxn/l;

    invoke-virtual {v0, v7, v8, v9}, Lxn/l;->C(Lxn/f;J)J

    move-result-wide v8

    cmp-long v0, v8, v13

    if-eqz v0, :cond_e

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide v4, v8

    invoke-virtual/range {v0 .. v5}, Lxn/k;->U(Lxn/f;JJ)V

    return-wide v8

    :cond_e
    iput v1, v6, Lxn/k;->e:I

    :cond_f
    iget v0, v6, Lxn/k;->e:I

    if-ne v0, v1, :cond_11

    const-wide/16 v0, 0x4

    invoke-virtual {v12, v0, v1}, Lxn/q;->T(J)V

    iget-object v2, v12, Lxn/q;->e:Lxn/f;

    invoke-virtual {v2}, Lxn/f;->n()I

    move-result v2

    sget-object v3, Lxn/y;->a:Ljava/nio/charset/Charset;

    const/high16 v3, -0x1000000

    and-int v4, v2, v3

    ushr-int/lit8 v4, v4, 0x18

    const/high16 v5, 0xff0000

    and-int v7, v2, v5

    ushr-int/lit8 v7, v7, 0x8

    or-int/2addr v4, v7

    const v7, 0xff00

    and-int/2addr v7, v2

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v4, v7

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x18

    or-int/2addr v2, v4

    invoke-virtual {v10}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v7

    long-to-int v4, v7

    const-string v7, "CRC"

    invoke-static {v2, v4, v7}, Lxn/k;->N(IILjava/lang/String;)V

    invoke-virtual {v12, v0, v1}, Lxn/q;->T(J)V

    iget-object v0, v12, Lxn/q;->e:Lxn/f;

    invoke-virtual {v0}, Lxn/f;->n()I

    move-result v0

    and-int v1, v0, v3

    ushr-int/lit8 v1, v1, 0x18

    and-int v2, v0, v5

    ushr-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    const v2, 0xff00

    and-int/2addr v2, v0

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr v0, v1

    iget-object v1, v6, Lxn/k;->i:Ljava/util/zip/Inflater;

    invoke-virtual {v1}, Ljava/util/zip/Inflater;->getBytesWritten()J

    move-result-wide v1

    long-to-int v1, v1

    const-string v2, "ISIZE"

    invoke-static {v0, v1, v2}, Lxn/k;->N(IILjava/lang/String;)V

    const/4 v0, 0x3

    iput v0, v6, Lxn/k;->e:I

    invoke-virtual {v12}, Lxn/q;->q()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_6

    :cond_10
    new-instance v0, Ljava/io/IOException;

    const-string v1, "gzip finished without exhausting source"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_11
    :goto_6
    return-wide v13

    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "byteCount < 0: "

    invoke-static {v1, v8, v9}, Li4/e;->h(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final U(Lxn/f;JJ)V
    .locals 4

    iget-object p1, p1, Lxn/f;->e:Lxn/r;

    :goto_0
    iget v0, p1, Lxn/r;->c:I

    iget v1, p1, Lxn/r;->b:I

    sub-int v2, v0, v1

    int-to-long v2, v2

    cmp-long v2, p2, v2

    if-ltz v2, :cond_0

    sub-int/2addr v0, v1

    int-to-long v0, v0

    sub-long/2addr p2, v0

    iget-object p1, p1, Lxn/r;->f:Lxn/r;

    goto :goto_0

    :cond_0
    :goto_1
    const-wide/16 v0, 0x0

    cmp-long v2, p4, v0

    if-lez v2, :cond_1

    iget v2, p1, Lxn/r;->b:I

    int-to-long v2, v2

    add-long/2addr v2, p2

    long-to-int p2, v2

    iget p3, p1, Lxn/r;->c:I

    sub-int/2addr p3, p2

    int-to-long v2, p3

    invoke-static {v2, v3, p4, p5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int p3, v2

    iget-object v2, p0, Lxn/k;->k:Ljava/util/zip/CRC32;

    iget-object v3, p1, Lxn/r;->a:[B

    invoke-virtual {v2, v3, p2, p3}, Ljava/util/zip/CRC32;->update([BII)V

    int-to-long p2, p3

    sub-long/2addr p4, p2

    iget-object p1, p1, Lxn/r;->f:Lxn/r;

    move-wide p2, v0

    goto :goto_1

    :cond_1
    return-void
.end method

.method public final a()Lxn/x;
    .locals 0

    iget-object p0, p0, Lxn/k;->h:Lxn/q;

    invoke-virtual {p0}, Lxn/q;->a()Lxn/x;

    move-result-object p0

    return-object p0
.end method

.method public final close()V
    .locals 0

    iget-object p0, p0, Lxn/k;->j:Lxn/l;

    invoke-virtual {p0}, Lxn/l;->close()V

    return-void
.end method
