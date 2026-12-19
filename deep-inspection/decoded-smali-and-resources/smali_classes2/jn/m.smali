.class public final Ljn/m;
.super Ljn/u0;
.source "SourceFile"


# static fields
.field public static final c:Ljn/m;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljn/m;

    invoke-direct {v0}, Ljn/m;-><init>()V

    sput-object v0, Ljn/m;->c:Ljn/m;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    sget-object v0, Ljn/n;->b:Ljn/n;

    invoke-direct {p0, v0}, Ljn/u0;-><init>(Lgn/b;)V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;)I
    .locals 0

    check-cast p1, [C

    const-string p0, "$this$collectionSize"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    array-length p0, p1

    return p0
.end method

.method public final f(Lin/a;ILjava/lang/Object;Z)V
    .locals 0

    check-cast p3, Ljn/l;

    const-string p4, "builder"

    invoke-static {p3, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ljn/u0;->b:Ljn/t0;

    invoke-interface {p1, p0, p2}, Lin/a;->d(Lhn/g;I)C

    move-result p0

    invoke-static {p3}, Ljn/s0;->c(Ljn/s0;)V

    iget-object p1, p3, Ljn/l;->a:[C

    iget p2, p3, Ljn/l;->b:I

    add-int/lit8 p4, p2, 0x1

    iput p4, p3, Ljn/l;->b:I

    aput-char p0, p1, p2

    return-void
.end method

.method public final g(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, [C

    const-string p0, "$this$toBuilder"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Ljn/l;

    invoke-direct {p0, p1}, Ljn/l;-><init>([C)V

    return-object p0
.end method

.method public final j()Ljava/lang/Object;
    .locals 0

    const/4 p0, 0x0

    new-array p0, p0, [C

    return-object p0
.end method

.method public final k(Lln/m;Ljava/lang/Object;I)V
    .locals 4

    check-cast p2, [C

    const-string v0, "content"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_0

    aget-char v1, p2, v0

    const-string v2, "descriptor"

    iget-object v3, p0, Ljn/u0;->b:Ljn/t0;

    invoke-static {v3, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v3, v0}, Lln/m;->e(Lhn/g;I)V

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lln/m;->n(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
