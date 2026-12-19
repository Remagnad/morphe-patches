.class public final Landroidx/collection/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Collection;


# instance fields
.field public final synthetic e:Landroidx/collection/j;


# direct methods
.method public constructor <init>(Landroidx/collection/j;)V
    .locals 0

    iput-object p1, p0, Landroidx/collection/i;->e:Landroidx/collection/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final add(Ljava/lang/Object;)Z
    .locals 0

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final addAll(Ljava/util/Collection;)Z
    .locals 0

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final clear()V
    .locals 0

    iget-object p0, p0, Landroidx/collection/i;->e:Landroidx/collection/j;

    invoke-virtual {p0}, Landroidx/collection/j;->a()V

    return-void
.end method

.method public final contains(Ljava/lang/Object;)Z
    .locals 1

    iget-object p0, p0, Landroidx/collection/i;->e:Landroidx/collection/j;

    check-cast p0, Landroidx/collection/a;

    iget v0, p0, Landroidx/collection/a;->d:I

    iget-object p0, p0, Landroidx/collection/a;->e:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Landroidx/collection/b;

    invoke-virtual {p0, p1}, Landroidx/collection/k;->indexOfValue(Ljava/lang/Object;)I

    move-result p0

    goto :goto_1

    :goto_0
    check-cast p0, Landroidx/collection/c;

    invoke-virtual {p0, p1}, Landroidx/collection/c;->indexOf(Ljava/lang/Object;)I

    move-result p0

    :goto_1
    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_2

    :cond_0
    const/4 p0, 0x0

    :goto_2
    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final containsAll(Ljava/util/Collection;)Z
    .locals 1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/collection/i;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public final isEmpty()Z
    .locals 0

    iget-object p0, p0, Landroidx/collection/i;->e:Landroidx/collection/j;

    invoke-virtual {p0}, Landroidx/collection/j;->d()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 2

    new-instance v0, Landroidx/collection/f;

    iget-object p0, p0, Landroidx/collection/i;->e:Landroidx/collection/j;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Landroidx/collection/f;-><init>(Landroidx/collection/j;I)V

    return-object v0
.end method

.method public final remove(Ljava/lang/Object;)Z
    .locals 2

    iget-object p0, p0, Landroidx/collection/i;->e:Landroidx/collection/j;

    move-object v0, p0

    check-cast v0, Landroidx/collection/a;

    iget v1, v0, Landroidx/collection/a;->d:I

    iget-object v0, v0, Landroidx/collection/a;->e:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast v0, Landroidx/collection/b;

    invoke-virtual {v0, p1}, Landroidx/collection/k;->indexOfValue(Ljava/lang/Object;)I

    move-result p1

    goto :goto_1

    :goto_0
    check-cast v0, Landroidx/collection/c;

    invoke-virtual {v0, p1}, Landroidx/collection/c;->indexOf(Ljava/lang/Object;)I

    move-result p1

    :goto_1
    if-ltz p1, :cond_0

    invoke-virtual {p0, p1}, Landroidx/collection/j;->f(I)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final removeAll(Ljava/util/Collection;)Z
    .locals 5

    iget-object p0, p0, Landroidx/collection/i;->e:Landroidx/collection/j;

    invoke-virtual {p0}, Landroidx/collection/j;->d()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    const/4 v3, 0x1

    invoke-virtual {p0, v1, v3}, Landroidx/collection/j;->b(II)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {p0, v1}, Landroidx/collection/j;->f(I)V

    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v0, v0, -0x1

    move v2, v3

    :cond_0
    add-int/2addr v1, v3

    goto :goto_0

    :cond_1
    return v2
.end method

.method public final retainAll(Ljava/util/Collection;)Z
    .locals 5

    iget-object p0, p0, Landroidx/collection/i;->e:Landroidx/collection/j;

    invoke-virtual {p0}, Landroidx/collection/j;->d()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    const/4 v3, 0x1

    invoke-virtual {p0, v1, v3}, Landroidx/collection/j;->b(II)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {p0, v1}, Landroidx/collection/j;->f(I)V

    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v0, v0, -0x1

    move v2, v3

    :cond_0
    add-int/2addr v1, v3

    goto :goto_0

    :cond_1
    return v2
.end method

.method public final size()I
    .locals 0

    iget-object p0, p0, Landroidx/collection/i;->e:Landroidx/collection/j;

    invoke-virtual {p0}, Landroidx/collection/j;->d()I

    move-result p0

    return p0
.end method

.method public final toArray()[Ljava/lang/Object;
    .locals 4

    .line 2
    iget-object p0, p0, Landroidx/collection/i;->e:Landroidx/collection/j;

    invoke-virtual {p0}, Landroidx/collection/j;->d()I

    move-result v0

    .line 3
    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    const/4 v3, 0x1

    .line 4
    invoke-virtual {p0, v2, v3}, Landroidx/collection/j;->b(II)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public final toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object p0, p0, Landroidx/collection/i;->e:Landroidx/collection/j;

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Landroidx/collection/j;->i(I[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
