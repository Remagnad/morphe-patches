.class public final Lkn/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgn/b;


# static fields
.field public static final a:Lkn/e;

.field public static final b:Lkn/f;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lkn/f;

    invoke-direct {v0}, Lkn/f;-><init>()V

    sput-object v0, Lkn/f;->b:Lkn/f;

    sget-object v0, Lkn/e;->c:Lkn/e;

    sput-object v0, Lkn/f;->a:Lkn/e;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final deserialize(Lin/c;)Ljava/lang/Object;
    .locals 3

    const-string p0, "decoder"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lgi/k;->e(Lin/c;)Lkn/h;

    new-instance p0, Lkn/d;

    sget-object v0, Lkn/k;->b:Lkn/k;

    new-instance v1, Ljn/d;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Ljn/d;-><init>(Lgn/b;I)V

    invoke-virtual {v1, p1}, Ljn/a;->deserialize(Lin/c;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-direct {p0, p1}, Lkn/d;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method public final getDescriptor()Lhn/g;
    .locals 0

    sget-object p0, Lkn/f;->a:Lkn/e;

    return-object p0
.end method

.method public final serialize(Lin/d;Ljava/lang/Object;)V
    .locals 2

    check-cast p2, Lkn/d;

    const-string p0, "encoder"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "value"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lgi/k;->a(Lin/d;)V

    sget-object p0, Lkn/k;->b:Lkn/k;

    new-instance v0, Ljn/d;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ljn/d;-><init>(Lgn/b;I)V

    invoke-virtual {v0, p1, p2}, Ljn/f0;->serialize(Lin/d;Ljava/lang/Object;)V

    return-void
.end method
