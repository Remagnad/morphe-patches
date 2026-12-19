.class public final Lf3/l0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lk3/h;
.implements Lk3/g;


# static fields
.field public static final o:Ljava/util/TreeMap;


# instance fields
.field public final e:I

.field public volatile h:Ljava/lang/String;

.field public final i:[J

.field public final j:[D

.field public final k:[Ljava/lang/String;

.field public final l:[[B

.field public final m:[I

.field public n:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    sput-object v0, Lf3/l0;->o:Ljava/util/TreeMap;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lf3/l0;->e:I

    add-int/lit8 p1, p1, 0x1

    new-array v0, p1, [I

    iput-object v0, p0, Lf3/l0;->m:[I

    new-array v0, p1, [J

    iput-object v0, p0, Lf3/l0;->i:[J

    new-array v0, p1, [D

    iput-object v0, p0, Lf3/l0;->j:[D

    new-array v0, p1, [Ljava/lang/String;

    iput-object v0, p0, Lf3/l0;->k:[Ljava/lang/String;

    new-array p1, p1, [[B

    iput-object p1, p0, Lf3/l0;->l:[[B

    return-void
.end method

.method public static final Y(ILjava/lang/String;)Lf3/l0;
    .locals 3

    sget-object v0, Lf3/l0;->o:Ljava/util/TreeMap;

    monitor-enter v0

    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/TreeMap;->ceilingEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/TreeMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/l0;

    iput-object p1, v1, Lf3/l0;->h:Ljava/lang/String;

    iput p0, v1, Lf3/l0;->n:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    goto :goto_0

    :cond_0
    monitor-exit v0

    new-instance v1, Lf3/l0;

    invoke-direct {v1, p0}, Lf3/l0;-><init>(I)V

    iput-object p1, v1, Lf3/l0;->h:Ljava/lang/String;

    iput p0, v1, Lf3/l0;->n:I

    :goto_0
    return-object v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method public final B(I[B)V
    .locals 2

    iget-object v0, p0, Lf3/l0;->m:[I

    const/4 v1, 0x5

    aput v1, v0, p1

    iget-object p0, p0, Lf3/l0;->l:[[B

    aput-object p2, p0, p1

    return-void
.end method

.method public final L(I)V
    .locals 1

    iget-object p0, p0, Lf3/l0;->m:[I

    const/4 v0, 0x1

    aput v0, p0, p1

    return-void
.end method

.method public final N()Ljava/lang/String;
    .locals 1

    iget-object p0, p0, Lf3/l0;->h:Ljava/lang/String;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Required value was null."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final U(Lf3/a0;)V
    .locals 6

    iget v0, p0, Lf3/l0;->n:I

    const/4 v1, 0x1

    if-gt v1, v0, :cond_7

    move v2, v1

    :goto_0
    iget-object v3, p0, Lf3/l0;->m:[I

    aget v3, v3, v2

    if-eq v3, v1, :cond_6

    const/4 v4, 0x2

    if-eq v3, v4, :cond_5

    const/4 v4, 0x3

    if-eq v3, v4, :cond_4

    const/4 v4, 0x4

    const-string v5, "Required value was null."

    if-eq v3, v4, :cond_2

    const/4 v4, 0x5

    if-eq v3, v4, :cond_0

    goto :goto_1

    :cond_0
    iget-object v3, p0, Lf3/l0;->l:[[B

    aget-object v3, v3, v2

    if-eqz v3, :cond_1

    invoke-virtual {p1, v2, v3}, Lf3/a0;->B(I[B)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object v3, p0, Lf3/l0;->k:[Ljava/lang/String;

    aget-object v3, v3, v2

    if-eqz v3, :cond_3

    invoke-virtual {p1, v2, v3}, Lf3/a0;->i(ILjava/lang/String;)V

    goto :goto_1

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    iget-object v3, p0, Lf3/l0;->j:[D

    aget-wide v3, v3, v2

    invoke-virtual {p1, v2, v3, v4}, Lf3/a0;->p(ID)V

    goto :goto_1

    :cond_5
    iget-object v3, p0, Lf3/l0;->i:[J

    aget-wide v3, v3, v2

    invoke-virtual {p1, v2, v3, v4}, Lf3/a0;->x(IJ)V

    goto :goto_1

    :cond_6
    invoke-virtual {p1, v2}, Lf3/a0;->L(I)V

    :goto_1
    if-eq v2, v0, :cond_7

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_7
    return-void
.end method

.method public final Z()V
    .locals 3

    sget-object v0, Lf3/l0;->o:Ljava/util/TreeMap;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lf3/l0;->e:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/util/TreeMap;->size()I

    move-result p0

    const/16 v1, 0xf

    if-le p0, v1, :cond_0

    invoke-virtual {v0}, Ljava/util/TreeMap;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0xa

    invoke-virtual {v0}, Ljava/util/TreeMap;->descendingKeySet()Ljava/util/NavigableSet;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/NavigableSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-string v2, "queryPool.descendingKeySet().iterator()"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    add-int/lit8 v2, p0, -0x1

    if-lez p0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move p0, v2

    goto :goto_0

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public final close()V
    .locals 0

    return-void
.end method

.method public final i(ILjava/lang/String;)V
    .locals 2

    const-string v0, "value"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lf3/l0;->m:[I

    const/4 v1, 0x4

    aput v1, v0, p1

    iget-object p0, p0, Lf3/l0;->k:[Ljava/lang/String;

    aput-object p2, p0, p1

    return-void
.end method

.method public final p(ID)V
    .locals 2

    iget-object v0, p0, Lf3/l0;->m:[I

    const/4 v1, 0x3

    aput v1, v0, p1

    iget-object p0, p0, Lf3/l0;->j:[D

    aput-wide p2, p0, p1

    return-void
.end method

.method public final x(IJ)V
    .locals 2

    iget-object v0, p0, Lf3/l0;->m:[I

    const/4 v1, 0x2

    aput v1, v0, p1

    iget-object p0, p0, Lf3/l0;->i:[J

    aput-wide p2, p0, p1

    return-void
.end method
