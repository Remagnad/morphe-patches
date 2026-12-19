.class public final Ljn/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgn/b;


# static fields
.field public static final a:Ljn/v0;

.field public static final b:Ljn/n;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Ljn/n;

    invoke-direct {v0}, Ljn/n;-><init>()V

    sput-object v0, Ljn/n;->b:Ljn/n;

    new-instance v0, Ljn/v0;

    sget-object v1, Lhn/e;->c:Lhn/e;

    const-string v2, "kotlin.Char"

    invoke-direct {v0, v2, v1}, Ljn/v0;-><init>(Ljava/lang/String;Lhn/f;)V

    sput-object v0, Ljn/n;->a:Ljn/v0;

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

    invoke-interface {p1}, Lin/c;->c()C

    move-result p0

    invoke-static {p0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p0

    return-object p0
.end method

.method public final getDescriptor()Lhn/g;
    .locals 0

    sget-object p0, Ljn/n;->a:Ljn/v0;

    return-object p0
.end method

.method public final serialize(Lin/d;Ljava/lang/Object;)V
    .locals 0

    check-cast p2, Ljava/lang/Character;

    invoke-virtual {p2}, Ljava/lang/Character;->charValue()C

    move-result p0

    const-string p2, "encoder"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lln/m;

    invoke-static {p0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lln/m;->n(Ljava/lang/String;)V

    return-void
.end method
