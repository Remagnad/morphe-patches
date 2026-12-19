.class public final Ljn/q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgn/b;


# static fields
.field public static final a:Ljn/v0;

.field public static final b:Ljn/q;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Ljn/q;

    invoke-direct {v0}, Ljn/q;-><init>()V

    sput-object v0, Ljn/q;->b:Ljn/q;

    new-instance v0, Ljn/v0;

    sget-object v1, Lhn/e;->d:Lhn/e;

    const-string v2, "kotlin.Double"

    invoke-direct {v0, v2, v1}, Ljn/v0;-><init>(Ljava/lang/String;Lhn/f;)V

    sput-object v0, Ljn/q;->a:Ljn/v0;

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

    invoke-interface {p1}, Lin/c;->D()D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method public final getDescriptor()Lhn/g;
    .locals 0

    sget-object p0, Ljn/q;->a:Ljn/v0;

    return-object p0
.end method

.method public final serialize(Lin/d;Ljava/lang/Object;)V
    .locals 2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-string p0, "encoder"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lln/m;

    invoke-virtual {p1, v0, v1}, Lln/m;->d(D)V

    return-void
.end method
