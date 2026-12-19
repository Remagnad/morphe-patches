.class public final Lf7/i;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final e:Lj7/a;

.field public static final f:Landroid/content/Intent;

.field public static volatile g:Lf7/i;


# instance fields
.field public final a:Lf7/g;

.field public volatile b:Landroid/support/v4/media/n;

.field public final c:Landroid/content/Context;

.field public final d:Ljava/util/concurrent/atomic/AtomicReference;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lj7/a;

    const-string v1, "SetupCompatServiceProvider"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lj7/a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lf7/i;->e:Lj7/a;

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.google.android.setupwizard"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.google.android.setupcompat.SetupCompatService.BIND"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    sput-object v0, Lf7/i;->f:Landroid/content/Intent;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lf7/g;

    invoke-direct {v0, p0}, Lf7/g;-><init>(Lf7/i;)V

    iput-object v0, p0, Lf7/i;->a:Lf7/g;

    new-instance v0, Landroid/support/v4/media/n;

    sget-object v1, Lf7/h;->e:Lf7/h;

    invoke-direct {v0, v1}, Landroid/support/v4/media/n;-><init>(Lf7/h;)V

    iput-object v0, p0, Lf7/i;->b:Landroid/support/v4/media/n;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lf7/i;->d:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lf7/i;->c:Landroid/content/Context;

    return-void
.end method

.method public static a(Landroid/content/Context;JLjava/util/concurrent/TimeUnit;)Le7/c;
    .locals 2

    const-string v0, "Context object cannot be null."

    if-eqz p0, :cond_4

    sget-object v0, Lf7/i;->g:Lf7/i;

    if-nez v0, :cond_1

    const-class v1, Lf7/i;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lf7/i;->g:Lf7/i;

    if-nez v0, :cond_0

    new-instance v0, Lf7/i;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Lf7/i;-><init>(Landroid/content/Context;)V

    sput-object v0, Lf7/i;->g:Lf7/i;

    sget-object p0, Lf7/i;->g:Lf7/i;

    invoke-virtual {p0}, Lf7/i;->b()V

    :cond_0
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq p0, v1, :cond_2

    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    if-eqz p0, :cond_3

    monitor-enter v0

    :try_start_1
    iget-object p0, v0, Lf7/i;->b:Landroid/support/v4/media/n;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit v0

    iget-object v1, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v1, Lf7/h;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Unknown state = "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast p0, Lf7/h;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-virtual {v0}, Lf7/i;->b()V

    invoke-virtual {v0, p1, p2, p3}, Lf7/i;->d(JLjava/util/concurrent/TimeUnit;)Le7/c;

    move-result-object p0

    goto :goto_2

    :pswitch_1
    iget-object p0, p0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast p0, Le7/c;

    goto :goto_2

    :pswitch_2
    invoke-virtual {v0, p1, p2, p3}, Lf7/i;->d(JLjava/util/concurrent/TimeUnit;)Le7/c;

    move-result-object p0

    goto :goto_2

    :pswitch_3
    sget-object p0, Lf7/i;->e:Lj7/a;

    const-string p1, "NOT_STARTED state only possible before instance is created."

    invoke-virtual {p0, p1}, Lj7/a;->c(Ljava/lang/String;)V

    :pswitch_4
    const/4 p0, 0x0

    :goto_2
    return-object p0

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "getService blocks and should not be called from the main thread."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    new-instance p0, Ljava/lang/NullPointerException;

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_4
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_4
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public final declared-synchronized b()V
    .locals 5

    const-string v0, "Unable to bind to compat service. "

    monitor-enter p0

    :try_start_0
    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v1, p0, Lf7/i;->b:Landroid/support/v4/media/n;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    monitor-exit p0

    iget-object v1, v1, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Lf7/h;

    sget-object v3, Lf7/h;->j:Lf7/h;

    if-ne v2, v3, :cond_0

    sget-object v0, Lf7/i;->e:Lj7/a;

    const-string v1, "Refusing to rebind since current state is already connected"

    invoke-virtual {v0, v1}, Lj7/a;->a(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_3
    check-cast v1, Lf7/h;

    sget-object v2, Lf7/h;->e:Lf7/h;

    if-eq v1, v2, :cond_1

    sget-object v1, Lf7/i;->e:Lj7/a;

    const-string v2, "Unbinding existing service connection."

    invoke-virtual {v1, v2}, Lj7/a;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lf7/i;->c:Landroid/content/Context;

    iget-object v2, p0, Lf7/i;->a:Lf7/g;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_1
    :try_start_4
    iget-object v1, p0, Lf7/i;->c:Landroid/content/Context;

    sget-object v2, Lf7/i;->f:Landroid/content/Intent;

    iget-object v3, p0, Lf7/i;->a:Lf7/g;

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0
    :try_end_4
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_5
    sget-object v2, Lf7/i;->e:Lj7/a;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v2, Lj7/a;->e:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "SetupLibrary"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    iget-object v0, p0, Lf7/i;->b:Landroid/support/v4/media/n;

    iget-object v0, v0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v0, Lf7/h;

    sget-object v1, Lf7/h;->j:Lf7/h;

    if-eq v0, v1, :cond_3

    new-instance v0, Landroid/support/v4/media/n;

    sget-object v1, Lf7/h;->i:Lf7/h;

    invoke-direct {v0, v1}, Landroid/support/v4/media/n;-><init>(Lf7/h;)V

    invoke-virtual {p0, v0}, Lf7/i;->c(Landroid/support/v4/media/n;)V

    sget-object v0, Lf7/i;->e:Lj7/a;

    const-string v1, "Context#bindService went through, now waiting for service connection"

    invoke-virtual {v0, v1}, Lj7/a;->a(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    new-instance v0, Landroid/support/v4/media/n;

    sget-object v1, Lf7/h;->h:Lf7/h;

    invoke-direct {v0, v1}, Landroid/support/v4/media/n;-><init>(Lf7/h;)V

    invoke-virtual {p0, v0}, Lf7/i;->c(Landroid/support/v4/media/n;)V

    sget-object v0, Lf7/i;->e:Lj7/a;

    const-string v1, "Context#bindService did not succeed."

    iget-object v0, v0, Lj7/a;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "SetupLibrary"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :cond_3
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_6
    monitor-exit p0

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :goto_2
    monitor-exit p0

    throw v0
.end method

.method public final c(Landroid/support/v4/media/n;)V
    .locals 4

    sget-object v0, Lf7/i;->e:Lj7/a;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lf7/i;->b:Landroid/support/v4/media/n;

    iget-object v2, v2, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v2, Lf7/h;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p1, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v2, Lf7/h;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const-string v2, "State changed: %s -> %s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lj7/a;->a(Ljava/lang/String;)V

    iput-object p1, p0, Lf7/i;->b:Landroid/support/v4/media/n;

    iget-object p0, p0, Lf7/i;->d:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/concurrent/CountDownLatch;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_0
    return-void
.end method

.method public final d(JLjava/util/concurrent/TimeUnit;)Le7/c;
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lf7/i;->b:Landroid/support/v4/media/n;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit p0

    iget-object v1, v0, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast v1, Lf7/h;

    sget-object v2, Lf7/h;->j:Lf7/h;

    if-ne v1, v2, :cond_0

    iget-object p0, v0, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast p0, Le7/c;

    return-object p0

    :cond_0
    iget-object v0, p0, Lf7/i;->d:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    const-string v0, "Waiting for service to get connected"

    sget-object v3, Lf7/i;->e:Lj7/a;

    invoke-virtual {v3, v0}, Lj7/a;->a(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2, p3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    monitor-enter p0

    :try_start_1
    iget-object p1, p0, Lf7/i;->b:Landroid/support/v4/media/n;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    new-array p0, v2, [Ljava/lang/Object;

    iget-object p2, p1, Landroid/support/v4/media/n;->h:Ljava/lang/Object;

    check-cast p2, Lf7/h;

    aput-object p2, p0, v1

    const-string p2, "Finished waiting for service to get connected. Current state = %s"

    invoke-static {p2, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Lj7/a;->a(Ljava/lang/String;)V

    iget-object p0, p1, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast p0, Le7/c;

    return-object p0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    :cond_2
    invoke-virtual {p0}, Lf7/i;->b()V

    new-instance p0, Ljava/util/concurrent/TimeoutException;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v0, v1

    aput-object p3, v0, v2

    const-string p1, "Failed to acquire connection after [%s %s]"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method
