.class public final Lxn/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lxn/g;


# instance fields
.field public final e:Lxn/f;

.field public final h:Lxn/u;

.field public i:Z


# direct methods
.method public constructor <init>(Lxn/u;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lxn/f;

    invoke-direct {v0}, Lxn/f;-><init>()V

    iput-object v0, p0, Lxn/p;->e:Lxn/f;

    iput-object p1, p0, Lxn/p;->h:Lxn/u;

    return-void
.end method


# virtual methods
.method public final D(Ljava/lang/String;)Lxn/g;
    .locals 3

    iget-boolean v0, p0, Lxn/p;->i:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lxn/p;->e:Lxn/f;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, p1}, Lxn/f;->o0(IILjava/lang/String;)V

    invoke-virtual {p0}, Lxn/p;->N()Lxn/g;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final I(J)Lxn/g;
    .locals 1

    iget-boolean v0, p0, Lxn/p;->i:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lxn/p;->e:Lxn/f;

    invoke-virtual {v0, p1, p2}, Lxn/f;->l0(J)Lxn/f;

    invoke-virtual {p0}, Lxn/p;->N()Lxn/g;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final N()Lxn/g;
    .locals 8

    iget-boolean v0, p0, Lxn/p;->i:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lxn/p;->e:Lxn/f;

    iget-wide v1, v0, Lxn/f;->h:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    move-wide v1, v3

    goto :goto_0

    :cond_0
    iget-object v5, v0, Lxn/f;->e:Lxn/r;

    iget-object v5, v5, Lxn/r;->g:Lxn/r;

    iget v6, v5, Lxn/r;->c:I

    const/16 v7, 0x2000

    if-ge v6, v7, :cond_1

    iget-boolean v7, v5, Lxn/r;->e:Z

    if-eqz v7, :cond_1

    iget v5, v5, Lxn/r;->b:I

    sub-int/2addr v6, v5

    int-to-long v5, v6

    sub-long/2addr v1, v5

    :cond_1
    :goto_0
    cmp-long v3, v1, v3

    if-lez v3, :cond_2

    iget-object v3, p0, Lxn/p;->h:Lxn/u;

    invoke-interface {v3, v0, v1, v2}, Lxn/u;->R(Lxn/f;J)V

    :cond_2
    return-object p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final P([B)Lxn/g;
    .locals 3

    iget-boolean v0, p0, Lxn/p;->i:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lxn/p;->e:Lxn/f;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    array-length v2, p1

    invoke-virtual {v0, p1, v1, v2}, Lxn/f;->j0([BII)V

    invoke-virtual {p0}, Lxn/p;->N()Lxn/g;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final R(Lxn/f;J)V
    .locals 1

    iget-boolean v0, p0, Lxn/p;->i:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lxn/p;->e:Lxn/f;

    invoke-virtual {v0, p1, p2, p3}, Lxn/f;->R(Lxn/f;J)V

    invoke-virtual {p0}, Lxn/p;->N()Lxn/g;

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final U([BII)Lxn/g;
    .locals 1

    iget-boolean v0, p0, Lxn/p;->i:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lxn/p;->e:Lxn/f;

    invoke-virtual {v0, p1, p2, p3}, Lxn/f;->j0([BII)V

    invoke-virtual {p0}, Lxn/p;->N()Lxn/g;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final a()Lxn/x;
    .locals 0

    iget-object p0, p0, Lxn/p;->h:Lxn/u;

    invoke-interface {p0}, Lxn/u;->a()Lxn/x;

    move-result-object p0

    return-object p0
.end method

.method public final close()V
    .locals 6

    iget-object v0, p0, Lxn/p;->h:Lxn/u;

    iget-boolean v1, p0, Lxn/p;->i:Z

    if-eqz v1, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v1, p0, Lxn/p;->e:Lxn/f;

    iget-wide v2, v1, Lxn/f;->h:J

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_1

    invoke-interface {v0, v1, v2, v3}, Lxn/u;->R(Lxn/f;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_0

    :catchall_0
    move-exception v1

    :goto_0
    :try_start_1
    invoke-interface {v0}, Lxn/u;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    if-nez v1, :cond_2

    move-object v1, v0

    :cond_2
    :goto_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lxn/p;->i:Z

    if-nez v1, :cond_3

    return-void

    :cond_3
    sget-object p0, Lxn/y;->a:Ljava/nio/charset/Charset;

    throw v1
.end method

.method public final flush()V
    .locals 5

    iget-boolean v0, p0, Lxn/p;->i:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lxn/p;->e:Lxn/f;

    iget-wide v1, v0, Lxn/f;->h:J

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    iget-object p0, p0, Lxn/p;->h:Lxn/u;

    if-lez v3, :cond_0

    invoke-interface {p0, v0, v1, v2}, Lxn/u;->R(Lxn/f;J)V

    :cond_0
    invoke-interface {p0}, Lxn/u;->flush()V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final isOpen()Z
    .locals 0

    iget-boolean p0, p0, Lxn/p;->i:Z

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public final j(I)Lxn/g;
    .locals 1

    iget-boolean v0, p0, Lxn/p;->i:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lxn/p;->e:Lxn/f;

    invoke-virtual {v0, p1}, Lxn/f;->n0(I)V

    invoke-virtual {p0}, Lxn/p;->N()Lxn/g;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final o(I)Lxn/g;
    .locals 1

    iget-boolean v0, p0, Lxn/p;->i:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lxn/p;->e:Lxn/f;

    invoke-virtual {v0, p1}, Lxn/f;->m0(I)V

    invoke-virtual {p0}, Lxn/p;->N()Lxn/g;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final r(I)Lxn/g;
    .locals 1

    iget-boolean v0, p0, Lxn/p;->i:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lxn/p;->e:Lxn/f;

    invoke-virtual {v0, p1}, Lxn/f;->k0(I)V

    invoke-virtual {p0}, Lxn/p;->N()Lxn/g;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "buffer("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lxn/p;->h:Lxn/u;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final write(Ljava/nio/ByteBuffer;)I
    .locals 1

    iget-boolean v0, p0, Lxn/p;->i:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lxn/p;->e:Lxn/f;

    invoke-virtual {v0, p1}, Lxn/f;->write(Ljava/nio/ByteBuffer;)I

    move-result p1

    invoke-virtual {p0}, Lxn/p;->N()Lxn/g;

    return p1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
