.class public final Ltn/z;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:J

.field public b:J

.field public final c:I

.field public final d:Ltn/u;

.field public final e:Ljava/util/ArrayDeque;

.field public f:Z

.field public final g:Ltn/y;

.field public final h:Ltn/x;

.field public final i:Lnn/v;

.field public final j:Lnn/v;

.field public k:Ltn/b;


# direct methods
.method public constructor <init>(ILtn/u;ZZLnn/o;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ltn/z;->a:J

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Ltn/z;->e:Ljava/util/ArrayDeque;

    new-instance v1, Lnn/v;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p0}, Lnn/v;-><init>(ILjava/lang/Object;)V

    iput-object v1, p0, Ltn/z;->i:Lnn/v;

    new-instance v1, Lnn/v;

    invoke-direct {v1, v2, p0}, Lnn/v;-><init>(ILjava/lang/Object;)V

    iput-object v1, p0, Ltn/z;->j:Lnn/v;

    const/4 v1, 0x0

    iput-object v1, p0, Ltn/z;->k:Ltn/b;

    if-eqz p2, :cond_5

    iput p1, p0, Ltn/z;->c:I

    iput-object p2, p0, Ltn/z;->d:Ltn/u;

    iget-object p1, p2, Ltn/u;->u:Lf/o;

    invoke-virtual {p1}, Lf/o;->c()I

    move-result p1

    int-to-long v1, p1

    iput-wide v1, p0, Ltn/z;->b:J

    new-instance p1, Ltn/y;

    iget-object p2, p2, Ltn/u;->t:Lf/o;

    invoke-virtual {p2}, Lf/o;->c()I

    move-result p2

    int-to-long v1, p2

    invoke-direct {p1, p0, v1, v2}, Ltn/y;-><init>(Ltn/z;J)V

    iput-object p1, p0, Ltn/z;->g:Ltn/y;

    new-instance p2, Ltn/x;

    invoke-direct {p2, p0}, Ltn/x;-><init>(Ltn/z;)V

    iput-object p2, p0, Ltn/z;->h:Ltn/x;

    iput-boolean p4, p1, Ltn/y;->k:Z

    iput-boolean p3, p2, Ltn/x;->i:Z

    if-eqz p5, :cond_0

    invoke-virtual {v0, p5}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    :cond_0
    invoke-virtual {p0}, Ltn/z;->e()Z

    move-result p1

    if-eqz p1, :cond_2

    if-nez p5, :cond_1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "locally-initiated streams shouldn\'t have headers yet"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_0
    invoke-virtual {p0}, Ltn/z;->e()Z

    move-result p0

    if-nez p0, :cond_4

    if-eqz p5, :cond_3

    goto :goto_1

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "remotely-initiated streams should have headers"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    :goto_1
    return-void

    :cond_5
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "connection == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final a()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Ltn/z;->g:Ltn/y;

    iget-boolean v1, v0, Ltn/y;->k:Z

    if-nez v1, :cond_1

    iget-boolean v0, v0, Ltn/y;->j:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Ltn/z;->h:Ltn/x;

    iget-boolean v1, v0, Ltn/x;->i:Z

    if-nez v1, :cond_0

    iget-boolean v0, v0, Ltn/x;->h:Z

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Ltn/z;->f()Z

    move-result v1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    sget-object v0, Ltn/b;->m:Ltn/b;

    invoke-virtual {p0, v0}, Ltn/z;->c(Ltn/b;)V

    goto :goto_1

    :cond_2
    if-nez v1, :cond_3

    iget-object v0, p0, Ltn/z;->d:Ltn/u;

    iget p0, p0, Ltn/z;->c:I

    invoke-virtual {v0, p0}, Ltn/u;->a0(I)Ltn/z;

    :cond_3
    :goto_1
    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final b()V
    .locals 2

    iget-object v0, p0, Ltn/z;->h:Ltn/x;

    iget-boolean v1, v0, Ltn/x;->h:Z

    if-nez v1, :cond_2

    iget-boolean v0, v0, Ltn/x;->i:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Ltn/z;->k:Ltn/b;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ltn/d0;

    iget-object p0, p0, Ltn/z;->k:Ltn/b;

    invoke-direct {v0, p0}, Ltn/d0;-><init>(Ltn/b;)V

    throw v0

    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "stream finished"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string v0, "stream closed"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final c(Ltn/b;)V
    .locals 1

    invoke-virtual {p0, p1}, Ltn/z;->d(Ltn/b;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Ltn/z;->d:Ltn/u;

    iget-object v0, v0, Ltn/u;->w:Ltn/a0;

    iget p0, p0, Ltn/z;->c:I

    invoke-virtual {v0, p0, p1}, Ltn/a0;->c0(ILtn/b;)V

    return-void
.end method

.method public final d(Ltn/b;)Z
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Ltn/z;->k:Ltn/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    monitor-exit p0

    return v1

    :cond_0
    iget-object v0, p0, Ltn/z;->g:Ltn/y;

    iget-boolean v0, v0, Ltn/y;->k:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Ltn/z;->h:Ltn/x;

    iget-boolean v0, v0, Ltn/x;->i:Z

    if-eqz v0, :cond_1

    monitor-exit p0

    return v1

    :cond_1
    iput-object p1, p0, Ltn/z;->k:Ltn/b;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, p0, Ltn/z;->d:Ltn/u;

    iget p0, p0, Ltn/z;->c:I

    invoke-virtual {p1, p0}, Ltn/u;->a0(I)Ltn/z;

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final e()Z
    .locals 3

    iget v0, p0, Ltn/z;->c:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iget-object p0, p0, Ltn/z;->d:Ltn/u;

    iget-boolean p0, p0, Ltn/u;->e:Z

    if-ne p0, v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    return v1
.end method

.method public final declared-synchronized f()Z
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Ltn/z;->k:Ltn/b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    monitor-exit p0

    return v1

    :cond_0
    :try_start_1
    iget-object v0, p0, Ltn/z;->g:Ltn/y;

    iget-boolean v2, v0, Ltn/y;->k:Z

    if-nez v2, :cond_1

    iget-boolean v0, v0, Ltn/y;->j:Z

    if-eqz v0, :cond_3

    :cond_1
    iget-object v0, p0, Ltn/z;->h:Ltn/x;

    iget-boolean v2, v0, Ltn/x;->i:Z

    if-nez v2, :cond_2

    iget-boolean v0, v0, Ltn/x;->h:Z

    if-eqz v0, :cond_3

    :cond_2
    iget-boolean v0, p0, Ltn/z;->f:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_3

    monitor-exit p0

    return v1

    :cond_3
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final g()V
    .locals 0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    new-instance p0, Ljava/io/InterruptedIOException;

    invoke-direct {p0}, Ljava/io/InterruptedIOException;-><init>()V

    throw p0
.end method
