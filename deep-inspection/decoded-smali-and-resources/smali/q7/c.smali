.class public abstract Lq7/c;
.super Ljava/util/AbstractCollection;
.source "SourceFile"

# interfaces
.implements Lq7/v;


# instance fields
.field public transient e:Lq7/q0;

.field public transient h:Lq7/b;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    return-void
.end method


# virtual methods
.method public final add(Ljava/lang/Object;)Z
    .locals 1

    check-cast p0, Lq7/y0;

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lq7/y0;->s(ILjava/lang/Object;)I

    return v0
.end method

.method public final addAll(Ljava/util/Collection;)Z
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lq7/v;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    check-cast p1, Lq7/v;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-interface {p1}, Lq7/v;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lq7/x;

    invoke-virtual {v0}, Lq7/x;->b()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0}, Lq7/x;->a()I

    move-result v0

    move-object v2, p0

    check-cast v2, Lq7/y0;

    invoke-virtual {v2, v0, v1}, Lq7/y0;->s(ILjava/lang/Object;)I

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    goto :goto_2

    :cond_2
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Lq7/c;->add(Ljava/lang/Object;)Z

    or-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    return v1
.end method

.method public final contains(Ljava/lang/Object;)Z
    .locals 0

    check-cast p0, Lq7/y0;

    invoke-virtual {p0, p1}, Lq7/y0;->j(Ljava/lang/Object;)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final entrySet()Ljava/util/Set;
    .locals 2

    iget-object v0, p0, Lq7/c;->h:Lq7/b;

    if-nez v0, :cond_0

    new-instance v0, Lq7/b;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lq7/b;-><init>(Lq7/v;I)V

    iput-object v0, p0, Lq7/c;->h:Lq7/b;

    :cond_0
    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    goto :goto_1

    :cond_0
    instance-of v1, p1, Lq7/v;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    check-cast p1, Lq7/v;

    move-object v1, p0

    check-cast v1, Lq7/y0;

    invoke-virtual {v1}, Lq7/y0;->size()I

    move-result v3

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v4

    if-ne v3, v4, :cond_3

    invoke-virtual {p0}, Lq7/c;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    invoke-interface {p1}, Lq7/v;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    if-eq p0, v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {p1}, Lq7/v;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lq7/x;

    invoke-virtual {p1}, Lq7/x;->b()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Lq7/y0;->j(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {p1}, Lq7/x;->a()I

    move-result p1

    if-eq v3, p1, :cond_2

    :cond_3
    :goto_0
    move v0, v2

    :cond_4
    :goto_1
    return v0
.end method

.method public final hashCode()I
    .locals 0

    invoke-virtual {p0}, Lq7/c;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->hashCode()I

    move-result p0

    return p0
.end method

.method public final isEmpty()Z
    .locals 0

    invoke-virtual {p0}, Lq7/c;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public final remove(Ljava/lang/Object;)Z
    .locals 1

    check-cast p0, Lq7/y0;

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lq7/y0;->l(ILjava/lang/Object;)I

    move-result p0

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final removeAll(Ljava/util/Collection;)Z
    .locals 1

    instance-of v0, p1, Lq7/v;

    if-eqz v0, :cond_0

    check-cast p1, Lq7/v;

    invoke-interface {p1}, Lq7/v;->a()Ljava/util/NavigableSet;

    move-result-object p1

    :cond_0
    check-cast p0, Lq7/e;

    invoke-virtual {p0}, Lq7/e;->k()Ljava/util/NavigableSet;

    move-result-object p0

    check-cast p0, Lq7/m0;

    invoke-virtual {p0, p1}, Lq7/m0;->removeAll(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public final retainAll(Ljava/util/Collection;)Z
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lq7/v;

    if-eqz v0, :cond_0

    check-cast p1, Lq7/v;

    invoke-interface {p1}, Lq7/v;->a()Ljava/util/NavigableSet;

    move-result-object p1

    :cond_0
    check-cast p0, Lq7/e;

    invoke-virtual {p0}, Lq7/e;->k()Ljava/util/NavigableSet;

    move-result-object p0

    check-cast p0, Lq7/m0;

    invoke-virtual {p0, p1}, Lq7/m0;->retainAll(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lq7/c;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
