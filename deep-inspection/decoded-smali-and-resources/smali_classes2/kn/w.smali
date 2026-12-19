.class public final Lkn/w;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgn/b;


# static fields
.field public static final a:Lhn/h;

.field public static final b:Lkn/w;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lkn/w;

    invoke-direct {v0}, Lkn/w;-><init>()V

    sput-object v0, Lkn/w;->b:Lkn/w;

    sget-object v0, Lhn/e;->i:Lhn/e;

    const/4 v1, 0x0

    new-array v1, v1, [Lhn/g;

    sget-object v2, Ldn/i;->i:Ldn/i;

    const-string v3, "kotlinx.serialization.json.JsonPrimitive"

    invoke-static {v3, v0, v1, v2}, Lzn/a;->f(Ljava/lang/String;Lhn/k;[Lhn/g;Lum/c;)Lhn/h;

    move-result-object v0

    sput-object v0, Lkn/w;->a:Lhn/h;

    return-void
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

    instance-of p1, p0, Lkn/v;

    if-eqz p1, :cond_0

    check-cast p0, Lkn/v;

    return-object p0

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected JSON element, expected JsonPrimitive, had "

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

    sget-object p0, Lkn/w;->a:Lhn/h;

    return-object p0
.end method

.method public final serialize(Lin/d;Ljava/lang/Object;)V
    .locals 0

    check-cast p2, Lkn/v;

    const-string p0, "encoder"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "value"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lgi/k;->a(Lin/d;)V

    instance-of p0, p2, Lkn/o;

    if-eqz p0, :cond_0

    sget-object p0, Lkn/p;->b:Lkn/p;

    sget-object p2, Lkn/o;->INSTANCE:Lkn/o;

    check-cast p1, Lln/m;

    invoke-virtual {p1, p0, p2}, Lln/m;->l(Lgn/b;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    sget-object p0, Lkn/n;->b:Lkn/n;

    check-cast p2, Lkn/m;

    check-cast p1, Lln/m;

    invoke-virtual {p1, p0, p2}, Lln/m;->l(Lgn/b;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
