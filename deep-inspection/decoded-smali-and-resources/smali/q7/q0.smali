.class public final Lq7/q0;
.super Lq7/p0;
.source "SourceFile"

# interfaces
.implements Ljava/util/NavigableSet;


# direct methods
.method public constructor <init>(Lq7/o0;)V
    .locals 0

    invoke-direct {p0, p1}, Lq7/p0;-><init>(Lq7/o0;)V

    return-void
.end method


# virtual methods
.method public final ceiling(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    sget-object v0, Lq7/f;->h:Lq7/f;

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0, p1, v0}, Lq7/o0;->q(Ljava/lang/Object;Lq7/f;)Lq7/o0;

    move-result-object p0

    invoke-interface {p0}, Lq7/o0;->g()Lq7/x;

    move-result-object p0

    invoke-static {p0}, Lk9/c;->a(Lq7/x;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final descendingIterator()Ljava/util/Iterator;
    .locals 0

    invoke-virtual {p0}, Lq7/q0;->descendingSet()Ljava/util/NavigableSet;

    move-result-object p0

    check-cast p0, Lq7/p0;

    invoke-virtual {p0}, Lq7/p0;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public final descendingSet()Ljava/util/NavigableSet;
    .locals 1

    new-instance v0, Lq7/q0;

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0}, Lq7/o0;->c()Lq7/o0;

    move-result-object p0

    invoke-direct {v0, p0}, Lq7/q0;-><init>(Lq7/o0;)V

    return-object v0
.end method

.method public final floor(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    sget-object v0, Lq7/f;->h:Lq7/f;

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0, p1, v0}, Lq7/o0;->n(Ljava/lang/Object;Lq7/f;)Lq7/o0;

    move-result-object p0

    invoke-interface {p0}, Lq7/o0;->f()Lq7/x;

    move-result-object p0

    invoke-static {p0}, Lk9/c;->a(Lq7/x;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final headSet(Ljava/lang/Object;Z)Ljava/util/NavigableSet;
    .locals 1

    new-instance v0, Lq7/q0;

    if-eqz p2, :cond_0

    sget-object p2, Lq7/f;->h:Lq7/f;

    goto :goto_0

    :cond_0
    sget-object p2, Lq7/f;->e:Lq7/f;

    :goto_0
    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0, p1, p2}, Lq7/o0;->n(Ljava/lang/Object;Lq7/f;)Lq7/o0;

    move-result-object p0

    invoke-direct {v0, p0}, Lq7/q0;-><init>(Lq7/o0;)V

    return-object v0
.end method

.method public final higher(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    sget-object v0, Lq7/f;->e:Lq7/f;

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0, p1, v0}, Lq7/o0;->q(Ljava/lang/Object;Lq7/f;)Lq7/o0;

    move-result-object p0

    invoke-interface {p0}, Lq7/o0;->g()Lq7/x;

    move-result-object p0

    invoke-static {p0}, Lk9/c;->a(Lq7/x;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final lower(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    sget-object v0, Lq7/f;->e:Lq7/f;

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0, p1, v0}, Lq7/o0;->n(Ljava/lang/Object;Lq7/f;)Lq7/o0;

    move-result-object p0

    invoke-interface {p0}, Lq7/o0;->f()Lq7/x;

    move-result-object p0

    invoke-static {p0}, Lk9/c;->a(Lq7/x;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final pollFirst()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0}, Lq7/o0;->e()Lq7/x;

    move-result-object p0

    invoke-static {p0}, Lk9/c;->a(Lq7/x;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final pollLast()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0}, Lq7/o0;->m()Lq7/x;

    move-result-object p0

    invoke-static {p0}, Lk9/c;->a(Lq7/x;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final subSet(Ljava/lang/Object;ZLjava/lang/Object;Z)Ljava/util/NavigableSet;
    .locals 3

    new-instance v0, Lq7/q0;

    sget-object v1, Lq7/f;->h:Lq7/f;

    sget-object v2, Lq7/f;->e:Lq7/f;

    if-eqz p2, :cond_0

    move-object p2, v1

    goto :goto_0

    :cond_0
    move-object p2, v2

    :goto_0
    if-eqz p4, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0, p1, p2, p3, v1}, Lq7/o0;->o(Ljava/lang/Object;Lq7/f;Ljava/lang/Object;Lq7/f;)Lq7/o0;

    move-result-object p0

    invoke-direct {v0, p0}, Lq7/q0;-><init>(Lq7/o0;)V

    return-object v0
.end method

.method public final tailSet(Ljava/lang/Object;Z)Ljava/util/NavigableSet;
    .locals 1

    new-instance v0, Lq7/q0;

    if-eqz p2, :cond_0

    sget-object p2, Lq7/f;->h:Lq7/f;

    goto :goto_0

    :cond_0
    sget-object p2, Lq7/f;->e:Lq7/f;

    :goto_0
    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0, p1, p2}, Lq7/o0;->q(Ljava/lang/Object;Lq7/f;)Lq7/o0;

    move-result-object p0

    invoke-direct {v0, p0}, Lq7/q0;-><init>(Lq7/o0;)V

    return-object v0
.end method
