.class public final Ld0/f;
.super Lg/b;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lg/b;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final a(Ld0/h;Ld0/d;)Z
    .locals 1

    sget-object p0, Ld0/d;->b:Ld0/d;

    monitor-enter p1

    :try_start_0
    iget-object v0, p1, Ld0/h;->h:Ld0/d;

    if-ne v0, p2, :cond_0

    iput-object p0, p1, Ld0/h;->h:Ld0/d;

    monitor-exit p1

    const/4 p0, 0x1

    return p0

    :cond_0
    monitor-exit p1

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public final b(Ld0/h;Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    monitor-enter p1

    :try_start_0
    iget-object p0, p1, Ld0/h;->e:Ljava/lang/Object;

    if-ne p0, p2, :cond_0

    iput-object p3, p1, Ld0/h;->e:Ljava/lang/Object;

    monitor-exit p1

    const/4 p0, 0x1

    return p0

    :cond_0
    monitor-exit p1

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public final c(Ld0/h;Ld0/g;Ld0/g;)Z
    .locals 0

    monitor-enter p1

    :try_start_0
    iget-object p0, p1, Ld0/h;->i:Ld0/g;

    if-ne p0, p2, :cond_0

    iput-object p3, p1, Ld0/h;->i:Ld0/g;

    monitor-exit p1

    const/4 p0, 0x1

    return p0

    :cond_0
    monitor-exit p1

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public final o(Ld0/g;Ld0/g;)V
    .locals 0

    iput-object p2, p1, Ld0/g;->b:Ld0/g;

    return-void
.end method

.method public final p(Ld0/g;Ljava/lang/Thread;)V
    .locals 0

    iput-object p2, p1, Ld0/g;->a:Ljava/lang/Thread;

    return-void
.end method
