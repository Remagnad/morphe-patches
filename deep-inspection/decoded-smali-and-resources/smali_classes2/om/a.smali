.class public final Lom/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/ListIterator;
.implements Lvm/a;


# instance fields
.field public final e:Lom/b;

.field public h:I

.field public i:I


# direct methods
.method public constructor <init>(Lom/b;I)V
    .locals 1

    const-string v0, "list"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lom/a;->e:Lom/b;

    iput p2, p0, Lom/a;->h:I

    const/4 p1, -0x1

    iput p1, p0, Lom/a;->i:I

    return-void
.end method


# virtual methods
.method public final add(Ljava/lang/Object;)V
    .locals 2

    iget v0, p0, Lom/a;->h:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lom/a;->h:I

    iget-object v1, p0, Lom/a;->e:Lom/b;

    invoke-virtual {v1, v0, p1}, Lom/b;->add(ILjava/lang/Object;)V

    const/4 p1, -0x1

    iput p1, p0, Lom/a;->i:I

    return-void
.end method

.method public final hasNext()Z
    .locals 1

    iget v0, p0, Lom/a;->h:I

    iget-object p0, p0, Lom/a;->e:Lom/b;

    iget p0, p0, Lom/b;->i:I

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final hasPrevious()Z
    .locals 0

    iget p0, p0, Lom/a;->h:I

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final next()Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lom/a;->h:I

    iget-object v1, p0, Lom/a;->e:Lom/b;

    iget v2, v1, Lom/b;->i:I

    if-ge v0, v2, :cond_0

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lom/a;->h:I

    iput v0, p0, Lom/a;->i:I

    iget-object p0, v1, Lom/b;->e:[Ljava/lang/Object;

    iget v1, v1, Lom/b;->h:I

    add-int/2addr v1, v0

    aget-object p0, p0, v1

    return-object p0

    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public final nextIndex()I
    .locals 0

    iget p0, p0, Lom/a;->h:I

    return p0
.end method

.method public final previous()Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lom/a;->h:I

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lom/a;->h:I

    iput v0, p0, Lom/a;->i:I

    iget-object p0, p0, Lom/a;->e:Lom/b;

    iget-object v1, p0, Lom/b;->e:[Ljava/lang/Object;

    iget p0, p0, Lom/b;->h:I

    add-int/2addr p0, v0

    aget-object p0, v1, p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public final previousIndex()I
    .locals 0

    iget p0, p0, Lom/a;->h:I

    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method public final remove()V
    .locals 3

    iget v0, p0, Lom/a;->i:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    iget-object v2, p0, Lom/a;->e:Lom/b;

    invoke-virtual {v2, v0}, Lnm/e;->remove(I)Ljava/lang/Object;

    iget v0, p0, Lom/a;->i:I

    iput v0, p0, Lom/a;->h:I

    iput v1, p0, Lom/a;->i:I

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Call next() or previous() before removing element from the iterator."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final set(Ljava/lang/Object;)V
    .locals 2

    iget v0, p0, Lom/a;->i:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    iget-object p0, p0, Lom/a;->e:Lom/b;

    invoke-virtual {p0, v0, p1}, Lom/b;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Call next() or previous() before replacing element from the iterator."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
