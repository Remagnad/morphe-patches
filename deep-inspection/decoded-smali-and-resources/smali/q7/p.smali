.class public abstract Lq7/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Map;
.implements Ljava/io/Serializable;


# instance fields
.field public transient e:Lq7/f0;

.field public transient h:Lq7/g0;

.field public transient i:Lq7/h0;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/String;Ljavax/inject/Provider;Ljava/lang/String;Ljavax/inject/Provider;Ljava/lang/String;Ljavax/inject/Provider;Ljava/lang/String;Ljavax/inject/Provider;)Lq7/i0;
    .locals 2

    invoke-static {p0, p1}, Lk9/c;->h(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p2, p3}, Lk9/c;->h(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p4, p5}, Lk9/c;->h(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p6, p7}, Lk9/c;->h(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 p0, 0x1

    aput-object p1, v0, p0

    const/4 p0, 0x2

    aput-object p2, v0, p0

    const/4 p0, 0x3

    aput-object p3, v0, p0

    const/4 p0, 0x4

    aput-object p4, v0, p0

    const/4 p1, 0x5

    aput-object p5, v0, p1

    const/4 p1, 0x6

    aput-object p6, v0, p1

    const/4 p1, 0x7

    aput-object p7, v0, p1

    invoke-static {p0, v0}, Lq7/i0;->b(I[Ljava/lang/Object;)Lq7/i0;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final clear()V
    .locals 0

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final containsKey(Ljava/lang/Object;)Z
    .locals 0

    invoke-virtual {p0, p1}, Lq7/p;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final containsValue(Ljava/lang/Object;)Z
    .locals 4

    iget-object v0, p0, Lq7/p;->i:Lq7/h0;

    if-nez v0, :cond_0

    move-object v0, p0

    check-cast v0, Lq7/i0;

    new-instance v1, Lq7/h0;

    const/4 v2, 0x1

    iget v3, v0, Lq7/i0;->l:I

    iget-object v0, v0, Lq7/i0;->k:[Ljava/lang/Object;

    invoke-direct {v1, v0, v2, v3}, Lq7/h0;-><init>([Ljava/lang/Object;II)V

    iput-object v1, p0, Lq7/p;->i:Lq7/h0;

    move-object v0, v1

    :cond_0
    invoke-virtual {v0, p1}, Lq7/o;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final entrySet()Ljava/util/Set;
    .locals 4

    iget-object v0, p0, Lq7/p;->e:Lq7/f0;

    if-nez v0, :cond_0

    move-object v0, p0

    check-cast v0, Lq7/i0;

    new-instance v1, Lq7/f0;

    iget v2, v0, Lq7/i0;->l:I

    iget-object v3, v0, Lq7/i0;->k:[Ljava/lang/Object;

    invoke-direct {v1, v0, v3, v2}, Lq7/f0;-><init>(Lq7/p;[Ljava/lang/Object;I)V

    iput-object v1, p0, Lq7/p;->e:Lq7/f0;

    move-object v0, v1

    :cond_0
    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    instance-of v0, p1, Ljava/util/Map;

    if-eqz v0, :cond_1

    check-cast p1, Ljava/util/Map;

    invoke-virtual {p0}, Lq7/p;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public abstract get(Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method public final getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0, p1}, Lq7/p;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    move-object p2, p0

    :cond_0
    return-object p2
.end method

.method public final hashCode()I
    .locals 4

    iget-object v0, p0, Lq7/p;->e:Lq7/f0;

    if-nez v0, :cond_0

    move-object v0, p0

    check-cast v0, Lq7/i0;

    new-instance v1, Lq7/f0;

    iget v2, v0, Lq7/i0;->l:I

    iget-object v3, v0, Lq7/i0;->k:[Ljava/lang/Object;

    invoke-direct {v1, v0, v3, v2}, Lq7/f0;-><init>(Lq7/p;[Ljava/lang/Object;I)V

    iput-object v1, p0, Lq7/p;->e:Lq7/f0;

    move-object v0, v1

    :cond_0
    invoke-static {v0}, Lk9/c;->i0(Ljava/util/Set;)I

    move-result p0

    return p0
.end method

.method public final isEmpty()Z
    .locals 0

    check-cast p0, Lq7/i0;

    iget p0, p0, Lq7/i0;->l:I

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final keySet()Ljava/util/Set;
    .locals 5

    iget-object v0, p0, Lq7/p;->h:Lq7/g0;

    if-nez v0, :cond_0

    move-object v0, p0

    check-cast v0, Lq7/i0;

    new-instance v1, Lq7/h0;

    const/4 v2, 0x0

    iget v3, v0, Lq7/i0;->l:I

    iget-object v4, v0, Lq7/i0;->k:[Ljava/lang/Object;

    invoke-direct {v1, v4, v2, v3}, Lq7/h0;-><init>([Ljava/lang/Object;II)V

    new-instance v2, Lq7/g0;

    invoke-direct {v2, v0, v1}, Lq7/g0;-><init>(Lq7/p;Lq7/h0;)V

    iput-object v2, p0, Lq7/p;->h:Lq7/g0;

    move-object v0, v2

    :cond_0
    return-object v0
.end method

.method public final put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final putAll(Ljava/util/Map;)V
    .locals 0

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final remove(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 6

    move-object v0, p0

    check-cast v0, Lq7/i0;

    const-string v1, "size"

    iget v0, v0, Lq7/i0;->l:I

    invoke-static {v0, v1}, Lk9/c;->i(ILjava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    int-to-long v2, v0

    const-wide/16 v4, 0x8

    mul-long/2addr v2, v4

    const-wide/32 v4, 0x40000000

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v0, v2

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/16 v0, 0x7b

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lq7/p;->entrySet()Ljava/util/Set;

    move-result-object p0

    check-cast p0, Lq7/f0;

    invoke-virtual {p0}, Lq7/f0;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x1

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    if-nez v0, :cond_0

    const-string v0, ", "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v0, 0x3d

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/16 p0, 0x7d

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final values()Ljava/util/Collection;
    .locals 4

    iget-object v0, p0, Lq7/p;->i:Lq7/h0;

    if-nez v0, :cond_0

    move-object v0, p0

    check-cast v0, Lq7/i0;

    new-instance v1, Lq7/h0;

    const/4 v2, 0x1

    iget v3, v0, Lq7/i0;->l:I

    iget-object v0, v0, Lq7/i0;->k:[Ljava/lang/Object;

    invoke-direct {v1, v0, v2, v3}, Lq7/h0;-><init>([Ljava/lang/Object;II)V

    iput-object v1, p0, Lq7/p;->i:Lq7/h0;

    move-object v0, v1

    :cond_0
    return-object v0
.end method
