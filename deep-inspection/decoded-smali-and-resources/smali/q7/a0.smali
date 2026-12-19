.class public final Lq7/a0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field public final e:Lq7/v;

.field public final h:Ljava/util/Iterator;

.field public i:Lq7/x;

.field public j:I

.field public k:I

.field public l:Z


# direct methods
.method public constructor <init>(Lq7/v;Ljava/util/Iterator;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq7/a0;->e:Lq7/v;

    iput-object p2, p0, Lq7/a0;->h:Ljava/util/Iterator;

    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .locals 1

    iget v0, p0, Lq7/a0;->j:I

    if-gtz v0, :cond_1

    iget-object p0, p0, Lq7/a0;->h:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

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

.method public final next()Ljava/lang/Object;
    .locals 2

    invoke-virtual {p0}, Lq7/a0;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lq7/a0;->j:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lq7/a0;->h:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lq7/x;

    iput-object v0, p0, Lq7/a0;->i:Lq7/x;

    invoke-virtual {v0}, Lq7/x;->a()I

    move-result v0

    iput v0, p0, Lq7/a0;->j:I

    iput v0, p0, Lq7/a0;->k:I

    :cond_0
    iget v0, p0, Lq7/a0;->j:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lq7/a0;->j:I

    iput-boolean v1, p0, Lq7/a0;->l:Z

    iget-object p0, p0, Lq7/a0;->i:Lq7/x;

    invoke-virtual {p0}, Lq7/x;->b()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public final remove()V
    .locals 3

    iget-boolean v0, p0, Lq7/a0;->l:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lq7/a0;->k:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lq7/a0;->h:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lq7/a0;->i:Lq7/x;

    invoke-virtual {v0}, Lq7/x;->b()Ljava/lang/Object;

    move-result-object v0

    iget-object v2, p0, Lq7/a0;->e:Lq7/v;

    invoke-interface {v2, v0}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    :goto_0
    iget v0, p0, Lq7/a0;->k:I

    sub-int/2addr v0, v1

    iput v0, p0, Lq7/a0;->k:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lq7/a0;->l:Z

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "no calls to next() since the last call to remove()"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
