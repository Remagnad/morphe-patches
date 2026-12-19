.class public final Ll/a;
.super Lg/b;
.source "SourceFile"


# static fields
.field public static volatile b:Ll/a;

.field public static final c:Lf/t0;


# instance fields
.field public final a:Ll/c;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lf/t0;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lf/t0;-><init>(I)V

    sput-object v0, Ll/a;->c:Lf/t0;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lg/b;-><init>(Lg/a;)V

    new-instance v0, Ll/c;

    invoke-direct {v0}, Ll/c;-><init>()V

    iput-object v0, p0, Ll/a;->a:Ll/c;

    return-void
.end method

.method public static r()Ll/a;
    .locals 2

    sget-object v0, Ll/a;->b:Ll/a;

    if-eqz v0, :cond_0

    sget-object v0, Ll/a;->b:Ll/a;

    return-object v0

    :cond_0
    const-class v0, Ll/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Ll/a;->b:Ll/a;

    if-nez v1, :cond_1

    new-instance v1, Ll/a;

    invoke-direct {v1}, Ll/a;-><init>()V

    sput-object v1, Ll/a;->b:Ll/a;

    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v0, Ll/a;->b:Ll/a;

    return-object v0

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method


# virtual methods
.method public final q(Ljava/lang/Runnable;)V
    .locals 0

    iget-object p0, p0, Ll/a;->a:Ll/c;

    invoke-virtual {p0, p1}, Ll/c;->q(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final s()Z
    .locals 1

    iget-object p0, p0, Ll/a;->a:Ll/c;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final t(Ljava/lang/Runnable;)V
    .locals 2

    iget-object p0, p0, Ll/a;->a:Ll/c;

    iget-object v0, p0, Ll/c;->c:Landroid/os/Handler;

    if-nez v0, :cond_1

    iget-object v0, p0, Ll/c;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Ll/c;->c:Landroid/os/Handler;

    if-nez v1, :cond_0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v1}, Landroid/os/Handler;->createAsync(Landroid/os/Looper;)Landroid/os/Handler;

    move-result-object v1

    iput-object v1, p0, Ll/c;->c:Landroid/os/Handler;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    iget-object p0, p0, Ll/c;->c:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
