.class public final Lln/l;
.super Lln/k;
.source "SourceFile"


# direct methods
.method public constructor <init>(Ljava/lang/StringBuilder;Lkn/b;)V
    .locals 1

    const-string v0, "sb"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "json"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lln/k;-><init>(Ljava/lang/StringBuilder;Lkn/b;)V

    return-void
.end method


# virtual methods
.method public final c(B)V
    .locals 0

    and-int/lit16 p1, p1, 0xff

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lln/k;->b(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public final e(I)V
    .locals 4

    int-to-long v0, p1

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lln/k;->b(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public final f(J)V
    .locals 0

    invoke-static {p1, p2}, Lmm/m;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lln/k;->b(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public final g(S)V
    .locals 1

    const v0, 0xffff

    and-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lln/k;->b(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method
