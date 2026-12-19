.class final Lcom/google/api/client/json/jackson2/JacksonGenerator;
.super Lcom/google/api/client/json/JsonGenerator;
.source "SourceFile"


# instance fields
.field private final factory:Lcom/google/api/client/json/jackson2/JacksonFactory;

.field private final generator:Lj5/e;


# direct methods
.method public constructor <init>(Lcom/google/api/client/json/jackson2/JacksonFactory;Lj5/e;)V
    .locals 0

    invoke-direct {p0}, Lcom/google/api/client/json/JsonGenerator;-><init>()V

    iput-object p1, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->factory:Lcom/google/api/client/json/jackson2/JacksonFactory;

    iput-object p2, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    invoke-virtual {p0}, Lj5/e;->close()V

    return-void
.end method

.method public enablePrettyPrint()V
    .locals 1

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    check-cast p0, Lk5/a;

    iget-object v0, p0, Lj5/e;->e:Lj5/m;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lp5/e;

    invoke-direct {v0}, Lp5/e;-><init>()V

    iput-object v0, p0, Lj5/e;->e:Lj5/m;

    :goto_0
    return-void
.end method

.method public flush()V
    .locals 0

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    invoke-virtual {p0}, Lj5/e;->flush()V

    return-void
.end method

.method public bridge synthetic getFactory()Lcom/google/api/client/json/JsonFactory;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/google/api/client/json/jackson2/JacksonGenerator;->getFactory()Lcom/google/api/client/json/jackson2/JacksonFactory;

    move-result-object p0

    return-object p0
.end method

.method public getFactory()Lcom/google/api/client/json/jackson2/JacksonFactory;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->factory:Lcom/google/api/client/json/jackson2/JacksonFactory;

    return-object p0
.end method

.method public writeBoolean(Z)V
    .locals 0

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    invoke-virtual {p0, p1}, Lj5/e;->U(Z)V

    return-void
.end method

.method public writeEndArray()V
    .locals 0

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    invoke-virtual {p0}, Lj5/e;->Y()V

    return-void
.end method

.method public writeEndObject()V
    .locals 0

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    invoke-virtual {p0}, Lj5/e;->Z()V

    return-void
.end method

.method public writeFieldName(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    invoke-virtual {p0, p1}, Lj5/e;->a0(Ljava/lang/String;)V

    return-void
.end method

.method public writeNull()V
    .locals 0

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    invoke-virtual {p0}, Lj5/e;->b0()V

    return-void
.end method

.method public writeNumber(D)V
    .locals 0

    .line 4
    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    invoke-virtual {p0, p1, p2}, Lj5/e;->c0(D)V

    return-void
.end method

.method public writeNumber(F)V
    .locals 0

    .line 5
    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    invoke-virtual {p0, p1}, Lj5/e;->d0(F)V

    return-void
.end method

.method public writeNumber(I)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    invoke-virtual {p0, p1}, Lj5/e;->e0(I)V

    return-void
.end method

.method public writeNumber(J)V
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    invoke-virtual {p0, p1, p2}, Lj5/e;->f0(J)V

    return-void
.end method

.method public writeNumber(Ljava/lang/String;)V
    .locals 0

    .line 7
    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    invoke-virtual {p0, p1}, Lj5/e;->g0(Ljava/lang/String;)V

    return-void
.end method

.method public writeNumber(Ljava/math/BigDecimal;)V
    .locals 0

    .line 6
    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    invoke-virtual {p0, p1}, Lj5/e;->h0(Ljava/math/BigDecimal;)V

    return-void
.end method

.method public writeNumber(Ljava/math/BigInteger;)V
    .locals 0

    .line 3
    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    invoke-virtual {p0, p1}, Lj5/e;->i0(Ljava/math/BigInteger;)V

    return-void
.end method

.method public writeStartArray()V
    .locals 0

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    invoke-virtual {p0}, Lj5/e;->n0()V

    return-void
.end method

.method public writeStartObject()V
    .locals 0

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    invoke-virtual {p0}, Lj5/e;->o0()V

    return-void
.end method

.method public writeString(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/google/api/client/json/jackson2/JacksonGenerator;->generator:Lj5/e;

    invoke-virtual {p0, p1}, Lj5/e;->p0(Ljava/lang/String;)V

    return-void
.end method
