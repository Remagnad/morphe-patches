.class public abstract Lf3/d0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public volatile a:Lk3/b;

.field public b:Ljava/util/concurrent/Executor;

.field public c:Lf/s0;

.field public d:Lk3/f;

.field public final e:Lf3/u;

.field public f:Z

.field public g:Ljava/util/List;

.field public final h:Ljava/util/LinkedHashMap;

.field public final i:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

.field public final j:Ljava/lang/ThreadLocal;

.field public final k:Ljava/util/Map;

.field public final l:Ljava/util/LinkedHashMap;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Lf3/d0;->e()Lf3/u;

    move-result-object v0

    iput-object v0, p0, Lf3/d0;->e:Lf3/u;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lf3/d0;->h:Ljava/util/LinkedHashMap;

    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object v0, p0, Lf3/d0;->i:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    iput-object v0, p0, Lf3/d0;->j:Ljava/lang/ThreadLocal;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    const-string v1, "synchronizedMap(mutableMapOf())"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lf3/d0;->k:Ljava/util/Map;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lf3/d0;->l:Ljava/util/LinkedHashMap;

    return-void
.end method

.method public static q(Ljava/lang/Class;Lk3/f;)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    :cond_0
    instance-of v0, p1, Lf3/l;

    if-eqz v0, :cond_1

    check-cast p1, Lf3/l;

    invoke-interface {p1}, Lf3/l;->getDelegate()Lk3/f;

    move-result-object p1

    invoke-static {p0, p1}, Lf3/d0;->q(Ljava/lang/Class;Lk3/f;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-boolean p0, p0, Lf3/d0;->f:Z

    if-eqz p0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    const/4 v1, 0x1

    if-ne p0, v0, :cond_1

    move p0, v1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    xor-int/2addr p0, v1

    if-eqz p0, :cond_2

    return-void

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot access database on the main thread since it may potentially lock the UI for a long period of time."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final b()V
    .locals 1

    invoke-virtual {p0}, Lf3/d0;->k()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lf3/d0;->j:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    if-eqz p0, :cond_2

    return-void

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot access database on a different coroutine context inherited from a suspending transaction."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final c()V
    .locals 1

    invoke-virtual {p0}, Lf3/d0;->a()V

    invoke-virtual {p0}, Lf3/d0;->a()V

    invoke-virtual {p0}, Lf3/d0;->h()Lk3/f;

    move-result-object v0

    invoke-interface {v0}, Lk3/f;->getWritableDatabase()Lk3/b;

    move-result-object v0

    iget-object p0, p0, Lf3/d0;->e:Lf3/u;

    invoke-virtual {p0, v0}, Lf3/u;->f(Lk3/b;)V

    invoke-interface {v0}, Lk3/b;->Q()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-interface {v0}, Lk3/b;->z()V

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Lk3/b;->d()V

    :goto_0
    return-void
.end method

.method public final d()V
    .locals 2

    invoke-virtual {p0}, Lf3/d0;->n()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lf3/d0;->i:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    move-result-object v0

    const-string v1, "readWriteLock.writeLock()"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    :try_start_0
    iget-object v1, p0, Lf3/d0;->e:Lf3/u;

    invoke-virtual {v1}, Lf3/u;->e()V

    invoke-virtual {p0}, Lf3/d0;->h()Lk3/f;

    move-result-object p0

    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw p0

    :cond_0
    :goto_0
    return-void
.end method

.method public abstract e()Lf3/u;
.end method

.method public abstract f(Lf3/k;)Lk3/f;
.end method

.method public g(Ljava/util/LinkedHashMap;)Ljava/util/List;
    .locals 0

    const-string p0, "autoMigrationSpecs"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Lnm/o;->e:Lnm/o;

    return-object p0
.end method

.method public final h()Lk3/f;
    .locals 0

    iget-object p0, p0, Lf3/d0;->d:Lk3/f;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "internalOpenHelper"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public i()Ljava/util/Set;
    .locals 0

    sget-object p0, Lnm/q;->e:Lnm/q;

    return-object p0
.end method

.method public j()Ljava/util/Map;
    .locals 0

    sget-object p0, Lnm/p;->e:Lnm/p;

    return-object p0
.end method

.method public final k()Z
    .locals 0

    invoke-virtual {p0}, Lf3/d0;->h()Lk3/f;

    move-result-object p0

    invoke-interface {p0}, Lk3/f;->getWritableDatabase()Lk3/b;

    move-result-object p0

    invoke-interface {p0}, Lk3/b;->O()Z

    move-result p0

    return p0
.end method

.method public final l()V
    .locals 3

    invoke-virtual {p0}, Lf3/d0;->h()Lk3/f;

    move-result-object v0

    invoke-interface {v0}, Lk3/f;->getWritableDatabase()Lk3/b;

    move-result-object v0

    invoke-interface {v0}, Lk3/b;->H()V

    invoke-virtual {p0}, Lf3/d0;->k()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lf3/d0;->e:Lf3/u;

    iget-object v0, p0, Lf3/u;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lf3/u;->a:Lf3/d0;

    iget-object v0, v0, Lf3/d0;->b:Ljava/util/concurrent/Executor;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lf3/u;->n:Landroidx/activity/e;

    invoke-interface {v0, p0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    const-string p0, "internalQueryExecutor"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method public final m(Lk3/b;)V
    .locals 2

    const-string v0, "db"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lf3/d0;->e:Lf3/u;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lf3/u;->m:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lf3/u;->g:Z

    if-eqz v1, :cond_0

    const-string p0, "ROOM"

    const-string p1, "Invalidation tracker is initialized twice :/."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    goto :goto_0

    :cond_0
    :try_start_1
    const-string v1, "PRAGMA temp_store = MEMORY;"

    invoke-interface {p1, v1}, Lk3/b;->h(Ljava/lang/String;)V

    const-string v1, "PRAGMA recursive_triggers=\'ON\';"

    invoke-interface {p1, v1}, Lk3/b;->h(Ljava/lang/String;)V

    const-string v1, "CREATE TEMP TABLE room_table_modification_log (table_id INTEGER PRIMARY KEY, invalidated INTEGER NOT NULL DEFAULT 0)"

    invoke-interface {p1, v1}, Lk3/b;->h(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lf3/u;->f(Lk3/b;)V

    const-string v1, "UPDATE room_table_modification_log SET invalidated = 0 WHERE invalidated = 1"

    invoke-interface {p1, v1}, Lk3/b;->m(Ljava/lang/String;)Lk3/j;

    move-result-object p1

    iput-object p1, p0, Lf3/u;->h:Lk3/j;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lf3/u;->g:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    :goto_0
    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public final n()Z
    .locals 1

    iget-object p0, p0, Lf3/d0;->a:Lk3/b;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lk3/b;->isOpen()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final o(Lk3/h;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    .locals 1

    const-string v0, "query"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lf3/d0;->a()V

    invoke-virtual {p0}, Lf3/d0;->b()V

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Lf3/d0;->h()Lk3/f;

    move-result-object p0

    invoke-interface {p0}, Lk3/f;->getWritableDatabase()Lk3/b;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lk3/b;->u(Lk3/h;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lf3/d0;->h()Lk3/f;

    move-result-object p0

    invoke-interface {p0}, Lk3/f;->getWritableDatabase()Lk3/b;

    move-result-object p0

    invoke-interface {p0, p1}, Lk3/b;->v(Lk3/h;)Landroid/database/Cursor;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public final p()V
    .locals 0

    invoke-virtual {p0}, Lf3/d0;->h()Lk3/f;

    move-result-object p0

    invoke-interface {p0}, Lk3/f;->getWritableDatabase()Lk3/b;

    move-result-object p0

    invoke-interface {p0}, Lk3/b;->y()V

    return-void
.end method
