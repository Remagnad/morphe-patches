.class public final Lvh/b;
.super Landroidx/lifecycle/LiveData;
.source "SourceFile"

# interfaces
.implements Lvh/g;


# static fields
.field public static final synthetic e:I


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroid/net/Uri;

.field public final c:Ln0/f;

.field public final d:Ljava/util/concurrent/Executor;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/net/Uri;Ljava/util/concurrent/Executor;)V
    .locals 0

    invoke-direct {p0}, Landroidx/lifecycle/LiveData;-><init>()V

    iput-object p1, p0, Lvh/b;->a:Landroid/content/Context;

    iput-object p2, p0, Lvh/b;->b:Landroid/net/Uri;

    new-instance p1, Ln0/f;

    const/16 p2, 0xa

    invoke-direct {p1, p2, p0}, Ln0/f;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lvh/b;->c:Ln0/f;

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p3

    :goto_0
    iput-object p3, p0, Lvh/b;->d:Ljava/util/concurrent/Executor;

    return-void
.end method


# virtual methods
.method public final onActive()V
    .locals 5

    invoke-super {p0}, Landroidx/lifecycle/LiveData;->onActive()V

    iget-object v0, p0, Lvh/b;->b:Landroid/net/Uri;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lvh/b;->a:Landroid/content/Context;

    sget-object v1, Landroid/support/v4/media/n;->j:Landroid/support/v4/media/n;

    if-nez v1, :cond_0

    new-instance v1, Landroid/support/v4/media/n;

    invoke-direct {v1, v0}, Landroid/support/v4/media/n;-><init>(Landroid/content/Context;)V

    sput-object v1, Landroid/support/v4/media/n;->j:Landroid/support/v4/media/n;

    :cond_0
    sget-object v0, Landroid/support/v4/media/n;->j:Landroid/support/v4/media/n;

    iget-object v1, p0, Lvh/b;->b:Landroid/net/Uri;

    iget-object v2, p0, Lvh/b;->d:Ljava/util/concurrent/Executor;

    iget-object v3, p0, Lvh/b;->c:Ln0/f;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Lvh/e;

    invoke-direct {v4, v0, v1, v2, v3}, Lvh/e;-><init>(Landroid/support/v4/media/n;Landroid/net/Uri;Ljava/util/concurrent/Executor;Ln0/f;)V

    new-instance v2, Lx0/d;

    invoke-direct {v2, v1, v3}, Lx0/d;-><init>(Landroid/os/Parcelable;Ljava/lang/Object;)V

    iget-object v1, v0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v1, Landroid/util/ArrayMap;

    monitor-enter v1

    :try_start_0
    iget-object v3, v0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v3, Landroid/util/ArrayMap;

    invoke-virtual {v3, v2, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lvh/e;

    if-eqz v2, :cond_1

    iget-object v3, v2, Lvh/e;->e:Landroid/support/v4/media/n;

    iget-object v3, v3, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object v2, v2, Lvh/e;->d:Lvh/d;

    invoke-virtual {v3, v2}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_1
    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startListening: uri="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v4, Lvh/e;->a:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "CommandListerImpl"

    invoke-static {v3, v1}, Ltm/a;->R(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, v4, Lvh/e;->d:Lvh/d;

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    iget-object v0, p0, Lvh/b;->d:Ljava/util/concurrent/Executor;

    new-instance v1, Lvh/a;

    invoke-direct {v1, p0, v3}, Lvh/a;-><init>(Lvh/b;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_2

    :goto_1
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_2
    :goto_2
    return-void
.end method

.method public final onInactive()V
    .locals 5

    invoke-super {p0}, Landroidx/lifecycle/LiveData;->onInactive()V

    iget-object v0, p0, Lvh/b;->b:Landroid/net/Uri;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lvh/b;->a:Landroid/content/Context;

    sget-object v1, Landroid/support/v4/media/n;->j:Landroid/support/v4/media/n;

    if-nez v1, :cond_0

    new-instance v1, Landroid/support/v4/media/n;

    invoke-direct {v1, v0}, Landroid/support/v4/media/n;-><init>(Landroid/content/Context;)V

    sput-object v1, Landroid/support/v4/media/n;->j:Landroid/support/v4/media/n;

    :cond_0
    sget-object v0, Landroid/support/v4/media/n;->j:Landroid/support/v4/media/n;

    iget-object v1, p0, Lvh/b;->b:Landroid/net/Uri;

    iget-object v2, p0, Lvh/b;->c:Ln0/f;

    iget-object v3, v0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v3, Landroid/util/ArrayMap;

    monitor-enter v3

    :try_start_0
    iget-object v0, v0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v0, Landroid/util/ArrayMap;

    new-instance v4, Lx0/d;

    invoke-direct {v4, v1, v2}, Lx0/d;-><init>(Landroid/os/Parcelable;Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvh/e;

    if-eqz v0, :cond_1

    iget-object v1, v0, Lvh/e;->e:Landroid/support/v4/media/n;

    iget-object v1, v1, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v0, v0, Lvh/e;->d:Lvh/d;

    invoke-virtual {v1, v0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    :cond_1
    monitor-exit v3

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_2
    :goto_0
    const-string v0, "CommandLiveDataImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onInactive: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lvh/b;->b:Landroid/net/Uri;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Ltm/a;->R(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
