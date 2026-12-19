.class final Lcom/google/api/client/json/jackson2/JacksonParser;
.super Lcom/google/api/client/json/JsonParser;
.source "SourceFile"


# instance fields
.field private final factory:Lcom/google/api/client/json/jackson2/JacksonFactory;

.field private final parser:Lj5/i;


# direct methods
.method public constructor <init>(Lcom/google/api/client/json/jackson2/JacksonFactory;Lj5/i;)V
    .locals 0

    invoke-direct {p0}, Lcom/google/api/client/json/JsonParser;-><init>()V

    iput-object p1, p0, Lcom/google/api/client/json/jackson2/JacksonParser;->factory:Lcom/google/api/client/json/jackson2/JacksonFactory;

    iput-object p2, p0, Lcom/google/api/client/json/jackson2/JacksonParser;->parser:Lj5/i;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonParser;->parser:Lj5/i;

    check-cast p0, Lk5/b;

    invoke-virtual {p0}, Lk5/b;->close()V

    return-void
.end method

.method public getBigIntegerValue()Ljava/math/BigInteger;
    .locals 4

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonParser;->parser:Lj5/i;

    check-cast p0, Lk5/b;

    iget v0, p0, Lk5/b;->u:I

    and-int/lit8 v1, v0, 0x4

    if-nez v1, :cond_5

    const/4 v1, 0x4

    if-nez v0, :cond_0

    invoke-virtual {p0, v1}, Lk5/b;->j0(I)V

    :cond_0
    iget v0, p0, Lk5/b;->u:I

    and-int/lit8 v2, v0, 0x4

    if-nez v2, :cond_5

    and-int/lit8 v2, v0, 0x10

    if-eqz v2, :cond_1

    iget-object v0, p0, Lk5/b;->z:Ljava/math/BigDecimal;

    invoke-virtual {v0}, Ljava/math/BigDecimal;->toBigInteger()Ljava/math/BigInteger;

    move-result-object v0

    iput-object v0, p0, Lk5/b;->y:Ljava/math/BigInteger;

    goto :goto_0

    :cond_1
    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_2

    iget-wide v2, p0, Lk5/b;->w:J

    invoke-static {v2, v3}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    iput-object v0, p0, Lk5/b;->y:Ljava/math/BigInteger;

    goto :goto_0

    :cond_2
    and-int/lit8 v2, v0, 0x1

    if-eqz v2, :cond_3

    iget v0, p0, Lk5/b;->v:I

    int-to-long v2, v0

    invoke-static {v2, v3}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    iput-object v0, p0, Lk5/b;->y:Ljava/math/BigInteger;

    goto :goto_0

    :cond_3
    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_4

    iget-wide v2, p0, Lk5/b;->x:D

    invoke-static {v2, v3}, Ljava/math/BigDecimal;->valueOf(D)Ljava/math/BigDecimal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigDecimal;->toBigInteger()Ljava/math/BigInteger;

    move-result-object v0

    iput-object v0, p0, Lk5/b;->y:Ljava/math/BigInteger;

    :goto_0
    iget v0, p0, Lk5/b;->u:I

    or-int/2addr v0, v1

    iput v0, p0, Lk5/b;->u:I

    goto :goto_1

    :cond_4
    invoke-static {}, Lp5/i;->a()V

    const/4 p0, 0x0

    throw p0

    :cond_5
    :goto_1
    iget-object p0, p0, Lk5/b;->y:Ljava/math/BigInteger;

    return-object p0
.end method

.method public getByteValue()B
    .locals 2

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonParser;->parser:Lj5/i;

    invoke-virtual {p0}, Lj5/i;->Y()I

    move-result v0

    const/16 v1, -0x80

    if-lt v0, v1, :cond_0

    const/16 v1, 0xff

    if-gt v0, v1, :cond_0

    int-to-byte p0, v0

    return p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Numeric value ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lj5/i;->Z()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") out of range of Java byte"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lj5/g;

    invoke-direct {v1, p0, v0}, Lj5/g;-><init>(Lj5/i;Ljava/lang/String;)V

    throw v1
.end method

.method public getCurrentName()Ljava/lang/String;
    .locals 2

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonParser;->parser:Lj5/i;

    check-cast p0, Lk5/b;

    iget-object v0, p0, Lk5/b;->h:Lj5/l;

    sget-object v1, Lj5/l;->n:Lj5/l;

    if-eq v0, v1, :cond_0

    sget-object v1, Lj5/l;->p:Lj5/l;

    if-ne v0, v1, :cond_1

    :cond_0
    iget-object v0, p0, Lk5/b;->r:Ln5/b;

    iget-object v0, v0, Ln5/b;->c:Ln5/b;

    if-eqz v0, :cond_1

    iget-object p0, v0, Ln5/b;->f:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lk5/b;->r:Ln5/b;

    iget-object p0, p0, Ln5/b;->f:Ljava/lang/String;

    :goto_0
    return-object p0
.end method

.method public getCurrentToken()Lcom/google/api/client/json/JsonToken;
    .locals 0

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonParser;->parser:Lj5/i;

    check-cast p0, Lk5/b;

    iget-object p0, p0, Lk5/b;->h:Lj5/l;

    invoke-static {p0}, Lcom/google/api/client/json/jackson2/JacksonFactory;->convert(Lj5/l;)Lcom/google/api/client/json/JsonToken;

    move-result-object p0

    return-object p0
.end method

.method public getDecimalValue()Ljava/math/BigDecimal;
    .locals 4

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonParser;->parser:Lj5/i;

    check-cast p0, Lk5/b;

    iget v0, p0, Lk5/b;->u:I

    and-int/lit8 v1, v0, 0x10

    if-nez v1, :cond_5

    const/16 v1, 0x10

    if-nez v0, :cond_0

    invoke-virtual {p0, v1}, Lk5/b;->j0(I)V

    :cond_0
    iget v0, p0, Lk5/b;->u:I

    and-int/lit8 v2, v0, 0x10

    if-nez v2, :cond_5

    and-int/lit8 v2, v0, 0x8

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lj5/i;->Z()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lm5/g;->a:Ljava/lang/String;

    :try_start_0
    new-instance v2, Ljava/math/BigDecimal;

    invoke-direct {v2, v0}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    iput-object v2, p0, Lk5/b;->z:Ljava/math/BigDecimal;

    goto :goto_0

    :catch_0
    new-instance p0, Ljava/lang/NumberFormatException;

    const-string v1, "Value \""

    const-string v2, "\" can not be represented as BigDecimal"

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    and-int/lit8 v2, v0, 0x4

    if-eqz v2, :cond_2

    new-instance v0, Ljava/math/BigDecimal;

    iget-object v2, p0, Lk5/b;->y:Ljava/math/BigInteger;

    invoke-direct {v0, v2}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;)V

    iput-object v0, p0, Lk5/b;->z:Ljava/math/BigDecimal;

    goto :goto_0

    :cond_2
    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_3

    iget-wide v2, p0, Lk5/b;->w:J

    invoke-static {v2, v3}, Ljava/math/BigDecimal;->valueOf(J)Ljava/math/BigDecimal;

    move-result-object v0

    iput-object v0, p0, Lk5/b;->z:Ljava/math/BigDecimal;

    goto :goto_0

    :cond_3
    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_4

    iget v0, p0, Lk5/b;->v:I

    int-to-long v2, v0

    invoke-static {v2, v3}, Ljava/math/BigDecimal;->valueOf(J)Ljava/math/BigDecimal;

    move-result-object v0

    iput-object v0, p0, Lk5/b;->z:Ljava/math/BigDecimal;

    :goto_0
    iget v0, p0, Lk5/b;->u:I

    or-int/2addr v0, v1

    iput v0, p0, Lk5/b;->u:I

    goto :goto_1

    :cond_4
    invoke-static {}, Lp5/i;->a()V

    const/4 p0, 0x0

    throw p0

    :cond_5
    :goto_1
    iget-object p0, p0, Lk5/b;->z:Ljava/math/BigDecimal;

    return-object p0
.end method

.method public getDoubleValue()D
    .locals 2

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonParser;->parser:Lj5/i;

    invoke-virtual {p0}, Lj5/i;->U()D

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getFactory()Lcom/google/api/client/json/JsonFactory;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/google/api/client/json/jackson2/JacksonParser;->getFactory()Lcom/google/api/client/json/jackson2/JacksonFactory;

    move-result-object p0

    return-object p0
.end method

.method public getFactory()Lcom/google/api/client/json/jackson2/JacksonFactory;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonParser;->factory:Lcom/google/api/client/json/jackson2/JacksonFactory;

    return-object p0
.end method

.method public getFloatValue()F
    .locals 2

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonParser;->parser:Lj5/i;

    check-cast p0, Lk5/b;

    invoke-virtual {p0}, Lk5/b;->U()D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method public getIntValue()I
    .locals 0

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonParser;->parser:Lj5/i;

    invoke-virtual {p0}, Lj5/i;->Y()I

    move-result p0

    return p0
.end method

.method public getLongValue()J
    .locals 8

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonParser;->parser:Lj5/i;

    check-cast p0, Lk5/b;

    iget v0, p0, Lk5/b;->u:I

    and-int/lit8 v1, v0, 0x2

    if-nez v1, :cond_8

    const/4 v1, 0x2

    if-nez v0, :cond_0

    invoke-virtual {p0, v1}, Lk5/b;->j0(I)V

    :cond_0
    iget v0, p0, Lk5/b;->u:I

    and-int/lit8 v2, v0, 0x2

    if-nez v2, :cond_8

    and-int/lit8 v2, v0, 0x1

    if-eqz v2, :cond_1

    iget v0, p0, Lk5/b;->v:I

    int-to-long v2, v0

    iput-wide v2, p0, Lk5/b;->w:J

    goto :goto_0

    :cond_1
    and-int/lit8 v2, v0, 0x4

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    sget-object v0, Lk5/b;->F:Ljava/math/BigInteger;

    iget-object v2, p0, Lk5/b;->y:Ljava/math/BigInteger;

    invoke-virtual {v0, v2}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v0

    if-gtz v0, :cond_2

    sget-object v0, Lk5/b;->G:Ljava/math/BigInteger;

    iget-object v2, p0, Lk5/b;->y:Ljava/math/BigInteger;

    invoke-virtual {v0, v2}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v0

    if-ltz v0, :cond_2

    iget-object v0, p0, Lk5/b;->y:Ljava/math/BigInteger;

    invoke-virtual {v0}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v2

    iput-wide v2, p0, Lk5/b;->w:J

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lk5/b;->x0()V

    throw v3

    :cond_3
    and-int/lit8 v2, v0, 0x8

    if-eqz v2, :cond_5

    iget-wide v4, p0, Lk5/b;->x:D

    const-wide/high16 v6, -0x3c20000000000000L    # -9.223372036854776E18

    cmpg-double v0, v4, v6

    if-ltz v0, :cond_4

    const-wide/high16 v6, 0x43e0000000000000L    # 9.223372036854776E18

    cmpl-double v0, v4, v6

    if-gtz v0, :cond_4

    double-to-long v2, v4

    iput-wide v2, p0, Lk5/b;->w:J

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Lk5/b;->x0()V

    throw v3

    :cond_5
    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_7

    sget-object v0, Lk5/b;->H:Ljava/math/BigDecimal;

    iget-object v2, p0, Lk5/b;->z:Ljava/math/BigDecimal;

    invoke-virtual {v0, v2}, Ljava/math/BigDecimal;->compareTo(Ljava/math/BigDecimal;)I

    move-result v0

    if-gtz v0, :cond_6

    sget-object v0, Lk5/b;->I:Ljava/math/BigDecimal;

    iget-object v2, p0, Lk5/b;->z:Ljava/math/BigDecimal;

    invoke-virtual {v0, v2}, Ljava/math/BigDecimal;->compareTo(Ljava/math/BigDecimal;)I

    move-result v0

    if-ltz v0, :cond_6

    iget-object v0, p0, Lk5/b;->z:Ljava/math/BigDecimal;

    invoke-virtual {v0}, Ljava/math/BigDecimal;->longValue()J

    move-result-wide v2

    iput-wide v2, p0, Lk5/b;->w:J

    :goto_0
    iget v0, p0, Lk5/b;->u:I

    or-int/2addr v0, v1

    iput v0, p0, Lk5/b;->u:I

    goto :goto_1

    :cond_6
    invoke-virtual {p0}, Lk5/b;->x0()V

    throw v3

    :cond_7
    invoke-static {}, Lp5/i;->a()V

    throw v3

    :cond_8
    :goto_1
    iget-wide v0, p0, Lk5/b;->w:J

    return-wide v0
.end method

.method public getShortValue()S
    .locals 2

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonParser;->parser:Lj5/i;

    invoke-virtual {p0}, Lj5/i;->Y()I

    move-result v0

    const/16 v1, -0x8000

    if-lt v0, v1, :cond_0

    const/16 v1, 0x7fff

    if-gt v0, v1, :cond_0

    int-to-short p0, v0

    return p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Numeric value ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lj5/i;->Z()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") out of range of Java short"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lj5/g;

    invoke-direct {v1, p0, v0}, Lj5/g;-><init>(Lj5/i;Ljava/lang/String;)V

    throw v1
.end method

.method public getText()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonParser;->parser:Lj5/i;

    invoke-virtual {p0}, Lj5/i;->Z()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public nextToken()Lcom/google/api/client/json/JsonToken;
    .locals 0

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonParser;->parser:Lj5/i;

    invoke-virtual {p0}, Lj5/i;->b0()Lj5/l;

    move-result-object p0

    invoke-static {p0}, Lcom/google/api/client/json/jackson2/JacksonFactory;->convert(Lj5/l;)Lcom/google/api/client/json/JsonToken;

    move-result-object p0

    return-object p0
.end method

.method public skipChildren()Lcom/google/api/client/json/JsonParser;
    .locals 5

    iget-object v0, p0, Lcom/google/api/client/json/jackson2/JacksonParser;->parser:Lj5/i;

    check-cast v0, Lk5/b;

    iget-object v1, v0, Lk5/b;->h:Lj5/l;

    sget-object v2, Lj5/l;->n:Lj5/l;

    if-eq v1, v2, :cond_0

    sget-object v2, Lj5/l;->p:Lj5/l;

    if-eq v1, v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x1

    move v2, v1

    :cond_1
    :goto_0
    invoke-virtual {v0}, Lj5/i;->b0()Lj5/l;

    move-result-object v3

    if-nez v3, :cond_2

    invoke-virtual {v0}, Lk5/b;->f0()V

    goto :goto_1

    :cond_2
    iget-boolean v4, v3, Lj5/l;->k:Z

    if-eqz v4, :cond_3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    iget-boolean v4, v3, Lj5/l;->l:Z

    if-eqz v4, :cond_4

    add-int/lit8 v2, v2, -0x1

    if-nez v2, :cond_1

    :goto_1
    return-object p0

    :cond_4
    sget-object v4, Lj5/l;->m:Lj5/l;

    if-eq v3, v4, :cond_5

    goto :goto_0

    :cond_5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const-string p0, "Not enough content available for `skipChildren()`: non-blocking parser? (%s)"

    invoke-static {p0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Lj5/g;

    invoke-direct {v1, v0, p0}, Lj5/g;-><init>(Lj5/i;Ljava/lang/String;)V

    throw v1
.end method
