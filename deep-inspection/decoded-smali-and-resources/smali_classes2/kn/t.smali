.class public final Lkn/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgn/b;


# static fields
.field public static final a:Lkn/s;

.field public static final b:Lkn/t;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lkn/t;

    invoke-direct {v0}, Lkn/t;-><init>()V

    sput-object v0, Lkn/t;->b:Lkn/t;

    sget-object v0, Lkn/s;->c:Lkn/s;

    sput-object v0, Lkn/t;->a:Lkn/s;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final deserialize(Lin/c;)Ljava/lang/Object;
    .locals 4

    const-string p0, "decoder"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lgi/k;->e(Lin/c;)Lkn/h;

    new-instance p0, Lkn/r;

    sget-object v0, Ljn/d1;->a:Ljn/v0;

    sget-object v0, Lkn/k;->a:Lhn/h;

    sget-object v0, Ljn/d1;->b:Ljn/d1;

    sget-object v1, Lkn/k;->b:Lkn/k;

    new-instance v2, Ljn/x;

    const/4 v3, 0x1

    invoke-direct {v2, v0, v1, v3}, Ljn/x;-><init>(Lgn/b;Lgn/b;I)V

    invoke-virtual {v2, p1}, Ljn/a;->deserialize(Lin/c;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-direct {p0, p1}, Lkn/r;-><init>(Ljava/util/Map;)V

    return-object p0
.end method

.method public final getDescriptor()Lhn/g;
    .locals 0

    sget-object p0, Lkn/t;->a:Lkn/s;

    return-object p0
.end method

.method public final serialize(Lin/d;Ljava/lang/Object;)V
    .locals 3

    check-cast p2, Lkn/r;

    const-string p0, "encoder"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "value"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lgi/k;->a(Lin/d;)V

    sget-object p0, Ljn/d1;->a:Ljn/v0;

    sget-object p0, Lkn/k;->a:Lhn/h;

    sget-object p0, Ljn/d1;->b:Ljn/d1;

    sget-object v0, Lkn/k;->b:Lkn/k;

    new-instance v1, Ljn/x;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v0, v2}, Ljn/x;-><init>(Lgn/b;Lgn/b;I)V

    invoke-virtual {v1, p1, p2}, Ljn/n0;->serialize(Lin/d;Ljava/lang/Object;)V

    return-void
.end method
