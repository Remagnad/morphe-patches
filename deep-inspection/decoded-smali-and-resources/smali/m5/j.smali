.class public final Lm5/j;
.super Ljava/io/Reader;
.source "SourceFile"


# instance fields
.field public final e:Lm5/c;

.field public h:Ljava/io/InputStream;

.field public i:[B

.field public j:I

.field public k:I

.field public final l:Z

.field public m:C

.field public n:I

.field public o:I

.field public final p:Z

.field public q:[C


# direct methods
.method public constructor <init>(Lm5/c;Ljava/io/InputStream;[BIIZ)V
    .locals 1

    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    const/4 v0, 0x0

    iput-char v0, p0, Lm5/j;->m:C

    iput-object p1, p0, Lm5/j;->e:Lm5/c;

    iput-object p2, p0, Lm5/j;->h:Ljava/io/InputStream;

    iput-object p3, p0, Lm5/j;->i:[B

    iput p4, p0, Lm5/j;->j:I

    iput p5, p0, Lm5/j;->k:I

    iput-boolean p6, p0, Lm5/j;->l:Z

    if-eqz p2, :cond_0

    const/4 v0, 0x1

    :cond_0
    iput-boolean v0, p0, Lm5/j;->p:Z

    return-void
.end method


# virtual methods
.method public final N(I)V
    .locals 5

    iget v0, p0, Lm5/j;->o:I

    add-int/2addr v0, p1

    iget p0, p0, Lm5/j;->n:I

    new-instance v1, Ljava/io/CharConversionException;

    const-string v2, "Unexpected EOF in the middle of a 4-byte UTF-32 char: got "

    const-string v3, ", needed 4, at char #"

    const-string v4, ", byte #"

    invoke-static {v2, p1, v3, p0, v4}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-static {p0, v0, p1}, Lcom/honeyspace/ui/common/parser/a;->l(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/CharConversionException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final close()V
    .locals 3

    iget-object v0, p0, Lm5/j;->h:Ljava/io/InputStream;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    iput-object v1, p0, Lm5/j;->h:Ljava/io/InputStream;

    iget-object v2, p0, Lm5/j;->i:[B

    if-eqz v2, :cond_0

    iput-object v1, p0, Lm5/j;->i:[B

    iget-object p0, p0, Lm5/j;->e:Lm5/c;

    invoke-virtual {p0, v2}, Lm5/c;->b([B)V

    :cond_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_1
    return-void
.end method

.method public final read()I
    .locals 3

    .line 1
    iget-object v0, p0, Lm5/j;->q:[C

    const/4 v1, 0x1

    if-nez v0, :cond_0

    new-array v0, v1, [C

    .line 2
    iput-object v0, p0, Lm5/j;->q:[C

    .line 3
    :cond_0
    iget-object v0, p0, Lm5/j;->q:[C

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Lm5/j;->read([CII)I

    move-result v0

    if-ge v0, v1, :cond_1

    const/4 p0, -0x1

    return p0

    .line 4
    :cond_1
    iget-object p0, p0, Lm5/j;->q:[C

    aget-char p0, p0, v2

    return p0
.end method

.method public final read([CII)I
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    .line 5
    iget-object v4, v0, Lm5/j;->i:[B

    const/4 v5, -0x1

    if-nez v4, :cond_0

    return v5

    :cond_0
    const/4 v6, 0x1

    if-ge v3, v6, :cond_1

    return v3

    :cond_1
    if-ltz v2, :cond_16

    add-int v7, v2, v3

    .line 6
    array-length v8, v1

    if-gt v7, v8, :cond_16

    .line 7
    iget-char v3, v0, Lm5/j;->m:C

    const/4 v8, 0x4

    const/4 v9, 0x0

    if-eqz v3, :cond_2

    add-int/lit8 v4, v2, 0x1

    .line 8
    aput-char v3, v1, v2

    .line 9
    iput-char v9, v0, Lm5/j;->m:C

    goto/16 :goto_4

    .line 10
    :cond_2
    iget v3, v0, Lm5/j;->k:I

    iget v10, v0, Lm5/j;->j:I

    sub-int v11, v3, v10

    if-ge v11, v8, :cond_f

    .line 11
    iget v12, v0, Lm5/j;->o:I

    sub-int/2addr v3, v11

    add-int/2addr v3, v12

    iput v3, v0, Lm5/j;->o:I

    .line 12
    iget-object v3, v0, Lm5/j;->e:Lm5/c;

    const-string v12, "Strange I/O stream, returned 0 bytes on read"

    const/4 v13, 0x0

    iget-boolean v14, v0, Lm5/j;->p:Z

    if-lez v11, :cond_4

    if-lez v10, :cond_3

    .line 13
    invoke-static {v4, v10, v4, v9, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 14
    iput v9, v0, Lm5/j;->j:I

    .line 15
    :cond_3
    iput v11, v0, Lm5/j;->k:I

    goto :goto_1

    .line 16
    :cond_4
    iput v9, v0, Lm5/j;->j:I

    .line 17
    iget-object v10, v0, Lm5/j;->h:Ljava/io/InputStream;

    if-nez v10, :cond_5

    move v4, v5

    goto :goto_0

    :cond_5
    invoke-virtual {v10, v4}, Ljava/io/InputStream;->read([B)I

    move-result v4

    :goto_0
    if-ge v4, v6, :cond_7

    .line 18
    iput v9, v0, Lm5/j;->k:I

    if-gez v4, :cond_6

    if-eqz v14, :cond_d

    .line 19
    iget-object v4, v0, Lm5/j;->i:[B

    if-eqz v4, :cond_d

    .line 20
    iput-object v13, v0, Lm5/j;->i:[B

    .line 21
    invoke-virtual {v3, v4}, Lm5/c;->b([B)V

    goto :goto_3

    .line 22
    :cond_6
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v12}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 23
    :cond_7
    iput v4, v0, Lm5/j;->k:I

    .line 24
    :goto_1
    iget v4, v0, Lm5/j;->k:I

    if-ge v4, v8, :cond_c

    .line 25
    iget-object v9, v0, Lm5/j;->h:Ljava/io/InputStream;

    if-nez v9, :cond_8

    move v4, v5

    goto :goto_2

    :cond_8
    iget-object v10, v0, Lm5/j;->i:[B

    array-length v15, v10

    sub-int/2addr v15, v4

    invoke-virtual {v9, v10, v4, v15}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    :goto_2
    if-ge v4, v6, :cond_b

    if-gez v4, :cond_a

    if-eqz v14, :cond_9

    .line 26
    iget-object v1, v0, Lm5/j;->i:[B

    if-eqz v1, :cond_9

    .line 27
    iput-object v13, v0, Lm5/j;->i:[B

    .line 28
    invoke-virtual {v3, v1}, Lm5/c;->b([B)V

    .line 29
    :cond_9
    iget v1, v0, Lm5/j;->k:I

    invoke-virtual {v0, v1}, Lm5/j;->N(I)V

    throw v13

    .line 30
    :cond_a
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v12}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 31
    :cond_b
    iget v9, v0, Lm5/j;->k:I

    add-int/2addr v9, v4

    iput v9, v0, Lm5/j;->k:I

    goto :goto_1

    :cond_c
    move v9, v6

    :cond_d
    :goto_3
    if-nez v9, :cond_f

    if-nez v11, :cond_e

    return v5

    .line 32
    :cond_e
    iget v1, v0, Lm5/j;->k:I

    iget v2, v0, Lm5/j;->j:I

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lm5/j;->N(I)V

    throw v13

    :cond_f
    move v4, v2

    .line 33
    :goto_4
    iget v3, v0, Lm5/j;->k:I

    sub-int/2addr v3, v8

    :cond_10
    if-ge v4, v7, :cond_15

    .line 34
    iget v8, v0, Lm5/j;->j:I

    .line 35
    iget-boolean v9, v0, Lm5/j;->l:Z

    if-eqz v9, :cond_11

    .line 36
    iget-object v9, v0, Lm5/j;->i:[B

    aget-byte v10, v9, v8

    shl-int/lit8 v10, v10, 0x8

    add-int/lit8 v11, v8, 0x1

    aget-byte v11, v9, v11

    and-int/lit16 v11, v11, 0xff

    or-int/2addr v10, v11

    add-int/lit8 v11, v8, 0x2

    .line 37
    aget-byte v11, v9, v11

    and-int/lit16 v11, v11, 0xff

    shl-int/lit8 v11, v11, 0x8

    add-int/lit8 v12, v8, 0x3

    aget-byte v9, v9, v12

    and-int/lit16 v9, v9, 0xff

    or-int/2addr v9, v11

    goto :goto_5

    .line 38
    :cond_11
    iget-object v9, v0, Lm5/j;->i:[B

    aget-byte v10, v9, v8

    and-int/lit16 v10, v10, 0xff

    add-int/lit8 v11, v8, 0x1

    aget-byte v11, v9, v11

    and-int/lit16 v11, v11, 0xff

    shl-int/lit8 v11, v11, 0x8

    or-int/2addr v10, v11

    add-int/lit8 v11, v8, 0x2

    .line 39
    aget-byte v11, v9, v11

    and-int/lit16 v11, v11, 0xff

    add-int/lit8 v12, v8, 0x3

    aget-byte v9, v9, v12

    shl-int/lit8 v9, v9, 0x8

    or-int/2addr v9, v11

    move/from16 v16, v10

    move v10, v9

    move/from16 v9, v16

    :goto_5
    add-int/lit8 v8, v8, 0x4

    .line 40
    iput v8, v0, Lm5/j;->j:I

    if-eqz v10, :cond_14

    const v11, 0xffff

    and-int/2addr v10, v11

    add-int/lit8 v11, v10, -0x1

    const/16 v12, 0x10

    shl-int/2addr v11, v12

    or-int/2addr v9, v11

    if-gt v10, v12, :cond_13

    add-int/lit8 v10, v4, 0x1

    shr-int/lit8 v11, v9, 0xa

    const v12, 0xd800

    add-int/2addr v11, v12

    int-to-char v11, v11

    .line 41
    aput-char v11, v1, v4

    and-int/lit16 v4, v9, 0x3ff

    const v11, 0xdc00

    or-int/2addr v4, v11

    if-lt v10, v7, :cond_12

    int-to-char v1, v9

    .line 42
    iput-char v1, v0, Lm5/j;->m:C

    move v4, v10

    goto :goto_7

    :cond_12
    move v9, v4

    move v4, v10

    goto :goto_6

    :cond_13
    sub-int/2addr v4, v2

    new-array v1, v6, [Ljava/lang/Object;

    const v2, 0x10ffff

    .line 43
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, " (above 0x%08x)"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 44
    iget v2, v0, Lm5/j;->o:I

    iget v3, v0, Lm5/j;->j:I

    add-int/2addr v2, v3

    add-int/2addr v2, v5

    iget v0, v0, Lm5/j;->n:I

    add-int/2addr v0, v4

    .line 45
    new-instance v3, Ljava/io/CharConversionException;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Invalid UTF-32 character 0x"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v9}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " at char #"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", byte #"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    .line 46
    invoke-static {v4, v2, v0}, Lcom/honeyspace/ui/common/parser/a;->l(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 47
    invoke-direct {v3, v0}, Ljava/io/CharConversionException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_14
    :goto_6
    add-int/lit8 v10, v4, 0x1

    int-to-char v9, v9

    .line 48
    aput-char v9, v1, v4

    move v4, v10

    if-le v8, v3, :cond_10

    :cond_15
    :goto_7
    sub-int/2addr v4, v2

    .line 49
    iget v1, v0, Lm5/j;->n:I

    add-int/2addr v1, v4

    iput v1, v0, Lm5/j;->n:I

    return v4

    .line 50
    :cond_16
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    const-string v4, "read(buf,"

    const-string v5, ","

    const-string v6, "), cbuf["

    .line 51
    invoke-static {v4, v2, v5, v3, v6}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 52
    array-length v1, v1

    const-string v3, "]"

    .line 53
    invoke-static {v2, v1, v3}, Lcom/honeyspace/ui/common/parser/a;->l(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 54
    invoke-direct {v0, v1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
