.class public final Landroid/support/v4/media/c;
.super Landroid/media/browse/MediaBrowser$ConnectionCallback;
.source "SourceFile"


# instance fields
.field public final synthetic a:Landroid/support/v4/media/d;


# direct methods
.method public constructor <init>(Landroid/support/v4/media/d;)V
    .locals 0

    iput-object p1, p0, Landroid/support/v4/media/c;->a:Landroid/support/v4/media/d;

    invoke-direct {p0}, Landroid/media/browse/MediaBrowser$ConnectionCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onConnected()V
    .locals 9

    iget-object p0, p0, Landroid/support/v4/media/c;->a:Landroid/support/v4/media/d;

    iget-object v0, p0, Landroid/support/v4/media/d;->b:Landroid/support/v4/media/f;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    const-string v2, "MediaBrowserCompat"

    iget-object v3, v0, Landroid/support/v4/media/f;->b:Landroid/media/browse/MediaBrowser;

    :try_start_0
    invoke-virtual {v3}, Landroid/media/browse/MediaBrowser;->getExtras()Landroid/os/Bundle;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1

    if-nez v4, :cond_0

    goto/16 :goto_2

    :cond_0
    const-string v5, "extra_service_version"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    iput v5, v0, Landroid/support/v4/media/f;->f:I

    const-string v5, "extra_messenger"

    invoke-static {v4, v5}, Ln0/k;->a(Landroid/os/Bundle;Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v5

    if-eqz v5, :cond_1

    new-instance v6, Landroid/support/v4/media/n;

    iget-object v7, v0, Landroid/support/v4/media/f;->c:Landroid/os/Bundle;

    invoke-direct {v6, v5, v7}, Landroid/support/v4/media/n;-><init>(Landroid/os/IBinder;Landroid/os/Bundle;)V

    iput-object v6, v0, Landroid/support/v4/media/f;->g:Landroid/support/v4/media/n;

    new-instance v5, Landroid/os/Messenger;

    iget-object v6, v0, Landroid/support/v4/media/f;->d:Landroid/support/v4/media/b;

    invoke-direct {v5, v6}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iput-object v5, v0, Landroid/support/v4/media/f;->h:Landroid/os/Messenger;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Ljava/lang/ref/WeakReference;

    invoke-direct {v7, v5}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v7, v6, Landroid/support/v4/media/b;->b:Ljava/lang/ref/WeakReference;

    :try_start_1
    iget-object v5, v0, Landroid/support/v4/media/f;->g:Landroid/support/v4/media/n;

    iget-object v6, v0, Landroid/support/v4/media/f;->a:Landroid/content/Context;

    iget-object v0, v0, Landroid/support/v4/media/f;->h:Landroid/os/Messenger;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Landroid/os/Bundle;

    invoke-direct {v7}, Landroid/os/Bundle;-><init>()V

    const-string v8, "data_package_name"

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v8, v6}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "data_calling_pid"

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v8

    invoke-virtual {v7, v6, v8}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget-object v6, v5, Landroid/support/v4/media/n;->i:Ljava/lang/Object;

    check-cast v6, Landroid/os/Bundle;

    const-string v8, "data_root_hints"

    invoke-virtual {v7, v8, v6}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const/4 v6, 0x6

    invoke-virtual {v5, v6, v7, v0}, Landroid/support/v4/media/n;->s(ILandroid/os/Bundle;Landroid/os/Messenger;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "Remote error registering client messenger."

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    const-string v0, "extra_session_binder"

    invoke-static {v4, v0}, Ln0/k;->a(Landroid/os/Bundle;Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    sget v2, Landroid/support/v4/media/session/b;->e:I

    if-nez v0, :cond_2

    move-object v2, v1

    goto :goto_1

    :cond_2
    const-string v2, "android.support.v4.media.session.IMediaSession"

    invoke-interface {v0, v2}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v2

    if-eqz v2, :cond_3

    instance-of v4, v2, Landroid/support/v4/media/session/c;

    if-eqz v4, :cond_3

    check-cast v2, Landroid/support/v4/media/session/c;

    goto :goto_1

    :cond_3
    new-instance v2, Landroid/support/v4/media/session/a;

    invoke-direct {v2, v0}, Landroid/support/v4/media/session/a;-><init>(Landroid/os/IBinder;)V

    :goto_1
    if-eqz v2, :cond_4

    invoke-virtual {v3}, Landroid/media/browse/MediaBrowser;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    if-eqz v0, :cond_4

    new-instance v2, Landroid/support/v4/media/session/MediaSessionCompat$Token;

    invoke-direct {v2, v0}, Landroid/support/v4/media/session/MediaSessionCompat$Token;-><init>(Landroid/os/Parcelable;)V

    goto :goto_2

    :catch_1
    move-exception v0

    const-string v3, "Unexpected IllegalStateException"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_4
    :goto_2
    check-cast p0, Lf9/b2;

    iget-object v0, p0, Lf9/b2;->g:Landroid/support/v4/media/r;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/support/v4/media/r;->a()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onConnected() called "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lf9/b2;->d:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lf9/b2;->g:Landroid/support/v4/media/r;

    if-eqz v0, :cond_7

    iget-object v0, v0, Landroid/support/v4/media/r;->a:Landroid/support/v4/media/h;

    iget-object v1, v0, Landroid/support/v4/media/f;->b:Landroid/media/browse/MediaBrowser;

    invoke-virtual {v1}, Landroid/media/browse/MediaBrowser;->getRoot()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lf9/a2;

    invoke-direct {v2, p0}, Lf9/a2;-><init>(Lf9/b2;)V

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_6

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/media/h;->b(Ljava/lang/String;Lf9/a2;)V

    goto :goto_3

    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "parentId is empty"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    :goto_3
    return-void
.end method

.method public final onConnectionFailed()V
    .locals 1

    iget-object p0, p0, Landroid/support/v4/media/c;->a:Landroid/support/v4/media/d;

    iget-object v0, p0, Landroid/support/v4/media/d;->b:Landroid/support/v4/media/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final onConnectionSuspended()V
    .locals 2

    iget-object p0, p0, Landroid/support/v4/media/c;->a:Landroid/support/v4/media/d;

    iget-object p0, p0, Landroid/support/v4/media/d;->b:Landroid/support/v4/media/f;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Landroid/support/v4/media/f;->g:Landroid/support/v4/media/n;

    iput-object v0, p0, Landroid/support/v4/media/f;->h:Landroid/os/Messenger;

    iget-object p0, p0, Landroid/support/v4/media/f;->d:Landroid/support/v4/media/b;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Landroid/support/v4/media/b;->b:Ljava/lang/ref/WeakReference;

    :cond_0
    return-void
.end method
