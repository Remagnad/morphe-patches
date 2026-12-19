.class public final Lm5/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lm5/e;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lm5/b;->a:[C

    invoke-virtual {v0}, [C->clone()Ljava/lang/Object;

    sget-object v0, Lm5/b;->b:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    new-instance v0, Lm5/e;

    invoke-direct {v0}, Lm5/e;-><init>()V

    sput-object v0, Lm5/e;->a:Lm5/e;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/String;)[B
    .locals 13

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xc8

    new-array v2, v1, [B

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v5, v3

    move v6, v5

    :goto_0
    if-ge v5, v0, :cond_11

    add-int/lit8 v7, v5, 0x1

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    :goto_1
    const/16 v8, 0x7f

    if-gt v5, v8, :cond_3

    if-lt v6, v1, :cond_1

    if-nez v4, :cond_0

    new-instance v4, Lp5/c;

    invoke-direct {v4, v2, v6}, Lp5/c;-><init>([BI)V

    :cond_0
    invoke-virtual {v4}, Lp5/c;->N()V

    iget-object v1, v4, Lp5/c;->i:[B

    array-length v2, v1

    move v6, v3

    move v12, v2

    move-object v2, v1

    move v1, v12

    :cond_1
    add-int/lit8 v8, v6, 0x1

    int-to-byte v5, v5

    aput-byte v5, v2, v6

    if-lt v7, v0, :cond_2

    move v6, v8

    goto/16 :goto_5

    :cond_2
    add-int/lit8 v5, v7, 0x1

    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v6

    move v7, v5

    move v5, v6

    move v6, v8

    goto :goto_1

    :cond_3
    if-nez v4, :cond_4

    new-instance v4, Lp5/c;

    invoke-direct {v4, v2, v6}, Lp5/c;-><init>([BI)V

    :cond_4
    if-lt v6, v1, :cond_5

    invoke-virtual {v4}, Lp5/c;->N()V

    iget-object v2, v4, Lp5/c;->i:[B

    array-length v1, v2

    move v6, v3

    :cond_5
    const/16 v8, 0x800

    if-ge v5, v8, :cond_6

    add-int/lit8 v8, v6, 0x1

    shr-int/lit8 v9, v5, 0x6

    or-int/lit16 v9, v9, 0xc0

    int-to-byte v9, v9

    aput-byte v9, v2, v6

    goto/16 :goto_3

    :cond_6
    const v8, 0xd800

    if-lt v5, v8, :cond_e

    const v9, 0xdfff

    if-le v5, v9, :cond_7

    goto/16 :goto_2

    :cond_7
    const v10, 0xdbff

    if-gt v5, v10, :cond_d

    if-ge v7, v0, :cond_c

    add-int/lit8 v10, v7, 0x1

    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const v11, 0xdc00

    if-lt v7, v11, :cond_b

    if-gt v7, v9, :cond_b

    sub-int/2addr v5, v8

    shl-int/lit8 v5, v5, 0xa

    const/high16 v8, 0x10000

    add-int/2addr v5, v8

    sub-int/2addr v7, v11

    add-int/2addr v5, v7

    const v7, 0x10ffff

    if-gt v5, v7, :cond_a

    add-int/lit8 v7, v6, 0x1

    shr-int/lit8 v8, v5, 0x12

    or-int/lit16 v8, v8, 0xf0

    int-to-byte v8, v8

    aput-byte v8, v2, v6

    if-lt v7, v1, :cond_8

    invoke-virtual {v4}, Lp5/c;->N()V

    iget-object v2, v4, Lp5/c;->i:[B

    array-length v1, v2

    move v7, v3

    :cond_8
    add-int/lit8 v6, v7, 0x1

    shr-int/lit8 v8, v5, 0xc

    and-int/lit8 v8, v8, 0x3f

    or-int/lit16 v8, v8, 0x80

    int-to-byte v8, v8

    aput-byte v8, v2, v7

    if-lt v6, v1, :cond_9

    invoke-virtual {v4}, Lp5/c;->N()V

    iget-object v2, v4, Lp5/c;->i:[B

    array-length v1, v2

    move v6, v3

    :cond_9
    add-int/lit8 v7, v6, 0x1

    shr-int/lit8 v8, v5, 0x6

    and-int/lit8 v8, v8, 0x3f

    or-int/lit16 v8, v8, 0x80

    int-to-byte v8, v8

    aput-byte v8, v2, v6

    move v6, v5

    move v5, v10

    goto :goto_4

    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {v5}, Lm5/k;->Y(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Broken surrogate pair: first char 0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", second 0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "; illegal combination"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {v5}, Lm5/k;->Y(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {v5}, Lm5/k;->Y(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_e
    :goto_2
    add-int/lit8 v8, v6, 0x1

    shr-int/lit8 v9, v5, 0xc

    or-int/lit16 v9, v9, 0xe0

    int-to-byte v9, v9

    aput-byte v9, v2, v6

    if-lt v8, v1, :cond_f

    invoke-virtual {v4}, Lp5/c;->N()V

    iget-object v2, v4, Lp5/c;->i:[B

    array-length v1, v2

    move v8, v3

    :cond_f
    add-int/lit8 v6, v8, 0x1

    shr-int/lit8 v9, v5, 0x6

    and-int/lit8 v9, v9, 0x3f

    or-int/lit16 v9, v9, 0x80

    int-to-byte v9, v9

    aput-byte v9, v2, v8

    move v8, v6

    :goto_3
    move v6, v5

    move v5, v7

    move v7, v8

    :goto_4
    if-lt v7, v1, :cond_10

    invoke-virtual {v4}, Lp5/c;->N()V

    iget-object v1, v4, Lp5/c;->i:[B

    array-length v2, v1

    move v7, v3

    move v12, v2

    move-object v2, v1

    move v1, v12

    :cond_10
    add-int/lit8 v8, v7, 0x1

    and-int/lit8 v6, v6, 0x3f

    or-int/lit16 v6, v6, 0x80

    int-to-byte v6, v6

    aput-byte v6, v2, v7

    move v6, v8

    goto/16 :goto_0

    :cond_11
    :goto_5
    if-nez v4, :cond_12

    invoke-static {v2, v3, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    return-object p0

    :cond_12
    iput v6, v4, Lp5/c;->j:I

    iget p0, v4, Lp5/c;->h:I

    add-int/2addr p0, v6

    if-nez p0, :cond_13

    sget-object p0, Lp5/c;->k:[B

    goto :goto_7

    :cond_13
    new-array v0, p0, [B

    iget-object v1, v4, Lp5/c;->e:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v5, v3

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_14

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    array-length v7, v6

    invoke-static {v6, v3, v0, v5, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v5, v7

    goto :goto_6

    :cond_14
    iget-object v2, v4, Lp5/c;->i:[B

    iget v6, v4, Lp5/c;->j:I

    invoke-static {v2, v3, v0, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v2, v4, Lp5/c;->j:I

    add-int/2addr v5, v2

    if-ne v5, p0, :cond_16

    invoke-virtual {v1}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_15

    iput v3, v4, Lp5/c;->h:I

    iput v3, v4, Lp5/c;->j:I

    invoke-virtual {v1}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_15

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    :cond_15
    move-object p0, v0

    :goto_7
    return-object p0

    :cond_16
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Internal error: total len assumed to be "

    const-string v2, ", copied "

    const-string v3, " bytes"

    invoke-static {v1, p0, v2, v5, v3}, Landroid/support/v4/media/e;->n(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
