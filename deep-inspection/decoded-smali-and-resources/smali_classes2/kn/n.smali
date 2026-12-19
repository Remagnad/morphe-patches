.class public final Lkn/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgn/b;


# static fields
.field public static final a:Ljn/v0;

.field public static final b:Lkn/n;


# direct methods
.method public static constructor <clinit>()V
    .locals 6

    new-instance v0, Lkn/n;

    invoke-direct {v0}, Lkn/n;-><init>()V

    sput-object v0, Lkn/n;->b:Lkn/n;

    sget-object v0, Lhn/e;->i:Lhn/e;

    const-string v1, "kotlinx.serialization.json.JsonLiteral"

    invoke-static {v1}, Ldn/n;->s0(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    if-eqz v2, :cond_2

    sget-object v2, Ljn/w0;->a:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lbn/c;

    check-cast v4, Lkotlin/jvm/internal/e;

    invoke-virtual {v4}, Lkotlin/jvm/internal/e;->b()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-static {v4}, Ldn/n;->g0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "kotlin."

    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5, v3}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-static {v1, v4, v3}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\n                The name of serial descriptor should uniquely identify associated serializer.\n                For serial name kotlinx.serialization.json.JsonLiteral there already exist "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Ldn/n;->g0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "Serializer.\n                Please refer to SerialDescriptor documentation for additional information.\n            "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->b0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v2, Ljn/v0;

    invoke-direct {v2, v1, v0}, Ljn/v0;-><init>(Ljava/lang/String;Lhn/f;)V

    sput-object v2, Lkn/n;->a:Ljn/v0;

    return-void

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Blank serial names are prohibited"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final deserialize(Lin/c;)Ljava/lang/Object;
    .locals 1

    const-string p0, "decoder"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lgi/k;->e(Lin/c;)Lkn/h;

    move-result-object p0

    invoke-interface {p0}, Lkn/h;->j()Lkn/j;

    move-result-object p0

    instance-of p1, p0, Lkn/m;

    if-eqz p1, :cond_0

    check-cast p0, Lkn/m;

    return-object p0

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected JSON element, expected JsonLiteral, had "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, -0x1

    invoke-static {p1, v0, p0}, Lt5/f;->f(Ljava/lang/String;ILjava/lang/String;)Lln/d;

    move-result-object p0

    throw p0
.end method

.method public final getDescriptor()Lhn/g;
    .locals 0

    sget-object p0, Lkn/n;->a:Ljn/v0;

    return-object p0
.end method

.method public final serialize(Lin/d;Ljava/lang/Object;)V
    .locals 3

    check-cast p2, Lkn/m;

    const-string p0, "encoder"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "value"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lgi/k;->a(Lin/d;)V

    iget-boolean p0, p2, Lkn/m;->h:Z

    iget-object v0, p2, Lkn/m;->e:Ljava/lang/String;

    if-eqz p0, :cond_0

    check-cast p1, Lln/m;

    invoke-virtual {p1, v0}, Lln/m;->n(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    invoke-static {v0}, Ldn/l;->f0(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    check-cast p1, Lln/m;

    invoke-virtual {p1, v0, v1}, Lln/m;->j(J)V

    goto :goto_1

    :cond_1
    invoke-static {v0}, Luh/a;->n0(Ljava/lang/String;)Lmm/m;

    move-result-object p0

    if-eqz p0, :cond_2

    sget-object p2, Ljn/i1;->a:Ljn/y;

    check-cast p1, Lln/m;

    invoke-virtual {p1, p2}, Lln/m;->h(Ljn/y;)Lln/m;

    move-result-object p1

    iget-wide v0, p0, Lmm/m;->e:J

    invoke-virtual {p1, v0, v1}, Lln/m;->j(J)V

    goto :goto_1

    :cond_2
    const-string p0, "<this>"

    invoke-static {v0, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    sget-object p0, Ldn/g;->a:Ldn/f;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Ldn/f;->e:Ljava/util/regex/Pattern;

    invoke-virtual {p0, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_3
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    check-cast p1, Lln/m;

    invoke-virtual {p1, v0, v1}, Lln/m;->d(D)V

    goto :goto_1

    :cond_4
    invoke-virtual {p2}, Lkn/m;->s()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lln/o;->b(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    check-cast p1, Lln/m;

    invoke-virtual {p1, p0}, Lln/m;->b(Z)V

    goto :goto_1

    :cond_5
    check-cast p1, Lln/m;

    invoke-virtual {p1, v0}, Lln/m;->n(Ljava/lang/String;)V

    :goto_1
    return-void
.end method
