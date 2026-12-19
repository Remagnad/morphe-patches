.class public final Lkn/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgn/b;


# static fields
.field public static final a:Lhn/h;

.field public static final b:Lkn/k;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lkn/k;

    invoke-direct {v0}, Lkn/k;-><init>()V

    sput-object v0, Lkn/k;->b:Lkn/k;

    sget-object v0, Lhn/c;->b:Lhn/c;

    sget-object v1, Ldn/i;->j:Ldn/i;

    const/4 v2, 0x0

    new-array v2, v2, [Lhn/g;

    const-string v3, "kotlinx.serialization.json.JsonElement"

    invoke-static {v3, v0, v2, v1}, Lzn/a;->f(Ljava/lang/String;Lhn/k;[Lhn/g;Lum/c;)Lhn/h;

    move-result-object v0

    sput-object v0, Lkn/k;->a:Lhn/h;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final deserialize(Lin/c;)Ljava/lang/Object;
    .locals 0

    const-string p0, "decoder"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lgi/k;->e(Lin/c;)Lkn/h;

    move-result-object p0

    invoke-interface {p0}, Lkn/h;->j()Lkn/j;

    move-result-object p0

    return-object p0
.end method

.method public final getDescriptor()Lhn/g;
    .locals 0

    sget-object p0, Lkn/k;->a:Lhn/h;

    return-object p0
.end method

.method public final serialize(Lin/d;Ljava/lang/Object;)V
    .locals 0

    check-cast p2, Lkn/j;

    const-string p0, "encoder"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "value"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lgi/k;->a(Lin/d;)V

    instance-of p0, p2, Lkn/v;

    if-eqz p0, :cond_0

    sget-object p0, Lkn/w;->b:Lkn/w;

    check-cast p1, Lln/m;

    invoke-virtual {p1, p0, p2}, Lln/m;->l(Lgn/b;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    instance-of p0, p2, Lkn/r;

    if-eqz p0, :cond_1

    sget-object p0, Lkn/t;->b:Lkn/t;

    check-cast p1, Lln/m;

    invoke-virtual {p1, p0, p2}, Lln/m;->l(Lgn/b;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    instance-of p0, p2, Lkn/d;

    if-eqz p0, :cond_2

    sget-object p0, Lkn/f;->b:Lkn/f;

    check-cast p1, Lln/m;

    invoke-virtual {p1, p0, p2}, Lln/m;->l(Lgn/b;Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method
