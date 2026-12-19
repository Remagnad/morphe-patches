.class public abstract Lq7/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Collection;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final add(Ljava/lang/Object;)Z
    .locals 0

    check-cast p0, Lq7/i;

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    invoke-virtual {p0, p1}, Lq7/c;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x1

    return p0
.end method

.method public final addAll(Ljava/util/Collection;)Z
    .locals 0

    check-cast p0, Lq7/i;

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    invoke-virtual {p0, p1}, Lq7/c;->addAll(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public final clear()V
    .locals 0

    check-cast p0, Lq7/i;

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    check-cast p0, Lq7/y0;

    invoke-virtual {p0}, Lq7/y0;->clear()V

    return-void
.end method

.method public final contains(Ljava/lang/Object;)Z
    .locals 0

    check-cast p0, Lq7/i;

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    invoke-virtual {p0, p1}, Lq7/c;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final containsAll(Ljava/util/Collection;)Z
    .locals 0

    check-cast p0, Lq7/i;

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    invoke-interface {p0, p1}, Ljava/util/Collection;->containsAll(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public final isEmpty()Z
    .locals 0

    check-cast p0, Lq7/i;

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    invoke-virtual {p0}, Lq7/c;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public final remove(Ljava/lang/Object;)Z
    .locals 0

    check-cast p0, Lq7/i;

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    invoke-virtual {p0, p1}, Lq7/c;->remove(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final removeAll(Ljava/util/Collection;)Z
    .locals 0

    check-cast p0, Lq7/i;

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    invoke-virtual {p0, p1}, Lq7/c;->removeAll(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public final retainAll(Ljava/util/Collection;)Z
    .locals 0

    check-cast p0, Lq7/i;

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    invoke-virtual {p0, p1}, Lq7/c;->retainAll(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public final size()I
    .locals 0

    check-cast p0, Lq7/i;

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    check-cast p0, Lq7/y0;

    invoke-virtual {p0}, Lq7/y0;->size()I

    move-result p0

    return p0
.end method
