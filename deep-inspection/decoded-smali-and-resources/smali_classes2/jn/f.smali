.class public final Ljn/f;
.super Ljn/u0;
.source "SourceFile"


# static fields
.field public static final c:Ljn/f;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljn/f;

    invoke-direct {v0}, Ljn/f;-><init>()V

    sput-object v0, Ljn/f;->c:Ljn/f;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    sget-object v0, Ljn/g;->b:Ljn/g;

    invoke-direct {p0, v0}, Ljn/u0;-><init>(Lgn/b;)V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, [Z

    const-string p0, "$this$collectionSize"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    array-length p0, p1

    return p0
.end method

.method public final f(Lin/a;ILjava/lang/Object;Z)V
    .locals 0

    check-cast p3, Ljn/e;

    const-string p4, "builder"

    invoke-static {p3, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ljn/u0;->b:Ljn/t0;

    invoke-interface {p1, p0, p2}, Lin/a;->n(Lhn/g;I)Z

    move-result p0

    invoke-static {p3}, Ljn/s0;->c(Ljn/s0;)V

    iget-object p1, p3, Ljn/e;->a:[Z

    iget p2, p3, Ljn/e;->b:I

    add-int/lit8 p4, p2, 0x1

    iput p4, p3, Ljn/e;->b:I

    aput-boolean p0, p1, p2

    return-void
.end method

.method public final g(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, [Z

    const-string p0, "$this$toBuilder"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Ljn/e;

    invoke-direct {p0, p1}, Ljn/e;-><init>([Z)V

    return-object p0
.end method

.method public final j()Ljava/lang/Object;
    .locals 0

    const/4 p0, 0x0

    new-array p0, p0, [Z

    return-object p0
.end method

.method public final k(Lln/m;Ljava/lang/Object;I)V
    .locals 4

    check-cast p2, [Z

    const-string v0, "content"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_0

    aget-boolean v1, p2, v0

    const-string v2, "descriptor"

    iget-object v3, p0, Ljn/u0;->b:Ljn/t0;

    invoke-static {v3, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v3, v0}, Lln/m;->e(Lhn/g;I)V

    invoke-virtual {p1, v1}, Lln/m;->b(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
