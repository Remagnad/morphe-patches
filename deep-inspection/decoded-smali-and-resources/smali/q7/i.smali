.class public abstract Lq7/i;
.super Lq7/j;
.source "SourceFile"

# interfaces
.implements Lq7/o0;
.implements Lq7/v;


# instance fields
.field public transient e:Lq7/c0;

.field public transient h:Lq7/q0;

.field public transient i:Lq7/b;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lq7/j;-><init>()V

    return-void
.end method


# virtual methods
.method public final bridge synthetic a()Ljava/util/NavigableSet;
    .locals 0

    invoke-virtual {p0}, Lq7/i;->k()Ljava/util/NavigableSet;

    move-result-object p0

    return-object p0
.end method

.method public final c()Lq7/o0;
    .locals 0

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    return-object p0
.end method

.method public final comparator()Ljava/util/Comparator;
    .locals 2

    iget-object v0, p0, Lq7/i;->e:Lq7/c0;

    if-nez v0, :cond_1

    move-object v0, p0

    check-cast v0, Lq7/d;

    iget-object v0, v0, Lq7/d;->j:Lq7/e;

    iget-object v0, v0, Lq7/e;->i:Ljava/util/Comparator;

    instance-of v1, v0, Lq7/c0;

    if-eqz v1, :cond_0

    check-cast v0, Lq7/c0;

    goto :goto_0

    :cond_0
    new-instance v1, Lq7/h;

    invoke-direct {v1, v0}, Lq7/h;-><init>(Ljava/util/Comparator;)V

    move-object v0, v1

    :goto_0
    invoke-virtual {v0}, Lq7/c0;->a()Lq7/c0;

    move-result-object v0

    iput-object v0, p0, Lq7/i;->e:Lq7/c0;

    :cond_1
    return-object v0
.end method

.method public final d(ILjava/lang/Object;)Z
    .locals 0

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    check-cast p0, Lq7/y0;

    invoke-virtual {p0, p1, p2}, Lq7/y0;->d(ILjava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final e()Lq7/x;
    .locals 0

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    invoke-virtual {p0}, Lq7/e;->m()Lq7/x;

    move-result-object p0

    return-object p0
.end method

.method public final entrySet()Ljava/util/Set;
    .locals 2

    iget-object v0, p0, Lq7/i;->i:Lq7/b;

    if-nez v0, :cond_0

    new-instance v0, Lq7/b;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lq7/b;-><init>(Lq7/v;I)V

    iput-object v0, p0, Lq7/i;->i:Lq7/b;

    :cond_0
    return-object v0
.end method

.method public final bridge synthetic equals(Ljava/lang/Object;)Z
    .locals 0

    invoke-virtual {p0, p1}, Lq7/i;->s(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final f()Lq7/x;
    .locals 0

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    invoke-virtual {p0}, Lq7/e;->g()Lq7/x;

    move-result-object p0

    return-object p0
.end method

.method public final g()Lq7/x;
    .locals 0

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    invoke-virtual {p0}, Lq7/e;->f()Lq7/x;

    move-result-object p0

    return-object p0
.end method

.method public final bridge synthetic hashCode()I
    .locals 0

    invoke-virtual {p0}, Lq7/i;->t()I

    move-result p0

    return p0
.end method

.method public final j(Ljava/lang/Object;)I
    .locals 0

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    check-cast p0, Lq7/y0;

    invoke-virtual {p0, p1}, Lq7/y0;->j(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final k()Ljava/util/NavigableSet;
    .locals 1

    iget-object v0, p0, Lq7/i;->h:Lq7/q0;

    if-nez v0, :cond_0

    new-instance v0, Lq7/q0;

    invoke-direct {v0, p0}, Lq7/q0;-><init>(Lq7/o0;)V

    iput-object v0, p0, Lq7/i;->h:Lq7/q0;

    :cond_0
    return-object v0
.end method

.method public final l(ILjava/lang/Object;)I
    .locals 0

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    check-cast p0, Lq7/y0;

    invoke-virtual {p0, p1, p2}, Lq7/y0;->l(ILjava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final m()Lq7/x;
    .locals 0

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    invoke-virtual {p0}, Lq7/e;->e()Lq7/x;

    move-result-object p0

    return-object p0
.end method

.method public final n(Ljava/lang/Object;Lq7/f;)Lq7/o0;
    .locals 0

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    check-cast p0, Lq7/y0;

    invoke-virtual {p0, p1, p2}, Lq7/y0;->q(Ljava/lang/Object;Lq7/f;)Lq7/o0;

    move-result-object p0

    check-cast p0, Lq7/e;

    invoke-virtual {p0}, Lq7/e;->c()Lq7/o0;

    move-result-object p0

    return-object p0
.end method

.method public final o(Ljava/lang/Object;Lq7/f;Ljava/lang/Object;Lq7/f;)Lq7/o0;
    .locals 0

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    invoke-virtual {p0, p3, p4, p1, p2}, Lq7/e;->o(Ljava/lang/Object;Lq7/f;Ljava/lang/Object;Lq7/f;)Lq7/o0;

    move-result-object p0

    check-cast p0, Lq7/e;

    invoke-virtual {p0}, Lq7/e;->c()Lq7/o0;

    move-result-object p0

    return-object p0
.end method

.method public final q(Ljava/lang/Object;Lq7/f;)Lq7/o0;
    .locals 0

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    check-cast p0, Lq7/y0;

    invoke-virtual {p0, p1, p2}, Lq7/y0;->n(Ljava/lang/Object;Lq7/f;)Lq7/o0;

    move-result-object p0

    check-cast p0, Lq7/e;

    invoke-virtual {p0}, Lq7/e;->c()Lq7/o0;

    move-result-object p0

    return-object p0
.end method

.method public final s(Ljava/lang/Object;)Z
    .locals 0

    if-eq p1, p0, :cond_1

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    invoke-virtual {p0, p1}, Lq7/c;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public final t()I
    .locals 0

    check-cast p0, Lq7/d;

    iget-object p0, p0, Lq7/d;->j:Lq7/e;

    invoke-virtual {p0}, Lq7/c;->hashCode()I

    move-result p0

    return p0
.end method

.method public final toArray()[Ljava/lang/Object;
    .locals 1

    .line 9
    invoke-virtual {p0}, Lq7/j;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/Object;

    .line 10
    invoke-virtual {p0, v0}, Lq7/i;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 4

    .line 1
    invoke-virtual {p0}, Lq7/j;->size()I

    move-result v0

    .line 2
    array-length v1, p1

    if-ge v1, v0, :cond_0

    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object p1

    .line 4
    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    .line 5
    :cond_0
    check-cast p0, Lq7/d;

    invoke-virtual {p0}, Lq7/d;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :goto_0
    move-object v2, p0

    check-cast v2, Lq7/a0;

    invoke-virtual {v2}, Lq7/a0;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lq7/a0;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, v1, 0x1

    .line 6
    aput-object v2, p1, v1

    move v1, v3

    goto :goto_0

    .line 7
    :cond_1
    array-length p0, p1

    if-le p0, v0, :cond_2

    const/4 p0, 0x0

    .line 8
    aput-object p0, p1, v0

    :cond_2
    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lq7/i;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
