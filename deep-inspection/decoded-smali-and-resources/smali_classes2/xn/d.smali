.class public Lxn/d;
.super Lxn/x;
.source "SourceFile"


# static fields
.field public static final h:J

.field public static final i:J

.field public static j:Lxn/d;


# instance fields
.field public e:Z

.field public f:Lxn/d;

.field public g:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x3c

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lxn/d;->h:J

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, v0, v1}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v0

    sput-wide v0, Lxn/d;->i:J

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lxn/x;-><init>()V

    return-void
.end method

.method public static h()Lxn/d;
    .locals 9

    sget-object v0, Lxn/d;->j:Lxn/d;

    iget-object v0, v0, Lxn/d;->f:Lxn/d;

    const-class v1, Lxn/d;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    sget-wide v5, Lxn/d;->h:J

    invoke-virtual {v1, v5, v6}, Ljava/lang/Object;->wait(J)V

    sget-object v0, Lxn/d;->j:Lxn/d;

    iget-object v0, v0, Lxn/d;->f:Lxn/d;

    if-nez v0, :cond_0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, v3

    sget-wide v3, Lxn/d;->i:J

    cmp-long v0, v0, v3

    if-ltz v0, :cond_0

    sget-object v2, Lxn/d;->j:Lxn/d;

    :cond_0
    return-object v2

    :cond_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    iget-wide v5, v0, Lxn/d;->g:J

    sub-long/2addr v5, v3

    const-wide/16 v3, 0x0

    cmp-long v3, v5, v3

    if-lez v3, :cond_2

    const-wide/32 v3, 0xf4240

    div-long v7, v5, v3

    mul-long/2addr v3, v7

    sub-long/2addr v5, v3

    long-to-int v0, v5

    invoke-virtual {v1, v7, v8, v0}, Ljava/lang/Object;->wait(JI)V

    return-object v2

    :cond_2
    sget-object v1, Lxn/d;->j:Lxn/d;

    iget-object v3, v0, Lxn/d;->f:Lxn/d;

    iput-object v3, v1, Lxn/d;->f:Lxn/d;

    iput-object v2, v0, Lxn/d;->f:Lxn/d;

    return-object v0
.end method


# virtual methods
.method public final i()V
    .locals 9

    iget-boolean v0, p0, Lxn/d;->e:Z

    if-nez v0, :cond_8

    iget-wide v0, p0, Lxn/x;->c:J

    iget-boolean v2, p0, Lxn/x;->a:Z

    const-wide/16 v3, 0x0

    cmp-long v3, v0, v3

    if-nez v3, :cond_0

    if-nez v2, :cond_0

    return-void

    :cond_0
    const/4 v4, 0x1

    iput-boolean v4, p0, Lxn/d;->e:Z

    const-class v4, Lxn/d;

    monitor-enter v4

    :try_start_0
    sget-object v5, Lxn/d;->j:Lxn/d;

    if-nez v5, :cond_1

    new-instance v5, Lxn/d;

    invoke-direct {v5}, Lxn/d;-><init>()V

    sput-object v5, Lxn/d;->j:Lxn/d;

    new-instance v5, Lxn/c;

    invoke-direct {v5}, Lxn/c;-><init>()V

    invoke-virtual {v5}, Ljava/lang/Thread;->start()V

    :cond_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    if-eqz v3, :cond_2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Lxn/x;->c()J

    move-result-wide v2

    sub-long/2addr v2, v5

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    add-long/2addr v0, v5

    iput-wide v0, p0, Lxn/d;->g:J

    goto :goto_0

    :cond_2
    if-eqz v3, :cond_3

    add-long/2addr v0, v5

    iput-wide v0, p0, Lxn/d;->g:J

    goto :goto_0

    :cond_3
    if-eqz v2, :cond_7

    invoke-virtual {p0}, Lxn/x;->c()J

    move-result-wide v0

    iput-wide v0, p0, Lxn/d;->g:J

    :goto_0
    iget-wide v0, p0, Lxn/d;->g:J

    sub-long/2addr v0, v5

    sget-object v2, Lxn/d;->j:Lxn/d;

    :goto_1
    iget-object v3, v2, Lxn/d;->f:Lxn/d;

    if-eqz v3, :cond_5

    iget-wide v7, v3, Lxn/d;->g:J

    sub-long/2addr v7, v5

    cmp-long v7, v0, v7

    if-gez v7, :cond_4

    goto :goto_2

    :cond_4
    move-object v2, v3

    goto :goto_1

    :cond_5
    :goto_2
    iput-object v3, p0, Lxn/d;->f:Lxn/d;

    iput-object p0, v2, Lxn/d;->f:Lxn/d;

    sget-object p0, Lxn/d;->j:Lxn/d;

    if-ne v2, p0, :cond_6

    const-class p0, Lxn/d;

    invoke-virtual {p0}, Ljava/lang/Object;->notify()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_6
    monitor-exit v4

    return-void

    :cond_7
    :try_start_1
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v4

    throw p0

    :cond_8
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Unbalanced enter/exit"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final j(Ljava/io/IOException;)Ljava/io/IOException;
    .locals 1

    invoke-virtual {p0}, Lxn/d;->l()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    :cond_0
    invoke-virtual {p0, p1}, Lxn/d;->m(Ljava/io/IOException;)Ljava/io/InterruptedIOException;

    move-result-object p0

    return-object p0
.end method

.method public final k(Z)V
    .locals 1

    invoke-virtual {p0}, Lxn/d;->l()Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lxn/d;->m(Ljava/io/IOException;)Ljava/io/InterruptedIOException;

    move-result-object p0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method public final l()Z
    .locals 4

    iget-boolean v0, p0, Lxn/d;->e:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iput-boolean v1, p0, Lxn/d;->e:Z

    const-class v0, Lxn/d;

    monitor-enter v0

    :try_start_0
    sget-object v2, Lxn/d;->j:Lxn/d;

    :goto_0
    if-eqz v2, :cond_2

    iget-object v3, v2, Lxn/d;->f:Lxn/d;

    if-ne v3, p0, :cond_1

    iget-object v3, p0, Lxn/d;->f:Lxn/d;

    iput-object v3, v2, Lxn/d;->f:Lxn/d;

    const/4 v2, 0x0

    iput-object v2, p0, Lxn/d;->f:Lxn/d;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    goto :goto_1

    :cond_1
    move-object v2, v3

    goto :goto_0

    :cond_2
    monitor-exit v0

    const/4 v1, 0x1

    :goto_1
    return v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public m(Ljava/io/IOException;)Ljava/io/InterruptedIOException;
    .locals 1

    new-instance p0, Ljava/io/InterruptedIOException;

    const-string v0, "timeout"

    invoke-direct {p0, v0}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    :cond_0
    return-object p0
.end method

.method public n()V
    .locals 0

    return-void
.end method
