.class public abstract Lq7/y;
.super Lq7/m0;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lq7/m0;-><init>()V

    return-void
.end method


# virtual methods
.method public final clear()V
    .locals 0

    invoke-virtual {p0}, Lq7/y;->s()Lq7/v;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->clear()V

    return-void
.end method

.method public final contains(Ljava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, Lq7/x;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    check-cast p1, Lq7/x;

    invoke-virtual {p1}, Lq7/x;->a()I

    move-result v0

    if-gtz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lq7/y;->s()Lq7/v;

    move-result-object p0

    invoke-virtual {p1}, Lq7/x;->b()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p0, v0}, Lq7/v;->j(Ljava/lang/Object;)I

    move-result p0

    invoke-virtual {p1}, Lq7/x;->a()I

    move-result p1

    if-ne p0, p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public final remove(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, Lq7/x;

    if-eqz v0, :cond_0

    check-cast p1, Lq7/x;

    invoke-virtual {p1}, Lq7/x;->b()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1}, Lq7/x;->a()I

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lq7/y;->s()Lq7/v;

    move-result-object p0

    invoke-interface {p0, p1, v0}, Lq7/v;->d(ILjava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public abstract s()Lq7/v;
.end method
