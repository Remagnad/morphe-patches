.class public final Ltn/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lxn/v;


# instance fields
.field public final e:Lxn/f;

.field public final h:Lxn/f;

.field public final i:J

.field public j:Z

.field public k:Z

.field public final synthetic l:Ltn/z;


# direct methods
.method public constructor <init>(Ltn/z;J)V
    .locals 0

    iput-object p1, p0, Ltn/y;->l:Ltn/z;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Lxn/f;

    invoke-direct {p1}, Lxn/f;-><init>()V

    iput-object p1, p0, Ltn/y;->e:Lxn/f;

    new-instance p1, Lxn/f;

    invoke-direct {p1}, Lxn/f;-><init>()V

    iput-object p1, p0, Ltn/y;->h:Lxn/f;

    iput-wide p2, p0, Ltn/y;->i:J

    return-void
.end method


# virtual methods
.method public final C(Lxn/f;J)J
    .locals 12

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_8

    :goto_0
    iget-object v2, p0, Ltn/y;->l:Ltn/z;

    monitor-enter v2

    :try_start_0
    iget-object v3, p0, Ltn/y;->l:Ltn/z;

    iget-object v3, v3, Ltn/z;->i:Lnn/v;

    invoke-virtual {v3}, Lxn/d;->i()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v3, p0, Ltn/y;->l:Ltn/z;

    iget-object v4, v3, Ltn/z;->k:Ltn/b;

    if-eqz v4, :cond_0

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    :goto_1
    iget-boolean v5, p0, Ltn/y;->j:Z

    if-nez v5, :cond_7

    iget-object v3, v3, Ltn/z;->e:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, p0, Ltn/y;->l:Ltn/z;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_1
    iget-object v3, p0, Ltn/y;->h:Lxn/f;

    iget-wide v5, v3, Lxn/f;->h:J

    cmp-long v7, v5, v0

    const-wide/16 v8, -0x1

    if-lez v7, :cond_2

    invoke-static {p2, p3, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    invoke-virtual {v3, p1, p2, p3}, Lxn/f;->C(Lxn/f;J)J

    move-result-wide p1

    iget-object p3, p0, Ltn/y;->l:Ltn/z;

    iget-wide v5, p3, Ltn/z;->a:J

    add-long/2addr v5, p1

    iput-wide v5, p3, Ltn/z;->a:J

    if-nez v4, :cond_4

    iget-object p3, p3, Ltn/z;->d:Ltn/u;

    iget-object p3, p3, Ltn/u;->t:Lf/o;

    invoke-virtual {p3}, Lf/o;->c()I

    move-result p3

    div-int/lit8 p3, p3, 0x2

    int-to-long v10, p3

    cmp-long p3, v5, v10

    if-ltz p3, :cond_4

    iget-object p3, p0, Ltn/y;->l:Ltn/z;

    iget-object v3, p3, Ltn/z;->d:Ltn/u;

    iget v5, p3, Ltn/z;->c:I

    iget-wide v6, p3, Ltn/z;->a:J

    invoke-virtual {v3, v5, v6, v7}, Ltn/u;->f0(IJ)V

    iget-object p3, p0, Ltn/y;->l:Ltn/z;

    iput-wide v0, p3, Ltn/z;->a:J

    goto :goto_2

    :cond_2
    iget-boolean v3, p0, Ltn/y;->k:Z

    if-nez v3, :cond_3

    if-nez v4, :cond_3

    iget-object v3, p0, Ltn/y;->l:Ltn/z;

    invoke-virtual {v3}, Ltn/z;->g()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-object v3, p0, Ltn/y;->l:Ltn/z;

    iget-object v3, v3, Ltn/z;->i:Lnn/v;

    invoke-virtual {v3}, Lnn/v;->o()V

    monitor-exit v2

    goto :goto_0

    :cond_3
    move-wide p1, v8

    :cond_4
    :goto_2
    iget-object p3, p0, Ltn/y;->l:Ltn/z;

    iget-object p3, p3, Ltn/z;->i:Lnn/v;

    invoke-virtual {p3}, Lnn/v;->o()V

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    cmp-long p3, p1, v8

    if-eqz p3, :cond_5

    iget-object p0, p0, Ltn/y;->l:Ltn/z;

    iget-object p0, p0, Ltn/z;->d:Ltn/u;

    invoke-virtual {p0, p1, p2}, Ltn/u;->c0(J)V

    return-wide p1

    :cond_5
    if-nez v4, :cond_6

    return-wide v8

    :cond_6
    new-instance p0, Ltn/d0;

    invoke-direct {p0, v4}, Ltn/d0;-><init>(Ltn/b;)V

    throw p0

    :cond_7
    :try_start_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "stream closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception p1

    :try_start_4
    iget-object p0, p0, Ltn/y;->l:Ltn/z;

    iget-object p0, p0, Ltn/z;->i:Lnn/v;

    invoke-virtual {p0}, Lnn/v;->o()V

    throw p1

    :catchall_1
    move-exception p0

    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p0

    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "byteCount < 0: "

    invoke-static {p1, p2, p3}, Li4/e;->h(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final a()Lxn/x;
    .locals 0

    iget-object p0, p0, Ltn/y;->l:Ltn/z;

    iget-object p0, p0, Ltn/z;->i:Lnn/v;

    return-object p0
.end method

.method public final close()V
    .locals 4

    iget-object v0, p0, Ltn/y;->l:Ltn/z;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_0
    iput-boolean v1, p0, Ltn/y;->j:Z

    iget-object v1, p0, Ltn/y;->h:Lxn/f;

    iget-wide v2, v1, Lxn/f;->h:J

    invoke-virtual {v1}, Lxn/f;->N()V

    iget-object v1, p0, Ltn/y;->l:Ltn/z;

    iget-object v1, v1, Ltn/z;->e:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Ltn/y;->l:Ltn/z;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_0
    iget-object v1, p0, Ltn/y;->l:Ltn/z;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v0, 0x0

    cmp-long v0, v2, v0

    if-lez v0, :cond_1

    iget-object v0, p0, Ltn/y;->l:Ltn/z;

    iget-object v0, v0, Ltn/z;->d:Ltn/u;

    invoke-virtual {v0, v2, v3}, Ltn/u;->c0(J)V

    :cond_1
    iget-object p0, p0, Ltn/y;->l:Ltn/z;

    invoke-virtual {p0}, Ltn/z;->a()V

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
