.class public final Lln/f;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:I

.field public b:B

.field public c:I

.field public d:I

.field public e:I

.field public f:[C

.field public final g:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-string v0, "source"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lln/f;->g:Ljava/lang/String;

    const/16 p1, 0xc

    iput-byte p1, p0, Lln/f;->b:B

    const/4 p1, -0x1

    iput p1, p0, Lln/f;->d:I

    const/16 p1, 0x10

    new-array p1, p1, [C

    iput-object p1, p0, Lln/f;->f:[C

    invoke-virtual {p0}, Lln/f;->g()V

    return-void
.end method

.method public static synthetic d(Lln/f;Ljava/lang/String;)V
    .locals 1

    iget v0, p0, Lln/f;->a:I

    invoke-virtual {p0, v0, p1}, Lln/f;->c(ILjava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public final a(C)V
    .locals 3

    iget v0, p0, Lln/f;->e:I

    iget-object v1, p0, Lln/f;->f:[C

    array-length v2, v1

    if-lt v0, v2, :cond_0

    array-length v0, v1

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([CI)[C

    move-result-object v0

    const-string v1, "java.util.Arrays.copyOf(this, newSize)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lln/f;->f:[C

    :cond_0
    iget-object v0, p0, Lln/f;->f:[C

    iget v1, p0, Lln/f;->e:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lln/f;->e:I

    aput-char p1, v0, v1

    return-void
.end method

.method public final b(IILjava/lang/String;)V
    .locals 5

    sub-int/2addr p2, p1

    iget v0, p0, Lln/f;->e:I

    add-int v1, v0, p2

    iget-object v2, p0, Lln/f;->f:[C

    array-length v3, v2

    if-le v1, v3, :cond_1

    array-length v3, v2

    mul-int/lit8 v3, v3, 0x2

    if-ge v1, v3, :cond_0

    move v1, v3

    :cond_0
    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([CI)[C

    move-result-object v1

    const-string v2, "java.util.Arrays.copyOf(this, newSize)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, p0, Lln/f;->f:[C

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_2

    iget-object v2, p0, Lln/f;->f:[C

    add-int v3, v0, v1

    add-int v4, p1, v1

    invoke-virtual {p3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    aput-char v4, v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    iget p1, p0, Lln/f;->e:I

    add-int/2addr p1, p2

    iput p1, p0, Lln/f;->e:I

    return-void
.end method

.method public final c(ILjava/lang/String;)V
    .locals 1

    const-string v0, "message"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lln/f;->g:Ljava/lang/String;

    invoke-static {p2, p1, p0}, Lt5/f;->f(Ljava/lang/String;ILjava/lang/String;)Lln/d;

    move-result-object p0

    throw p0
.end method

.method public final e(ILjava/lang/String;)I
    .locals 2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_6

    invoke-virtual {p2, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 p2, 0x30

    if-le p2, p1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v0, 0x39

    if-lt v0, p1, :cond_2

    sub-int/2addr p1, p2

    goto :goto_4

    :cond_2
    :goto_1
    const/16 p2, 0x61

    if-le p2, p1, :cond_3

    goto :goto_2

    :cond_3
    const/16 v0, 0x66

    if-lt v0, p1, :cond_4

    goto :goto_3

    :cond_4
    :goto_2
    const/16 p2, 0x41

    if-gt p2, p1, :cond_5

    const/16 v0, 0x46

    if-lt v0, p1, :cond_5

    :goto_3
    sub-int/2addr p1, p2

    add-int/lit8 p1, p1, 0xa

    :goto_4
    return p1

    :cond_5
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Invalid toHexChar char \'"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p1, "\' in unicode escape"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget p2, p0, Lln/f;->a:I

    invoke-virtual {p0, p2, p1}, Lln/f;->c(ILjava/lang/String;)V

    throw v1

    :cond_6
    const-string p2, "Unexpected EOF during unicode escape"

    invoke-virtual {p0, p1, p2}, Lln/f;->c(ILjava/lang/String;)V

    throw v1
.end method

.method public final f()Z
    .locals 2

    iget-byte p0, p0, Lln/f;->b:B

    const/4 v0, 0x1

    if-eqz p0, :cond_0

    if-eq p0, v0, :cond_0

    const/4 v1, 0x6

    if-eq p0, v1, :cond_0

    const/16 v1, 0x8

    if-eq p0, v1, :cond_0

    const/16 v1, 0xa

    if-eq p0, v1, :cond_0

    const/4 v0, 0x0

    :cond_0
    return v0
.end method

.method public final g()V
    .locals 12

    iget v0, p0, Lln/f;->a:I

    :goto_0
    iget-object v1, p0, Lln/f;->g:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0xc

    if-ge v0, v2, :cond_15

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x7e

    const/4 v5, 0x0

    if-ge v2, v4, :cond_0

    sget-object v6, Lln/b;->b:[B

    aget-byte v2, v6, v2

    goto :goto_1

    :cond_0
    move v2, v5

    :goto_1
    const/4 v6, 0x1

    const/4 v7, 0x4

    if-eqz v2, :cond_e

    if-eq v2, v6, :cond_2

    const/4 v1, 0x3

    if-eq v2, v1, :cond_1

    iput v0, p0, Lln/f;->c:I

    iput-byte v2, p0, Lln/f;->b:B

    add-int/2addr v0, v6

    iput v0, p0, Lln/f;->a:I

    return-void

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    iput v0, p0, Lln/f;->c:I

    iput v5, p0, Lln/f;->e:I

    add-int/2addr v0, v6

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v4, 0x0

    const-string v8, "EOF"

    if-ge v0, v2, :cond_d

    move v2, v0

    move v9, v2

    :goto_2
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v10

    const/16 v11, 0x22

    if-eq v10, v11, :cond_b

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v10

    const/16 v11, 0x5c

    if-ne v10, v11, :cond_9

    invoke-virtual {p0, v9, v2, v1}, Lln/f;->b(IILjava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v2, v9, :cond_3

    move v9, v6

    goto :goto_3

    :cond_3
    move v9, v5

    :goto_3
    if-eqz v9, :cond_8

    add-int/lit8 v9, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v10, 0x75

    if-ne v2, v10, :cond_4

    add-int/lit8 v2, v9, 0x1

    invoke-virtual {p0, v9, v1}, Lln/f;->e(ILjava/lang/String;)I

    move-result v9

    shl-int/2addr v9, v3

    add-int/lit8 v10, v2, 0x1

    invoke-virtual {p0, v2, v1}, Lln/f;->e(ILjava/lang/String;)I

    move-result v2

    shl-int/lit8 v2, v2, 0x8

    add-int/2addr v9, v2

    add-int/lit8 v2, v10, 0x1

    invoke-virtual {p0, v10, v1}, Lln/f;->e(ILjava/lang/String;)I

    move-result v10

    shl-int/2addr v10, v7

    add-int/2addr v9, v10

    add-int/lit8 v10, v2, 0x1

    invoke-virtual {p0, v2, v1}, Lln/f;->e(ILjava/lang/String;)I

    move-result v2

    add-int/2addr v2, v9

    int-to-char v2, v2

    invoke-virtual {p0, v2}, Lln/f;->a(C)V

    move v9, v10

    goto :goto_6

    :cond_4
    if-ge v2, v10, :cond_5

    sget-object v10, Lln/b;->a:[C

    aget-char v10, v10, v2

    goto :goto_4

    :cond_5
    move v10, v5

    :goto_4
    if-eqz v10, :cond_6

    move v11, v6

    goto :goto_5

    :cond_6
    move v11, v5

    :goto_5
    if-eqz v11, :cond_7

    invoke-virtual {p0, v10}, Lln/f;->a(C)V

    :goto_6
    move v2, v9

    goto :goto_2

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid escaped char \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v9, v0}, Lln/f;->c(ILjava/lang/String;)V

    throw v4

    :cond_8
    const-string v0, "Unexpected EOF after escape character"

    invoke-virtual {p0, v2, v0}, Lln/f;->c(ILjava/lang/String;)V

    throw v4

    :cond_9
    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v2, v10, :cond_a

    goto/16 :goto_2

    :cond_a
    invoke-virtual {p0, v2, v8}, Lln/f;->c(ILjava/lang/String;)V

    throw v4

    :cond_b
    if-ne v9, v0, :cond_c

    iput v9, p0, Lln/f;->d:I

    sub-int v0, v2, v9

    iput v0, p0, Lln/f;->e:I

    goto :goto_7

    :cond_c
    invoke-virtual {p0, v9, v2, v1}, Lln/f;->b(IILjava/lang/String;)V

    const/4 v0, -0x1

    iput v0, p0, Lln/f;->d:I

    :goto_7
    add-int/2addr v2, v6

    iput v2, p0, Lln/f;->a:I

    iput-byte v6, p0, Lln/f;->b:B

    return-void

    :cond_d
    invoke-virtual {p0, v0, v8}, Lln/f;->c(ILjava/lang/String;)V

    throw v4

    :cond_e
    iput v0, p0, Lln/f;->c:I

    iput v0, p0, Lln/f;->d:I

    :goto_8
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_10

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ge v2, v4, :cond_f

    sget-object v3, Lln/b;->b:[B

    aget-byte v2, v3, v2

    goto :goto_9

    :cond_f
    move v2, v5

    :goto_9
    if-nez v2, :cond_10

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_10
    iput v0, p0, Lln/f;->a:I

    iget v2, p0, Lln/f;->d:I

    sub-int/2addr v0, v2

    iput v0, p0, Lln/f;->e:I

    if-eq v0, v7, :cond_11

    goto :goto_b

    :cond_11
    move v0, v5

    :goto_a
    if-ge v0, v7, :cond_13

    add-int v3, v2, v0

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const-string v4, "null"

    invoke-virtual {v4, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v3, v4, :cond_12

    :goto_b
    move v6, v5

    goto :goto_c

    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_13
    :goto_c
    if-eqz v6, :cond_14

    const/16 v5, 0xa

    :cond_14
    iput-byte v5, p0, Lln/f;->b:B

    return-void

    :cond_15
    iput v0, p0, Lln/f;->c:I

    iput-byte v3, p0, Lln/f;->b:B

    return-void
.end method

.method public final h()Ljava/lang/String;
    .locals 2

    iget-byte v0, p0, Lln/f;->b:B

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "Expected string or non-null literal"

    iget v1, p0, Lln/f;->c:I

    invoke-virtual {p0, v1, v0}, Lln/f;->c(ILjava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    invoke-virtual {p0, v1}, Lln/f;->i(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final i(Z)Ljava/lang/String;
    .locals 4

    iget v0, p0, Lln/f;->d:I

    if-gez v0, :cond_0

    iget-object v0, p0, Lln/f;->f:[C

    iget v1, p0, Lln/f;->e:I

    const/4 v2, 0x0

    add-int/2addr v1, v2

    const-string v3, "<this>"

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v3, v0

    invoke-static {v2, v1, v3}, Loc/a;->m(III)V

    new-instance v3, Ljava/lang/String;

    sub-int/2addr v1, v2

    invoke-direct {v3, v0, v2, v1}, Ljava/lang/String;-><init>([CII)V

    goto :goto_0

    :cond_0
    iget v1, p0, Lln/f;->e:I

    add-int/2addr v1, v0

    iget-object v2, p0, Lln/f;->g:Ljava/lang/String;

    if-eqz v2, :cond_2

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const-string v0, "(this as java.lang.Strin\u2026ing(startIndex, endIndex)"

    invoke-static {v3, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lln/f;->g()V

    :cond_1
    return-object v3

    :cond_2
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "null cannot be cast to non-null type java.lang.String"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final j()Ljava/lang/String;
    .locals 3

    iget-byte v0, p0, Lln/f;->b:B

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/16 v1, 0xa

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    const-string v0, "Expected string literal with quotes.\nUse \'isLenient = true\' in \'Json {}` builder to accept non-compliant JSON."

    iget v1, p0, Lln/f;->c:I

    invoke-virtual {p0, v1, v0}, Lln/f;->c(ILjava/lang/String;)V

    throw v2

    :cond_0
    const-string v0, "Expected string literal but \'null\' literal was found.\nUse \'coerceInputValues = true\' in \'Json {}` builder to coerce nulls to default values."

    iget v1, p0, Lln/f;->c:I

    invoke-virtual {p0, v1, v0}, Lln/f;->c(ILjava/lang/String;)V

    throw v2

    :cond_1
    invoke-virtual {p0, v1}, Lln/f;->i(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "JsonReader(source=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lln/f;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', currentPosition="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lln/f;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", tokenClass="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lln/f;->b:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", tokenPosition="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lln/f;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", offset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lln/f;->d:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x29

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
