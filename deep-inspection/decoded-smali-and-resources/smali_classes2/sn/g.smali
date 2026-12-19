.class public final Lsn/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lrn/d;


# instance fields
.field public final a:Lnn/t;

.field public final b:Lqn/e;

.field public final c:Lxn/h;

.field public final d:Lxn/g;

.field public e:I

.field public f:J


# direct methods
.method public constructor <init>(Lnn/t;Lqn/e;Lxn/h;Lxn/g;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lsn/g;->e:I

    const-wide/32 v0, 0x40000

    iput-wide v0, p0, Lsn/g;->f:J

    iput-object p1, p0, Lsn/g;->a:Lnn/t;

    iput-object p2, p0, Lsn/g;->b:Lqn/e;

    iput-object p3, p0, Lsn/g;->c:Lxn/h;

    iput-object p4, p0, Lsn/g;->d:Lxn/g;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    iget-object p0, p0, Lsn/g;->d:Lxn/g;

    invoke-interface {p0}, Lxn/g;->flush()V

    return-void
.end method

.method public final b(Lnn/a0;)Lnn/b0;
    .locals 10

    iget-object v0, p0, Lsn/g;->b:Lqn/e;

    iget-object v1, v0, Lqn/e;->f:Lqh/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "Content-Type"

    invoke-virtual {p1, v1}, Lnn/a0;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lrn/f;->b(Lnn/a0;)Z

    move-result v2

    if-nez v2, :cond_0

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v2, v3}, Lsn/g;->g(J)Lsn/e;

    move-result-object p0

    new-instance p1, Lnn/b0;

    sget-object v0, Lxn/m;->a:Ljava/util/logging/Logger;

    new-instance v0, Lxn/q;

    invoke-direct {v0, p0}, Lxn/q;-><init>(Lxn/v;)V

    invoke-direct {p1, v1, v2, v3, v0}, Lnn/b0;-><init>(Ljava/lang/String;JLxn/q;)V

    return-object p1

    :cond_0
    const-string v2, "Transfer-Encoding"

    invoke-virtual {p1, v2}, Lnn/a0;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "chunked"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x5

    const-string v4, "state: "

    const/4 v5, 0x4

    const-wide/16 v6, -0x1

    if-eqz v2, :cond_2

    iget-object p1, p1, Lnn/a0;->e:Lnn/y;

    iget-object p1, p1, Lnn/y;->a:Lnn/p;

    iget v0, p0, Lsn/g;->e:I

    if-ne v0, v5, :cond_1

    iput v3, p0, Lsn/g;->e:I

    new-instance v0, Lsn/c;

    invoke-direct {v0, p0, p1}, Lsn/c;-><init>(Lsn/g;Lnn/p;)V

    new-instance p0, Lnn/b0;

    sget-object p1, Lxn/m;->a:Ljava/util/logging/Logger;

    new-instance p1, Lxn/q;

    invoke-direct {p1, v0}, Lxn/q;-><init>(Lxn/v;)V

    invoke-direct {p0, v1, v6, v7, p1}, Lnn/b0;-><init>(Ljava/lang/String;JLxn/q;)V

    return-object p0

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lsn/g;->e:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p1}, Lrn/f;->a(Lnn/a0;)J

    move-result-wide v8

    cmp-long p1, v8, v6

    if-eqz p1, :cond_3

    invoke-virtual {p0, v8, v9}, Lsn/g;->g(J)Lsn/e;

    move-result-object p0

    new-instance p1, Lnn/b0;

    sget-object v0, Lxn/m;->a:Ljava/util/logging/Logger;

    new-instance v0, Lxn/q;

    invoke-direct {v0, p0}, Lxn/q;-><init>(Lxn/v;)V

    invoke-direct {p1, v1, v8, v9, v0}, Lnn/b0;-><init>(Ljava/lang/String;JLxn/q;)V

    return-object p1

    :cond_3
    new-instance p1, Lnn/b0;

    iget v2, p0, Lsn/g;->e:I

    if-ne v2, v5, :cond_4

    iput v3, p0, Lsn/g;->e:I

    invoke-virtual {v0}, Lqn/e;->f()V

    new-instance v0, Lsn/f;

    invoke-direct {v0, p0}, Lsn/f;-><init>(Lsn/g;)V

    sget-object p0, Lxn/m;->a:Ljava/util/logging/Logger;

    new-instance p0, Lxn/q;

    invoke-direct {p0, v0}, Lxn/q;-><init>(Lxn/v;)V

    invoke-direct {p1, v1, v6, v7, p0}, Lnn/b0;-><init>(Ljava/lang/String;JLxn/q;)V

    return-object p1

    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lsn/g;->e:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final c(Z)Lnn/z;
    .locals 7

    iget v0, p0, Lsn/g;->e:I

    const/4 v1, 0x1

    const/4 v2, 0x3

    if-eq v0, v1, :cond_1

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "state: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lsn/g;->e:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    :try_start_0
    iget-object v0, p0, Lsn/g;->c:Lxn/h;

    iget-wide v3, p0, Lsn/g;->f:J

    invoke-interface {v0, v3, v4}, Lxn/h;->w(J)Ljava/lang/String;

    move-result-object v0

    iget-wide v3, p0, Lsn/g;->f:J

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    int-to-long v5, v1

    sub-long/2addr v3, v5

    iput-wide v3, p0, Lsn/g;->f:J

    invoke-static {v0}, Lq0/c;->g(Ljava/lang/String;)Lq0/c;

    move-result-object v0

    new-instance v1, Lnn/z;

    invoke-direct {v1}, Lnn/z;-><init>()V

    iget-object v3, v0, Lq0/c;->c:Ljava/lang/Object;

    check-cast v3, Lnn/u;

    iput-object v3, v1, Lnn/z;->b:Lnn/u;

    iget v3, v0, Lq0/c;->b:I

    iput v3, v1, Lnn/z;->c:I

    iget-object v3, v0, Lq0/c;->d:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iput-object v3, v1, Lnn/z;->d:Ljava/lang/String;

    invoke-virtual {p0}, Lsn/g;->h()Lnn/o;

    move-result-object v3

    invoke-virtual {v3}, Lnn/o;->e()Lc4/c;

    move-result-object v3

    iput-object v3, v1, Lnn/z;->f:Lc4/c;

    const/16 v3, 0x64

    if-eqz p1, :cond_2

    iget p1, v0, Lq0/c;->b:I

    if-ne p1, v3, :cond_2

    const/4 p0, 0x0

    return-object p0

    :cond_2
    iget p1, v0, Lq0/c;->b:I

    if-ne p1, v3, :cond_3

    iput v2, p0, Lsn/g;->e:I

    return-object v1

    :cond_3
    const/4 p1, 0x4

    iput p1, p0, Lsn/g;->e:I
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p1

    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unexpected end of stream on "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lsn/g;->b:Lqn/e;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    throw v0
.end method

.method public final cancel()V
    .locals 0

    iget-object p0, p0, Lsn/g;->b:Lqn/e;

    invoke-virtual {p0}, Lqn/e;->b()Lqn/b;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Lqn/b;->d:Ljava/net/Socket;

    invoke-static {p0}, Lon/c;->e(Ljava/net/Socket;)V

    :cond_0
    return-void
.end method

.method public final d(Lnn/y;J)Lxn/u;
    .locals 5

    const-string v0, "Transfer-Encoding"

    invoke-virtual {p1, v0}, Lnn/y;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "chunked"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x2

    const-string v1, "state: "

    const/4 v2, 0x1

    if-eqz p1, :cond_1

    iget p1, p0, Lsn/g;->e:I

    if-ne p1, v2, :cond_0

    iput v0, p0, Lsn/g;->e:I

    new-instance p1, Lsn/b;

    invoke-direct {p1, p0}, Lsn/b;-><init>(Lsn/g;)V

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lsn/g;->e:I

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    const-wide/16 v3, -0x1

    cmp-long p1, p2, v3

    if-eqz p1, :cond_3

    iget p1, p0, Lsn/g;->e:I

    if-ne p1, v2, :cond_2

    iput v0, p0, Lsn/g;->e:I

    new-instance p1, Lsn/d;

    invoke-direct {p1, p0, p2, p3}, Lsn/d;-><init>(Lsn/g;J)V

    return-object p1

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lsn/g;->e:I

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Cannot stream a request body without chunked encoding or a known content length!"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final e()V
    .locals 0

    iget-object p0, p0, Lsn/g;->d:Lxn/g;

    invoke-interface {p0}, Lxn/g;->flush()V

    return-void
.end method

.method public final f(Lnn/y;)V
    .locals 5

    iget-object v0, p0, Lsn/g;->b:Lqn/e;

    invoke-virtual {v0}, Lqn/e;->b()Lqn/b;

    move-result-object v0

    iget-object v0, v0, Lqn/b;->c:Lnn/d0;

    iget-object v0, v0, Lnn/d0;->b:Ljava/net/Proxy;

    invoke-virtual {v0}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lnn/y;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lnn/y;->a:Lnn/p;

    iget-object v3, v2, Lnn/p;->a:Ljava/lang/String;

    const-string v4, "https"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    sget-object v3, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    if-ne v0, v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    invoke-static {v2}, Lgi/k;->M(Lnn/p;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    const-string v0, " HTTP/1.1"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object p1, p1, Lnn/y;->c:Lnn/o;

    invoke-virtual {p0, p1, v0}, Lsn/g;->i(Lnn/o;Ljava/lang/String;)V

    return-void
.end method

.method public final g(J)Lsn/e;
    .locals 2

    iget v0, p0, Lsn/g;->e:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    const/4 v0, 0x5

    iput v0, p0, Lsn/g;->e:I

    new-instance v0, Lsn/e;

    invoke-direct {v0, p0, p1, p2}, Lsn/e;-><init>(Lsn/g;J)V

    return-object v0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "state: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lsn/g;->e:I

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final h()Lnn/o;
    .locals 6

    new-instance v0, Lc4/c;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lc4/c;-><init>(I)V

    :goto_0
    iget-object v1, p0, Lsn/g;->c:Lxn/h;

    iget-wide v2, p0, Lsn/g;->f:J

    invoke-interface {v1, v2, v3}, Lxn/h;->w(J)Ljava/lang/String;

    move-result-object v1

    iget-wide v2, p0, Lsn/g;->f:J

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    int-to-long v4, v4

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lsn/g;->f:J

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_2

    sget-object v2, Lqh/a;->h:Lqh/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, ":"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_0

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lc4/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const-string v4, ""

    if-eqz v2, :cond_1

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Lc4/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v4, v1}, Lc4/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    new-instance p0, Lnn/o;

    invoke-direct {p0, v0}, Lnn/o;-><init>(Lc4/c;)V

    return-object p0
.end method

.method public final i(Lnn/o;Ljava/lang/String;)V
    .locals 5

    iget v0, p0, Lsn/g;->e:I

    if-nez v0, :cond_1

    iget-object v0, p0, Lsn/g;->d:Lxn/g;

    invoke-interface {v0, p2}, Lxn/g;->D(Ljava/lang/String;)Lxn/g;

    move-result-object p2

    const-string v1, "\r\n"

    invoke-interface {p2, v1}, Lxn/g;->D(Ljava/lang/String;)Lxn/g;

    iget-object p2, p1, Lnn/o;->a:[Ljava/lang/String;

    array-length p2, p2

    div-int/lit8 p2, p2, 0x2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p2, :cond_0

    invoke-virtual {p1, v2}, Lnn/o;->d(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Lxn/g;->D(Ljava/lang/String;)Lxn/g;

    move-result-object v3

    const-string v4, ": "

    invoke-interface {v3, v4}, Lxn/g;->D(Ljava/lang/String;)Lxn/g;

    move-result-object v3

    invoke-virtual {p1, v2}, Lnn/o;->f(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Lxn/g;->D(Ljava/lang/String;)Lxn/g;

    move-result-object v3

    invoke-interface {v3, v1}, Lxn/g;->D(Ljava/lang/String;)Lxn/g;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-interface {v0, v1}, Lxn/g;->D(Ljava/lang/String;)Lxn/g;

    const/4 p1, 0x1

    iput p1, p0, Lsn/g;->e:I

    return-void

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "state: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lsn/g;->e:I

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
