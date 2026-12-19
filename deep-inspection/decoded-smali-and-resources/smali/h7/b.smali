.class public final Lh7/b;
.super Landroid/database/ContentObserver;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public final onChange(Z)V
    .locals 0

    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    const-class p0, Lh7/c;

    monitor-enter p0

    const/4 p1, 0x0

    :try_start_0
    sput-object p1, Lh7/c;->g:Lh7/c;

    sput-object p1, Lh7/c;->c:Landroid/os/Bundle;

    sput-object p1, Lh7/c;->d:Landroid/os/Bundle;

    sput-object p1, Lh7/c;->e:Landroid/os/Bundle;

    sput-object p1, Lh7/c;->f:Landroid/os/Bundle;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
