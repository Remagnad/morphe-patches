.class public final Lsn/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lxn/u;


# instance fields
.field public final e:Lxn/j;

.field public h:Z

.field public final synthetic i:Lsn/g;


# direct methods
.method public constructor <init>(Lsn/g;)V
    .locals 1

    iput-object p1, p0, Lsn/b;->i:Lsn/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lxn/j;

    iget-object p1, p1, Lsn/g;->d:Lxn/g;

    invoke-interface {p1}, Lxn/u;->a()Lxn/x;

    move-result-object p1

    invoke-direct {v0, p1}, Lxn/j;-><init>(Lxn/x;)V

    iput-object v0, p0, Lsn/b;->e:Lxn/j;

    return-void
.end method


# virtual methods
.method public final R(Lxn/f;J)V
    .locals 2

    iget-boolean v0, p0, Lsn/b;->h:Z

    if-nez v0, :cond_1

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lsn/b;->i:Lsn/g;

    iget-object v0, p0, Lsn/g;->d:Lxn/g;

    invoke-interface {v0, p2, p3}, Lxn/g;->I(J)Lxn/g;

    iget-object p0, p0, Lsn/g;->d:Lxn/g;

    const-string v0, "\r\n"

    invoke-interface {p0, v0}, Lxn/g;->D(Ljava/lang/String;)Lxn/g;

    invoke-interface {p0, p1, p2, p3}, Lxn/u;->R(Lxn/f;J)V

    invoke-interface {p0, v0}, Lxn/g;->D(Ljava/lang/String;)Lxn/g;

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "closed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final a()Lxn/x;
    .locals 0

    iget-object p0, p0, Lsn/b;->e:Lxn/j;

    return-object p0
.end method

.method public final declared-synchronized close()V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lsn/b;->h:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    :try_start_1
    iput-boolean v0, p0, Lsn/b;->h:Z

    iget-object v0, p0, Lsn/b;->i:Lsn/g;

    iget-object v0, v0, Lsn/g;->d:Lxn/g;

    const-string v1, "0\r\n\r\n"

    invoke-interface {v0, v1}, Lxn/g;->D(Ljava/lang/String;)Lxn/g;

    iget-object v0, p0, Lsn/b;->i:Lsn/g;

    iget-object v1, p0, Lsn/b;->e:Lxn/j;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v1, Lxn/j;->e:Lxn/x;

    sget-object v2, Lxn/x;->d:Lxn/w;

    iput-object v2, v1, Lxn/j;->e:Lxn/x;

    invoke-virtual {v0}, Lxn/x;->a()Lxn/x;

    invoke-virtual {v0}, Lxn/x;->b()Lxn/x;

    iget-object v0, p0, Lsn/b;->i:Lsn/g;

    const/4 v1, 0x3

    iput v1, v0, Lsn/g;->e:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized flush()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lsn/b;->h:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object v0, p0, Lsn/b;->i:Lsn/g;

    iget-object v0, v0, Lsn/g;->d:Lxn/g;

    invoke-interface {v0}, Lxn/g;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
