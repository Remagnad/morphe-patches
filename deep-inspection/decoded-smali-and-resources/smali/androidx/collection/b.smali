.class public Landroidx/collection/b;
.super Landroidx/collection/k;
.source "SourceFile"

# interfaces
.implements Ljava/util/Map;


# instance fields
.field mCollections:Landroidx/collection/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/j;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroidx/collection/k;-><init>()V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 2
    invoke-direct {p0, p1}, Landroidx/collection/k;-><init>(I)V

    return-void
.end method

.method public constructor <init>(Landroidx/collection/b;)V
    .locals 0

    .line 3
    invoke-direct {p0}, Landroidx/collection/k;-><init>()V

    if-eqz p1, :cond_0

    .line 4
    invoke-virtual {p0, p1}, Landroidx/collection/k;->putAll(Landroidx/collection/k;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public containsAll(Ljava/util/Collection;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    :goto_0
    return p0
.end method

.method public entrySet()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Landroidx/collection/b;->mCollections:Landroidx/collection/j;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-instance v0, Landroidx/collection/a;

    invoke-direct {v0, v1, p0}, Landroidx/collection/a;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Landroidx/collection/b;->mCollections:Landroidx/collection/j;

    :cond_0
    iget-object p0, p0, Landroidx/collection/b;->mCollections:Landroidx/collection/j;

    iget-object v0, p0, Landroidx/collection/j;->a:Landroidx/collection/g;

    if-nez v0, :cond_1

    new-instance v0, Landroidx/collection/g;

    invoke-direct {v0, p0, v1}, Landroidx/collection/g;-><init>(Landroidx/collection/j;I)V

    iput-object v0, p0, Landroidx/collection/j;->a:Landroidx/collection/g;

    :cond_1
    iget-object p0, p0, Landroidx/collection/j;->a:Landroidx/collection/g;

    return-object p0
.end method

.method public keySet()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Landroidx/collection/b;->mCollections:Landroidx/collection/j;

    if-nez v0, :cond_0

    new-instance v0, Landroidx/collection/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Landroidx/collection/a;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Landroidx/collection/b;->mCollections:Landroidx/collection/j;

    :cond_0
    iget-object p0, p0, Landroidx/collection/b;->mCollections:Landroidx/collection/j;

    iget-object v0, p0, Landroidx/collection/j;->b:Landroidx/collection/g;

    if-nez v0, :cond_1

    new-instance v0, Landroidx/collection/g;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Landroidx/collection/g;-><init>(Landroidx/collection/j;I)V

    iput-object v0, p0, Landroidx/collection/j;->b:Landroidx/collection/g;

    :cond_1
    iget-object p0, p0, Landroidx/collection/j;->b:Landroidx/collection/g;

    return-object p0
.end method

.method public putAll(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    iget v0, p0, Landroidx/collection/k;->mSize:I

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Landroidx/collection/k;->ensureCapacity(I)V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Landroidx/collection/k;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public values()Ljava/util/Collection;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Landroidx/collection/b;->mCollections:Landroidx/collection/j;

    if-nez v0, :cond_0

    new-instance v0, Landroidx/collection/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Landroidx/collection/a;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Landroidx/collection/b;->mCollections:Landroidx/collection/j;

    :cond_0
    iget-object p0, p0, Landroidx/collection/b;->mCollections:Landroidx/collection/j;

    iget-object v0, p0, Landroidx/collection/j;->c:Landroidx/collection/i;

    if-nez v0, :cond_1

    new-instance v0, Landroidx/collection/i;

    invoke-direct {v0, p0}, Landroidx/collection/i;-><init>(Landroidx/collection/j;)V

    iput-object v0, p0, Landroidx/collection/j;->c:Landroidx/collection/i;

    :cond_1
    iget-object p0, p0, Landroidx/collection/j;->c:Landroidx/collection/i;

    return-object p0
.end method
