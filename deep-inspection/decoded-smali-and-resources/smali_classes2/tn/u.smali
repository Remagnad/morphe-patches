.class public final Ltn/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field public static final z:Ljava/util/concurrent/ThreadPoolExecutor;


# instance fields
.field public final e:Z

.field public final h:Ltn/p;

.field public final i:Ljava/util/LinkedHashMap;

.field public final j:Ljava/lang/String;

.field public k:I

.field public l:I

.field public m:Z

.field public final n:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field public final o:Ljava/util/concurrent/ThreadPoolExecutor;

.field public final p:Lqh/a;

.field public q:Z

.field public r:J

.field public s:J

.field public final t:Lf/o;

.field public final u:Lf/o;

.field public final v:Ljava/net/Socket;

.field public final w:Ltn/a0;

.field public final x:Ltn/r;

.field public final y:Ljava/util/LinkedHashSet;


# direct methods
.method public static constructor <clinit>()V
    .locals 10

    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v1, 0x0

    const v2, 0x7fffffff

    const-wide/16 v3, 0x3c

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/SynchronousQueue;

    invoke-direct {v6}, Ljava/util/concurrent/SynchronousQueue;-><init>()V

    sget-object v0, Lon/c;->a:[B

    new-instance v7, Lon/b;

    const-string v0, "OkHttp Http2Connection"

    const/4 v9, 0x1

    invoke-direct {v7, v0, v9}, Lon/b;-><init>(Ljava/lang/String;Z)V

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v8, Ltn/u;->z:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method

.method public constructor <init>(Ltn/n;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, v0, Ltn/u;->i:Ljava/util/LinkedHashMap;

    const-wide/16 v2, 0x0

    iput-wide v2, v0, Ltn/u;->r:J

    new-instance v2, Lf/o;

    invoke-direct {v2}, Lf/o;-><init>()V

    iput-object v2, v0, Ltn/u;->t:Lf/o;

    new-instance v3, Lf/o;

    invoke-direct {v3}, Lf/o;-><init>()V

    iput-object v3, v0, Ltn/u;->u:Lf/o;

    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v4, v0, Ltn/u;->y:Ljava/util/LinkedHashSet;

    sget-object v4, Ltn/c0;->g:Lqh/a;

    iput-object v4, v0, Ltn/u;->p:Lqh/a;

    const/4 v4, 0x1

    iput-boolean v4, v0, Ltn/u;->e:Z

    iget-object v5, v1, Ltn/n;->e:Ltn/p;

    iput-object v5, v0, Ltn/u;->h:Ltn/p;

    const/4 v5, 0x3

    iput v5, v0, Ltn/u;->l:I

    const/high16 v5, 0x1000000

    const/4 v6, 0x7

    invoke-virtual {v2, v6, v5}, Lf/o;->f(II)V

    iget-object v2, v1, Ltn/n;->b:Ljava/lang/String;

    iput-object v2, v0, Ltn/u;->j:Ljava/lang/String;

    new-instance v7, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    new-array v5, v4, [Ljava/lang/Object;

    const/4 v14, 0x0

    aput-object v2, v5, v14

    const-string v8, "OkHttp %s Writer"

    invoke-static {v8, v5}, Lon/c;->k(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    new-instance v8, Lon/b;

    invoke-direct {v8, v5, v14}, Lon/b;-><init>(Ljava/lang/String;Z)V

    invoke-direct {v7, v4, v8}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(ILjava/util/concurrent/ThreadFactory;)V

    iput-object v7, v0, Ltn/u;->n:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    iget v5, v1, Ltn/n;->f:I

    if-eqz v5, :cond_0

    new-instance v8, Ltn/q;

    invoke-direct {v8, v0, v14, v14, v14}, Ltn/q;-><init>(Ltn/u;ZII)V

    iget v5, v1, Ltn/n;->f:I

    int-to-long v11, v5

    sget-object v13, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    move-wide v9, v11

    invoke-virtual/range {v7 .. v13}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    :cond_0
    new-instance v5, Ljava/util/concurrent/ThreadPoolExecutor;

    const/16 v16, 0x0

    const/16 v17, 0x1

    const-wide/16 v18, 0x3c

    sget-object v20, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v21, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct/range {v21 .. v21}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-array v7, v4, [Ljava/lang/Object;

    aput-object v2, v7, v14

    const-string v2, "OkHttp %s Push Observer"

    invoke-static {v2, v7}, Lon/c;->k(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v7, Lon/b;

    invoke-direct {v7, v2, v4}, Lon/b;-><init>(Ljava/lang/String;Z)V

    move-object v15, v5

    move-object/from16 v22, v7

    invoke-direct/range {v15 .. v22}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v5, v0, Ltn/u;->o:Ljava/util/concurrent/ThreadPoolExecutor;

    const v2, 0xffff

    invoke-virtual {v3, v6, v2}, Lf/o;->f(II)V

    const/4 v2, 0x5

    const/16 v5, 0x4000

    invoke-virtual {v3, v2, v5}, Lf/o;->f(II)V

    invoke-virtual {v3}, Lf/o;->c()I

    move-result v2

    int-to-long v2, v2

    iput-wide v2, v0, Ltn/u;->s:J

    iget-object v2, v1, Ltn/n;->a:Ljava/net/Socket;

    iput-object v2, v0, Ltn/u;->v:Ljava/net/Socket;

    new-instance v2, Ltn/a0;

    iget-object v3, v1, Ltn/n;->d:Lxn/g;

    invoke-direct {v2, v3, v4}, Ltn/a0;-><init>(Lxn/g;Z)V

    iput-object v2, v0, Ltn/u;->w:Ltn/a0;

    new-instance v2, Ltn/r;

    new-instance v3, Ltn/w;

    iget-object v1, v1, Ltn/n;->c:Lxn/h;

    invoke-direct {v3, v1, v4}, Ltn/w;-><init>(Lxn/h;Z)V

    invoke-direct {v2, v0, v3}, Ltn/r;-><init>(Ltn/u;Ltn/w;)V

    iput-object v2, v0, Ltn/u;->x:Ltn/r;

    return-void
.end method


# virtual methods
.method public final N(Ltn/b;Ltn/b;)V
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1}, Ltn/u;->b0(Ltn/b;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-object p1, v0

    goto :goto_0

    :catch_0
    move-exception p1

    :goto_0
    monitor-enter p0

    :try_start_1
    iget-object v1, p0, Ltn/u;->i:Ljava/util/LinkedHashMap;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v0, p0, Ltn/u;->i:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    iget-object v1, p0, Ltn/u;->i:Ljava/util/LinkedHashMap;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    new-array v1, v1, [Ltn/z;

    invoke-interface {v0, v1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ltn/z;

    iget-object v1, p0, Ltn/u;->i:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    :cond_0
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_2

    array-length v1, v0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    :try_start_2
    invoke-virtual {v3, p2}, Ltn/z;->c(Ltn/b;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception v3

    if-eqz p1, :cond_1

    move-object p1, v3

    :cond_1
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    :try_start_3
    iget-object p2, p0, Ltn/u;->w:Ltn/a0;

    invoke-virtual {p2}, Ltn/a0;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_3

    :catch_2
    move-exception p2

    if-nez p1, :cond_3

    move-object p1, p2

    :cond_3
    :goto_3
    :try_start_4
    iget-object p2, p0, Ltn/u;->v:Ljava/net/Socket;

    invoke-virtual {p2}, Ljava/net/Socket;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_4

    :catch_3
    move-exception p1

    :goto_4
    iget-object p2, p0, Ltn/u;->n:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    invoke-virtual {p2}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->shutdown()V

    iget-object p0, p0, Ltn/u;->o:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    if-nez p1, :cond_4

    return-void

    :cond_4
    throw p1

    :catchall_0
    move-exception p1

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p1
.end method

.method public final U()V
    .locals 1

    :try_start_0
    sget-object v0, Ltn/b;->i:Ltn/b;

    invoke-virtual {p0, v0, v0}, Ltn/u;->N(Ltn/b;Ltn/b;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public final declared-synchronized Y(I)Ltn/z;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Ltn/u;->i:Ljava/util/LinkedHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ltn/z;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized Z(Lon/a;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-boolean v0, p0, Ltn/u;->m:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    monitor-exit p0

    if-nez v0, :cond_0

    iget-object v0, p0, Ltn/u;->o:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit p0

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_1
    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized a0(I)Ltn/z;
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Ltn/u;->i:Ljava/util/LinkedHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ltn/z;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final b0(Ltn/b;)V
    .locals 3

    iget-object v0, p0, Ltn/u;->w:Ltn/a0;

    monitor-enter v0

    :try_start_0
    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-boolean v1, p0, Ltn/u;->m:Z

    if-eqz v1, :cond_0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :cond_0
    const/4 v1, 0x1

    :try_start_3
    iput-boolean v1, p0, Ltn/u;->m:Z

    iget v1, p0, Ltn/u;->k:I

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    iget-object p0, p0, Ltn/u;->w:Ltn/a0;

    sget-object v2, Lon/c;->a:[B

    invoke-virtual {p0, v1, p1, v2}, Ltn/a0;->Z(ILtn/b;[B)V

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    return-void

    :catchall_0
    move-exception p1

    :try_start_5
    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw p1

    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw p0
.end method

.method public final declared-synchronized c0(J)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Ltn/u;->r:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Ltn/u;->r:J

    iget-object p1, p0, Ltn/u;->t:Lf/o;

    invoke-virtual {p1}, Lf/o;->c()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-long p1, p1

    cmp-long p1, v0, p1

    if-ltz p1, :cond_0

    iget-wide p1, p0, Ltn/u;->r:J

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2}, Ltn/u;->f0(IJ)V

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Ltn/u;->r:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final close()V
    .locals 2

    sget-object v0, Ltn/b;->h:Ltn/b;

    sget-object v1, Ltn/b;->m:Ltn/b;

    invoke-virtual {p0, v0, v1}, Ltn/u;->N(Ltn/b;Ltn/b;)V

    return-void
.end method

.method public final d0(IZLxn/f;J)V
    .locals 8

    const-wide/16 v0, 0x0

    cmp-long v2, p4, v0

    const/4 v3, 0x0

    if-nez v2, :cond_0

    iget-object p0, p0, Ltn/u;->w:Ltn/a0;

    invoke-virtual {p0, p2, p1, p3, v3}, Ltn/a0;->U(ZILxn/f;I)V

    return-void

    :cond_0
    :goto_0
    cmp-long v2, p4, v0

    if-lez v2, :cond_4

    monitor-enter p0

    :goto_1
    :try_start_0
    iget-wide v4, p0, Ltn/u;->s:J

    cmp-long v2, v4, v0

    if-gtz v2, :cond_2

    iget-object v2, p0, Ltn/u;->i:Ljava/util/LinkedHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->wait()V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "stream closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    :try_start_1
    invoke-static {p4, p5, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v2, v4

    iget-object v4, p0, Ltn/u;->w:Ltn/a0;

    iget v4, v4, Ltn/a0;->j:I

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget-wide v4, p0, Ltn/u;->s:J

    int-to-long v6, v2

    sub-long/2addr v4, v6

    iput-wide v4, p0, Ltn/u;->s:J

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    sub-long/2addr p4, v6

    iget-object v4, p0, Ltn/u;->w:Ltn/a0;

    if-eqz p2, :cond_3

    cmp-long v5, p4, v0

    if-nez v5, :cond_3

    const/4 v5, 0x1

    goto :goto_2

    :cond_3
    move v5, v3

    :goto_2
    invoke-virtual {v4, v5, p1, p3, v2}, Ltn/a0;->U(ZILxn/f;I)V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_3

    :catch_0
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    new-instance p1, Ljava/io/InterruptedIOException;

    invoke-direct {p1}, Ljava/io/InterruptedIOException;-><init>()V

    throw p1

    :goto_3
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :cond_4
    return-void
.end method

.method public final e0(ILtn/b;)V
    .locals 9

    :try_start_0
    iget-object v0, p0, Ltn/u;->n:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    new-instance v8, Ltn/j;

    const-string v3, "OkHttp %s stream %d"

    const/4 v1, 0x2

    new-array v4, v1, [Ljava/lang/Object;

    iget-object v1, p0, Ltn/u;->j:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v4, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v4, v2

    const/4 v7, 0x0

    move-object v1, v8

    move-object v2, p0

    move v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v7}, Ltn/j;-><init>(Ltn/u;Ljava/lang/String;[Ljava/lang/Object;ILjava/lang/Object;I)V

    invoke-virtual {v0, v8}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public final f0(IJ)V
    .locals 8

    :try_start_0
    iget-object v0, p0, Ltn/u;->n:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    new-instance v7, Ltn/k;

    const/4 v1, 0x2

    new-array v3, v1, [Ljava/lang/Object;

    iget-object v1, p0, Ltn/u;->j:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v3, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v3, v2

    move-object v1, v7

    move-object v2, p0

    move v4, p1

    move-wide v5, p2

    invoke-direct/range {v1 .. v6}, Ltn/k;-><init>(Ltn/u;[Ljava/lang/Object;IJ)V

    invoke-virtual {v0, v7}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public final flush()V
    .locals 2

    iget-object p0, p0, Ltn/u;->w:Ltn/a0;

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Ltn/a0;->k:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Ltn/a0;->e:Lxn/g;

    invoke-interface {v0}, Lxn/g;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
