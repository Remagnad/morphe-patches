.class public final Ljn/h0;
.super Ljn/u0;
.source "SourceFile"


# static fields
.field public static final c:Ljn/h0;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljn/h0;

    invoke-direct {v0}, Ljn/h0;-><init>()V

    sput-object v0, Ljn/h0;->c:Ljn/h0;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    sget-object v0, Ljn/i0;->b:Ljn/i0;

    invoke-direct {p0, v0}, Ljn/u0;-><init>(Lgn/b;)V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, [J

    const-string p0, "$this$collectionSize"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    array-length p0, p1

    return p0
.end method

.method public final f(Lin/a;ILjava/lang/Object;Z)V
    .locals 1

    check-cast p3, Ljn/g0;

    const-string p4, "builder"

    invoke-static {p3, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ljn/u0;->b:Ljn/t0;

    invoke-interface {p1, p0, p2}, Lin/a;->u(Lhn/g;I)J

    move-result-wide p0

    invoke-static {p3}, Ljn/s0;->c(Ljn/s0;)V

    iget-object p2, p3, Ljn/g0;->a:[J

    iget p4, p3, Ljn/g0;->b:I

    add-int/lit8 v0, p4, 0x1

    iput v0, p3, Ljn/g0;->b:I

    aput-wide p0, p2, p4

    return-void
.end method

.method public final g(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, [J

    const-string p0, "$this$toBuilder"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Ljn/g0;

    invoke-direct {p0, p1}, Ljn/g0;-><init>([J)V

    return-object p0
.end method

.method public final j()Ljava/lang/Object;
    .locals 0

    const/4 p0, 0x0

    new-array p0, p0, [J

    return-object p0
.end method

.method public final k(Lln/m;Ljava/lang/Object;I)V
    .locals 5

    check-cast p2, [J

    const-string v0, "content"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_0

    aget-wide v1, p2, v0

    const-string v3, "descriptor"

    iget-object v4, p0, Ljn/u0;->b:Ljn/t0;

    invoke-static {v4, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v4, v0}, Lln/m;->e(Lhn/g;I)V

    invoke-virtual {p1, v1, v2}, Lln/m;->j(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
