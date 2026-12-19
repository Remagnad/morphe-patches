.class public final Lm5/k;
.super Ljava/io/Writer;
.source "SourceFile"


# instance fields
.field public final e:Lm5/c;

.field public h:Ljava/io/OutputStream;

.field public i:[B

.field public final j:I

.field public k:I

.field public l:I


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;Lm5/c;)V
    .locals 4

    invoke-direct {p0}, Ljava/io/Writer;-><init>()V

    iput-object p2, p0, Lm5/k;->e:Lm5/c;

    iput-object p1, p0, Lm5/k;->h:Ljava/io/OutputStream;

    iget-object p1, p2, Lm5/c;->f:[B

    invoke-static {p1}, Lm5/c;->a(Ljava/lang/Object;)V

    iget-object p1, p2, Lm5/c;->d:Lp5/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lp5/a;->c:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    const/4 v2, 0x0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iget-object p1, p1, Lp5/a;->a:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->getAndSet(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    if-eqz p1, :cond_1

    array-length v1, p1

    if-ge v1, v0, :cond_2

    :cond_1
    new-array p1, v0, [B

    :cond_2
    iput-object p1, p2, Lm5/c;->f:[B

    iput-object p1, p0, Lm5/k;->i:[B

    array-length p1, p1

    add-int/lit8 p1, p1, -0x4

    iput p1, p0, Lm5/k;->j:I

    iput v2, p0, Lm5/k;->k:I

    return-void
.end method

.method public static U(I)V
    .locals 1

    new-instance v0, Ljava/io/IOException;

    invoke-static {p0}, Lm5/k;->Y(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static Y(I)Ljava/lang/String;
    .locals 3

    const v0, 0x10ffff

    const-string v1, "Illegal character point (0x"

    if-le p0, v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ") to output; max is 0x10FFFF as per RFC 4627"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const v0, 0xd800

    if-lt p0, v0, :cond_2

    const v0, 0xdbff

    const-string v1, ")"

    if-gt p0, v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unmatched first part of surrogate pair (0x"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unmatched second part of surrogate pair (0x"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ") to output"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final N(I)I
    .locals 3

    iget v0, p0, Lm5/k;->l:I

    const/4 v1, 0x0

    iput v1, p0, Lm5/k;->l:I

    const p0, 0xdc00

    if-lt p1, p0, :cond_0

    const v1, 0xdfff

    if-gt p1, v1, :cond_0

    const v1, 0xd800

    sub-int/2addr v0, v1

    shl-int/lit8 v0, v0, 0xa

    const/high16 v1, 0x10000

    add-int/2addr v0, v1

    sub-int/2addr p1, p0

    add-int/2addr p1, v0

    return p1

    :cond_0
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Broken surrogate pair: first char 0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", second 0x"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "; illegal combination"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final append(C)Ljava/io/Writer;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lm5/k;->write(I)V

    return-object p0
.end method

.method public final append(C)Ljava/lang/Appendable;
    .locals 0

    .line 2
    invoke-virtual {p0, p1}, Lm5/k;->write(I)V

    return-object p0
.end method

.method public final close()V
    .locals 7

    iget-object v0, p0, Lm5/k;->h:Ljava/io/OutputStream;

    if-eqz v0, :cond_5

    iget v1, p0, Lm5/k;->k:I

    const/4 v2, 0x0

    if-lez v1, :cond_0

    iget-object v3, p0, Lm5/k;->i:[B

    invoke-virtual {v0, v3, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    iput v2, p0, Lm5/k;->k:I

    :cond_0
    iget-object v0, p0, Lm5/k;->h:Ljava/io/OutputStream;

    const/4 v1, 0x0

    iput-object v1, p0, Lm5/k;->h:Ljava/io/OutputStream;

    iget-object v3, p0, Lm5/k;->i:[B

    if-eqz v3, :cond_3

    iput-object v1, p0, Lm5/k;->i:[B

    iget-object v4, p0, Lm5/k;->e:Lm5/c;

    iget-object v5, v4, Lm5/c;->f:[B

    if-eq v3, v5, :cond_2

    array-length v6, v3

    array-length v5, v5

    if-lt v6, v5, :cond_1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Trying to release buffer smaller than original"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_0
    iput-object v1, v4, Lm5/c;->f:[B

    iget-object v4, v4, Lm5/c;->d:Lp5/a;

    iget-object v4, v4, Lp5/a;->a:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    const/4 v5, 0x1

    invoke-virtual {v4, v5, v3}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->set(ILjava/lang/Object;)V

    :cond_3
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    iget v0, p0, Lm5/k;->l:I

    iput v2, p0, Lm5/k;->l:I

    if-gtz v0, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {v0}, Lm5/k;->U(I)V

    throw v1

    :cond_5
    :goto_1
    return-void
.end method

.method public final flush()V
    .locals 4

    iget-object v0, p0, Lm5/k;->h:Ljava/io/OutputStream;

    if-eqz v0, :cond_1

    iget v1, p0, Lm5/k;->k:I

    if-lez v1, :cond_0

    iget-object v2, p0, Lm5/k;->i:[B

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1}, Ljava/io/OutputStream;->write([BII)V

    iput v3, p0, Lm5/k;->k:I

    :cond_0
    iget-object p0, p0, Lm5/k;->h:Ljava/io/OutputStream;

    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    :cond_1
    return-void
.end method

.method public final write(I)V
    .locals 5

    .line 30
    iget v0, p0, Lm5/k;->l:I

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 31
    invoke-virtual {p0, p1}, Lm5/k;->N(I)I

    move-result p1

    goto :goto_0

    :cond_0
    const v0, 0xd800

    if-lt p1, v0, :cond_2

    const v0, 0xdfff

    if-gt p1, v0, :cond_2

    const v0, 0xdbff

    if-gt p1, v0, :cond_1

    .line 32
    iput p1, p0, Lm5/k;->l:I

    return-void

    .line 33
    :cond_1
    invoke-static {p1}, Lm5/k;->U(I)V

    throw v1

    .line 34
    :cond_2
    :goto_0
    iget v0, p0, Lm5/k;->k:I

    iget v2, p0, Lm5/k;->j:I

    if-lt v0, v2, :cond_3

    .line 35
    iget-object v2, p0, Lm5/k;->h:Ljava/io/OutputStream;

    iget-object v3, p0, Lm5/k;->i:[B

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v0}, Ljava/io/OutputStream;->write([BII)V

    .line 36
    iput v4, p0, Lm5/k;->k:I

    :cond_3
    const/16 v0, 0x80

    if-ge p1, v0, :cond_4

    .line 37
    iget-object v0, p0, Lm5/k;->i:[B

    iget v1, p0, Lm5/k;->k:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lm5/k;->k:I

    int-to-byte p0, p1

    aput-byte p0, v0, v1

    goto :goto_2

    .line 38
    :cond_4
    iget v2, p0, Lm5/k;->k:I

    const/16 v3, 0x800

    if-ge p1, v3, :cond_5

    .line 39
    iget-object v1, p0, Lm5/k;->i:[B

    add-int/lit8 v3, v2, 0x1

    shr-int/lit8 v4, p1, 0x6

    or-int/lit16 v4, v4, 0xc0

    int-to-byte v4, v4

    aput-byte v4, v1, v2

    add-int/lit8 v2, v3, 0x1

    and-int/lit8 p1, p1, 0x3f

    or-int/2addr p1, v0

    int-to-byte p1, p1

    .line 40
    aput-byte p1, v1, v3

    goto :goto_1

    :cond_5
    const v3, 0xffff

    if-gt p1, v3, :cond_6

    .line 41
    iget-object v1, p0, Lm5/k;->i:[B

    add-int/lit8 v3, v2, 0x1

    shr-int/lit8 v4, p1, 0xc

    or-int/lit16 v4, v4, 0xe0

    int-to-byte v4, v4

    aput-byte v4, v1, v2

    add-int/lit8 v2, v3, 0x1

    shr-int/lit8 v4, p1, 0x6

    and-int/lit8 v4, v4, 0x3f

    or-int/2addr v4, v0

    int-to-byte v4, v4

    .line 42
    aput-byte v4, v1, v3

    add-int/lit8 v3, v2, 0x1

    and-int/lit8 p1, p1, 0x3f

    or-int/2addr p1, v0

    int-to-byte p1, p1

    .line 43
    aput-byte p1, v1, v2

    move v2, v3

    goto :goto_1

    :cond_6
    const v3, 0x10ffff

    if-gt p1, v3, :cond_7

    .line 44
    iget-object v1, p0, Lm5/k;->i:[B

    add-int/lit8 v3, v2, 0x1

    shr-int/lit8 v4, p1, 0x12

    or-int/lit16 v4, v4, 0xf0

    int-to-byte v4, v4

    aput-byte v4, v1, v2

    add-int/lit8 v2, v3, 0x1

    shr-int/lit8 v4, p1, 0xc

    and-int/lit8 v4, v4, 0x3f

    or-int/2addr v4, v0

    int-to-byte v4, v4

    .line 45
    aput-byte v4, v1, v3

    add-int/lit8 v3, v2, 0x1

    shr-int/lit8 v4, p1, 0x6

    and-int/lit8 v4, v4, 0x3f

    or-int/2addr v4, v0

    int-to-byte v4, v4

    .line 46
    aput-byte v4, v1, v2

    add-int/lit8 v2, v3, 0x1

    and-int/lit8 p1, p1, 0x3f

    or-int/2addr p1, v0

    int-to-byte p1, p1

    .line 47
    aput-byte p1, v1, v3

    .line 48
    :goto_1
    iput v2, p0, Lm5/k;->k:I

    :goto_2
    return-void

    .line 49
    :cond_7
    invoke-static {p1}, Lm5/k;->U(I)V

    throw v1
.end method

.method public final write(Ljava/lang/String;)V
    .locals 2

    .line 50
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lm5/k;->write(Ljava/lang/String;II)V

    return-void
.end method

.method public final write(Ljava/lang/String;II)V
    .locals 6

    const/4 v0, 0x2

    if-ge p3, v0, :cond_1

    const/4 v0, 0x1

    if-ne p3, v0, :cond_0

    .line 51
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-virtual {p0, p1}, Lm5/k;->write(I)V

    :cond_0
    return-void

    .line 52
    :cond_1
    iget v0, p0, Lm5/k;->l:I

    if-lez v0, :cond_2

    add-int/lit8 v0, p2, 0x1

    .line 53
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    add-int/lit8 p3, p3, -0x1

    .line 54
    invoke-virtual {p0, p2}, Lm5/k;->N(I)I

    move-result p2

    invoke-virtual {p0, p2}, Lm5/k;->write(I)V

    move p2, v0

    .line 55
    :cond_2
    iget v0, p0, Lm5/k;->k:I

    .line 56
    iget-object v1, p0, Lm5/k;->i:[B

    add-int/2addr p3, p2

    :goto_0
    if-ge p2, p3, :cond_e

    .line 57
    iget v2, p0, Lm5/k;->j:I

    if-lt v0, v2, :cond_3

    .line 58
    iget-object v3, p0, Lm5/k;->h:Ljava/io/OutputStream;

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v4, v0}, Ljava/io/OutputStream;->write([BII)V

    move v0, v4

    :cond_3
    add-int/lit8 v3, p2, 0x1

    .line 59
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    const/16 v4, 0x80

    if-ge p2, v4, :cond_7

    add-int/lit8 v5, v0, 0x1

    int-to-byte p2, p2

    .line 60
    aput-byte p2, v1, v0

    sub-int p2, p3, v3

    sub-int/2addr v2, v5

    if-le p2, v2, :cond_4

    move p2, v2

    :cond_4
    add-int v2, p2, v3

    :goto_1
    move p2, v3

    move v0, v5

    if-lt p2, v2, :cond_5

    goto :goto_0

    :cond_5
    add-int/lit8 v3, p2, 0x1

    .line 61
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p2

    if-lt p2, v4, :cond_6

    goto :goto_2

    :cond_6
    add-int/lit8 v5, v0, 0x1

    int-to-byte p2, p2

    .line 62
    aput-byte p2, v1, v0

    goto :goto_1

    :cond_7
    :goto_2
    const/16 v2, 0x800

    if-ge p2, v2, :cond_8

    add-int/lit8 v2, v0, 0x1

    shr-int/lit8 v5, p2, 0x6

    or-int/lit16 v5, v5, 0xc0

    int-to-byte v5, v5

    .line 63
    aput-byte v5, v1, v0

    add-int/lit8 v0, v2, 0x1

    and-int/lit8 p2, p2, 0x3f

    or-int/2addr p2, v4

    int-to-byte p2, p2

    .line 64
    aput-byte p2, v1, v2

    goto/16 :goto_4

    :cond_8
    const v2, 0xd800

    if-lt p2, v2, :cond_d

    const v2, 0xdfff

    if-le p2, v2, :cond_9

    goto :goto_3

    :cond_9
    const v2, 0xdbff

    const/4 v5, 0x0

    if-gt p2, v2, :cond_c

    .line 65
    iput p2, p0, Lm5/k;->l:I

    if-lt v3, p3, :cond_a

    goto :goto_5

    :cond_a
    add-int/lit8 p2, v3, 0x1

    .line 66
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {p0, v2}, Lm5/k;->N(I)I

    move-result v2

    const v3, 0x10ffff

    if-gt v2, v3, :cond_b

    add-int/lit8 v3, v0, 0x1

    shr-int/lit8 v5, v2, 0x12

    or-int/lit16 v5, v5, 0xf0

    int-to-byte v5, v5

    .line 67
    aput-byte v5, v1, v0

    add-int/lit8 v0, v3, 0x1

    shr-int/lit8 v5, v2, 0xc

    and-int/lit8 v5, v5, 0x3f

    or-int/2addr v5, v4

    int-to-byte v5, v5

    .line 68
    aput-byte v5, v1, v3

    add-int/lit8 v3, v0, 0x1

    shr-int/lit8 v5, v2, 0x6

    and-int/lit8 v5, v5, 0x3f

    or-int/2addr v5, v4

    int-to-byte v5, v5

    .line 69
    aput-byte v5, v1, v0

    add-int/lit8 v0, v3, 0x1

    and-int/lit8 v2, v2, 0x3f

    or-int/2addr v2, v4

    int-to-byte v2, v2

    .line 70
    aput-byte v2, v1, v3

    goto/16 :goto_0

    .line 71
    :cond_b
    iput v0, p0, Lm5/k;->k:I

    .line 72
    invoke-static {v2}, Lm5/k;->U(I)V

    throw v5

    .line 73
    :cond_c
    iput v0, p0, Lm5/k;->k:I

    .line 74
    invoke-static {p2}, Lm5/k;->U(I)V

    throw v5

    :cond_d
    :goto_3
    add-int/lit8 v2, v0, 0x1

    shr-int/lit8 v5, p2, 0xc

    or-int/lit16 v5, v5, 0xe0

    int-to-byte v5, v5

    .line 75
    aput-byte v5, v1, v0

    add-int/lit8 v0, v2, 0x1

    shr-int/lit8 v5, p2, 0x6

    and-int/lit8 v5, v5, 0x3f

    or-int/2addr v5, v4

    int-to-byte v5, v5

    .line 76
    aput-byte v5, v1, v2

    add-int/lit8 v2, v0, 0x1

    and-int/lit8 p2, p2, 0x3f

    or-int/2addr p2, v4

    int-to-byte p2, p2

    .line 77
    aput-byte p2, v1, v0

    move v0, v2

    :goto_4
    move p2, v3

    goto/16 :goto_0

    .line 78
    :cond_e
    :goto_5
    iput v0, p0, Lm5/k;->k:I

    return-void
.end method

.method public final write([C)V
    .locals 2

    .line 1
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lm5/k;->write([CII)V

    return-void
.end method

.method public final write([CII)V
    .locals 6

    const/4 v0, 0x2

    if-ge p3, v0, :cond_1

    const/4 v0, 0x1

    if-ne p3, v0, :cond_0

    .line 2
    aget-char p1, p1, p2

    invoke-virtual {p0, p1}, Lm5/k;->write(I)V

    :cond_0
    return-void

    .line 3
    :cond_1
    iget v0, p0, Lm5/k;->l:I

    if-lez v0, :cond_2

    add-int/lit8 v0, p2, 0x1

    .line 4
    aget-char p2, p1, p2

    add-int/lit8 p3, p3, -0x1

    .line 5
    invoke-virtual {p0, p2}, Lm5/k;->N(I)I

    move-result p2

    invoke-virtual {p0, p2}, Lm5/k;->write(I)V

    move p2, v0

    .line 6
    :cond_2
    iget v0, p0, Lm5/k;->k:I

    .line 7
    iget-object v1, p0, Lm5/k;->i:[B

    add-int/2addr p3, p2

    :goto_0
    if-ge p2, p3, :cond_e

    .line 8
    iget v2, p0, Lm5/k;->j:I

    if-lt v0, v2, :cond_3

    .line 9
    iget-object v3, p0, Lm5/k;->h:Ljava/io/OutputStream;

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v4, v0}, Ljava/io/OutputStream;->write([BII)V

    move v0, v4

    :cond_3
    add-int/lit8 v3, p2, 0x1

    .line 10
    aget-char p2, p1, p2

    const/16 v4, 0x80

    if-ge p2, v4, :cond_7

    add-int/lit8 v5, v0, 0x1

    int-to-byte p2, p2

    .line 11
    aput-byte p2, v1, v0

    sub-int p2, p3, v3

    sub-int/2addr v2, v5

    if-le p2, v2, :cond_4

    move p2, v2

    :cond_4
    add-int v2, p2, v3

    :goto_1
    move p2, v3

    move v0, v5

    if-lt p2, v2, :cond_5

    goto :goto_0

    :cond_5
    add-int/lit8 v3, p2, 0x1

    .line 12
    aget-char p2, p1, p2

    if-lt p2, v4, :cond_6

    goto :goto_2

    :cond_6
    add-int/lit8 v5, v0, 0x1

    int-to-byte p2, p2

    .line 13
    aput-byte p2, v1, v0

    goto :goto_1

    :cond_7
    :goto_2
    const/16 v2, 0x800

    if-ge p2, v2, :cond_8

    add-int/lit8 v2, v0, 0x1

    shr-int/lit8 v5, p2, 0x6

    or-int/lit16 v5, v5, 0xc0

    int-to-byte v5, v5

    .line 14
    aput-byte v5, v1, v0

    add-int/lit8 v0, v2, 0x1

    and-int/lit8 p2, p2, 0x3f

    or-int/2addr p2, v4

    int-to-byte p2, p2

    .line 15
    aput-byte p2, v1, v2

    goto/16 :goto_4

    :cond_8
    const v2, 0xd800

    if-lt p2, v2, :cond_d

    const v2, 0xdfff

    if-le p2, v2, :cond_9

    goto :goto_3

    :cond_9
    const v2, 0xdbff

    const/4 v5, 0x0

    if-gt p2, v2, :cond_c

    .line 16
    iput p2, p0, Lm5/k;->l:I

    if-lt v3, p3, :cond_a

    goto :goto_5

    :cond_a
    add-int/lit8 p2, v3, 0x1

    .line 17
    aget-char v2, p1, v3

    invoke-virtual {p0, v2}, Lm5/k;->N(I)I

    move-result v2

    const v3, 0x10ffff

    if-gt v2, v3, :cond_b

    add-int/lit8 v3, v0, 0x1

    shr-int/lit8 v5, v2, 0x12

    or-int/lit16 v5, v5, 0xf0

    int-to-byte v5, v5

    .line 18
    aput-byte v5, v1, v0

    add-int/lit8 v0, v3, 0x1

    shr-int/lit8 v5, v2, 0xc

    and-int/lit8 v5, v5, 0x3f

    or-int/2addr v5, v4

    int-to-byte v5, v5

    .line 19
    aput-byte v5, v1, v3

    add-int/lit8 v3, v0, 0x1

    shr-int/lit8 v5, v2, 0x6

    and-int/lit8 v5, v5, 0x3f

    or-int/2addr v5, v4

    int-to-byte v5, v5

    .line 20
    aput-byte v5, v1, v0

    add-int/lit8 v0, v3, 0x1

    and-int/lit8 v2, v2, 0x3f

    or-int/2addr v2, v4

    int-to-byte v2, v2

    .line 21
    aput-byte v2, v1, v3

    goto/16 :goto_0

    .line 22
    :cond_b
    iput v0, p0, Lm5/k;->k:I

    .line 23
    invoke-static {v2}, Lm5/k;->U(I)V

    throw v5

    .line 24
    :cond_c
    iput v0, p0, Lm5/k;->k:I

    .line 25
    invoke-static {p2}, Lm5/k;->U(I)V

    throw v5

    :cond_d
    :goto_3
    add-int/lit8 v2, v0, 0x1

    shr-int/lit8 v5, p2, 0xc

    or-int/lit16 v5, v5, 0xe0

    int-to-byte v5, v5

    .line 26
    aput-byte v5, v1, v0

    add-int/lit8 v0, v2, 0x1

    shr-int/lit8 v5, p2, 0x6

    and-int/lit8 v5, v5, 0x3f

    or-int/2addr v5, v4

    int-to-byte v5, v5

    .line 27
    aput-byte v5, v1, v2

    add-int/lit8 v2, v0, 0x1

    and-int/lit8 p2, p2, 0x3f

    or-int/2addr p2, v4

    int-to-byte p2, p2

    .line 28
    aput-byte p2, v1, v0

    move v0, v2

    :goto_4
    move p2, v3

    goto/16 :goto_0

    .line 29
    :cond_e
    :goto_5
    iput v0, p0, Lm5/k;->k:I

    return-void
.end method
