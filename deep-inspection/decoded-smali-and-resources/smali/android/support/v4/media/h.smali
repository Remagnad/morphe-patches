.class public final Landroid/support/v4/media/h;
.super Landroid/support/v4/media/g;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/ComponentName;Lf9/b2;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroid/support/v4/media/g;-><init>(Landroid/content/Context;Landroid/content/ComponentName;Lf9/b2;)V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/String;Lf9/a2;)V
    .locals 4

    iget-object v0, p0, Landroid/support/v4/media/f;->g:Landroid/support/v4/media/n;

    iget-object v1, p0, Landroid/support/v4/media/f;->b:Landroid/media/browse/MediaBrowser;

    iget-object v2, p2, Lf9/a2;->a:Landroid/support/v4/media/q;

    if-eqz v0, :cond_3

    iget v0, p0, Landroid/support/v4/media/f;->f:I

    const/4 v3, 0x2

    if-ge v0, v3, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Landroid/support/v4/media/f;->e:Landroidx/collection/b;

    invoke-virtual {v0, p1}, Landroidx/collection/k;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/support/v4/media/o;

    if-nez v3, :cond_1

    new-instance v3, Landroid/support/v4/media/o;

    invoke-direct {v3}, Landroid/support/v4/media/o;-><init>()V

    invoke-virtual {v0, p1, v3}, Landroidx/collection/k;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p2, Lf9/a2;->c:Ljava/lang/ref/WeakReference;

    const/4 v0, 0x0

    invoke-virtual {v3, v0, p2}, Landroid/support/v4/media/o;->a(Landroid/os/Bundle;Lf9/a2;)V

    iget-object v3, p0, Landroid/support/v4/media/f;->g:Landroid/support/v4/media/n;

    if-nez v3, :cond_2

    invoke-virtual {v1, p1, v2}, Landroid/media/browse/MediaBrowser;->subscribe(Ljava/lang/String;Landroid/media/browse/MediaBrowser$SubscriptionCallback;)V

    goto :goto_1

    :cond_2
    :try_start_0
    iget-object p2, p2, Lf9/a2;->b:Landroid/os/Binder;

    iget-object p0, p0, Landroid/support/v4/media/f;->h:Landroid/os/Messenger;

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "data_media_item_id"

    invoke-virtual {v1, v2, p1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "data_callback_token"

    invoke-static {v1, v2, p2}, Ln0/k;->b(Landroid/os/Bundle;Ljava/lang/String;Landroid/os/IBinder;)V

    const-string p2, "data_options"

    invoke-virtual {v1, p2, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const/4 p2, 0x3

    invoke-virtual {v3, p2, v1, p0}, Landroid/support/v4/media/n;->s(ILandroid/os/Bundle;Landroid/os/Messenger;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string p0, "Remote error subscribing media item: "

    const-string p2, "MediaBrowserCompat"

    invoke-static {p0, p1, p2}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    :goto_0
    invoke-virtual {v1, p1, v2}, Landroid/media/browse/MediaBrowser;->subscribe(Ljava/lang/String;Landroid/media/browse/MediaBrowser$SubscriptionCallback;)V

    :goto_1
    return-void
.end method

.method public final c(Ljava/lang/String;)V
    .locals 4

    iget-object v0, p0, Landroid/support/v4/media/f;->g:Landroid/support/v4/media/n;

    iget-object v1, p0, Landroid/support/v4/media/f;->b:Landroid/media/browse/MediaBrowser;

    if-eqz v0, :cond_3

    iget v0, p0, Landroid/support/v4/media/f;->f:I

    const/4 v2, 0x2

    if-ge v0, v2, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Landroid/support/v4/media/f;->e:Landroidx/collection/b;

    invoke-virtual {v0, p1}, Landroidx/collection/k;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/support/v4/media/o;

    if-nez v2, :cond_1

    goto :goto_2

    :cond_1
    iget-object v3, p0, Landroid/support/v4/media/f;->g:Landroid/support/v4/media/n;

    if-nez v3, :cond_2

    invoke-virtual {v1, p1}, Landroid/media/browse/MediaBrowser;->unsubscribe(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    :try_start_0
    iget-object p0, p0, Landroid/support/v4/media/f;->h:Landroid/os/Messenger;

    const/4 v1, 0x0

    invoke-virtual {v3, p1, v1, p0}, Landroid/support/v4/media/n;->r(Ljava/lang/String;Landroid/os/Binder;Landroid/os/Messenger;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "removeSubscription failed with RemoteException parentId="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "MediaBrowserCompat"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    iget-object p0, v2, Landroid/support/v4/media/o;->a:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    invoke-virtual {v0, p1}, Landroidx/collection/k;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_3
    :goto_1
    invoke-virtual {v1, p1}, Landroid/media/browse/MediaBrowser;->unsubscribe(Ljava/lang/String;)V

    :goto_2
    return-void
.end method
