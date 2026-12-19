.class public abstract Lq7/p0;
.super Lq7/m0;
.source "SourceFile"

# interfaces
.implements Ljava/util/SortedSet;


# instance fields
.field public final e:Lq7/o0;


# direct methods
.method public constructor <init>(Lq7/o0;)V
    .locals 0

    invoke-direct {p0}, Lq7/m0;-><init>()V

    iput-object p1, p0, Lq7/p0;->e:Lq7/o0;

    return-void
.end method


# virtual methods
.method public final bridge synthetic clear()V
    .locals 0

    invoke-virtual {p0}, Lq7/p0;->s()V

    return-void
.end method

.method public final comparator()Ljava/util/Comparator;
    .locals 0

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0}, Lq7/o0;->comparator()Ljava/util/Comparator;

    move-result-object p0

    return-object p0
.end method

.method public final bridge synthetic contains(Ljava/lang/Object;)Z
    .locals 0

    invoke-virtual {p0, p1}, Lq7/p0;->t(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final bridge synthetic containsAll(Ljava/util/Collection;)Z
    .locals 0

    invoke-virtual {p0, p1}, Lq7/p0;->u(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public final first()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0}, Lq7/o0;->g()Lq7/x;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lq7/x;->b()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public final headSet(Ljava/lang/Object;)Ljava/util/SortedSet;
    .locals 1

    sget-object v0, Lq7/f;->e:Lq7/f;

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0, p1, v0}, Lq7/o0;->n(Ljava/lang/Object;Lq7/f;)Lq7/o0;

    move-result-object p0

    invoke-interface {p0}, Lq7/o0;->k()Ljava/util/NavigableSet;

    move-result-object p0

    return-object p0
.end method

.method public final bridge synthetic isEmpty()Z
    .locals 0

    invoke-virtual {p0}, Lq7/p0;->v()Z

    move-result p0

    return p0
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 1

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0}, Lq7/o0;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    new-instance v0, Lq7/w;

    invoke-direct {v0, p0}, Lq7/w;-><init>(Ljava/util/Iterator;)V

    return-object v0
.end method

.method public final last()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0}, Lq7/o0;->f()Lq7/x;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lq7/x;->b()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public final bridge synthetic remove(Ljava/lang/Object;)Z
    .locals 0

    invoke-virtual {p0, p1}, Lq7/p0;->w(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final s()V
    .locals 0

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0}, Ljava/util/Collection;->clear()V

    return-void
.end method

.method public final bridge synthetic size()I
    .locals 0

    invoke-virtual {p0}, Lq7/p0;->x()I

    move-result p0

    return p0
.end method

.method public final subSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedSet;
    .locals 2

    sget-object v0, Lq7/f;->h:Lq7/f;

    sget-object v1, Lq7/f;->e:Lq7/f;

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0, p1, v0, p2, v1}, Lq7/o0;->o(Ljava/lang/Object;Lq7/f;Ljava/lang/Object;Lq7/f;)Lq7/o0;

    move-result-object p0

    invoke-interface {p0}, Lq7/o0;->k()Ljava/util/NavigableSet;

    move-result-object p0

    return-object p0
.end method

.method public final t(Ljava/lang/Object;)Z
    .locals 0

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0, p1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final tailSet(Ljava/lang/Object;)Ljava/util/SortedSet;
    .locals 1

    sget-object v0, Lq7/f;->h:Lq7/f;

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0, p1, v0}, Lq7/o0;->q(Ljava/lang/Object;Lq7/f;)Lq7/o0;

    move-result-object p0

    invoke-interface {p0}, Lq7/o0;->k()Ljava/util/NavigableSet;

    move-result-object p0

    return-object p0
.end method

.method public final u(Ljava/util/Collection;)Z
    .locals 0

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0, p1}, Ljava/util/Collection;->containsAll(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public final v()Z
    .locals 0

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public final w(Ljava/lang/Object;)Z
    .locals 1

    const v0, 0x7fffffff

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0, v0, p1}, Lq7/v;->l(ILjava/lang/Object;)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final x()I
    .locals 0

    iget-object p0, p0, Lq7/p0;->e:Lq7/o0;

    invoke-interface {p0}, Lq7/v;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    return p0
.end method
