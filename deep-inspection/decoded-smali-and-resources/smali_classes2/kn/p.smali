.class public final Lkn/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgn/b;


# static fields
.field public static final a:Lhn/h;

.field public static final b:Lkn/p;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lkn/p;

    invoke-direct {v0}, Lkn/p;-><init>()V

    sput-object v0, Lkn/p;->b:Lkn/p;

    sget-object v0, Lhn/j;->a:Lhn/j;

    const/4 v1, 0x0

    new-array v1, v1, [Lhn/g;

    sget-object v2, Ldn/i;->i:Ldn/i;

    const-string v3, "kotlinx.serialization.json.JsonNull"

    invoke-static {v3, v0, v1, v2}, Lzn/a;->f(Ljava/lang/String;Lhn/k;[Lhn/g;Lum/c;)Lhn/h;

    move-result-object v0

    sput-object v0, Lkn/p;->a:Lhn/h;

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

    invoke-interface {p1}, Lin/c;->o()V

    sget-object p0, Lkn/o;->INSTANCE:Lkn/o;

    return-object p0
.end method

.method public final getDescriptor()Lhn/g;
    .locals 0

    sget-object p0, Lkn/p;->a:Lhn/h;

    return-object p0
.end method

.method public final serialize(Lin/d;Ljava/lang/Object;)V
    .locals 0

    check-cast p2, Lkn/o;

    const-string p0, "encoder"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "value"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lgi/k;->a(Lin/d;)V

    check-cast p1, Lln/m;

    iget-object p0, p1, Lln/m;->e:Lln/k;

    const-string p1, "null"

    invoke-virtual {p0, p1}, Lln/k;->b(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method
