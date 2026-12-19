.class public final Landroid/support/v4/media/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroid/support/v4/media/k;->a:I

    iput-object p2, p0, Landroid/support/v4/media/k;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Z
    .locals 0

    iget-object p0, p0, Landroid/support/v4/media/k;->b:Ljava/lang/Object;

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 8

    const/4 v0, 0x0

    iget v1, p0, Landroid/support/v4/media/k;->a:I

    iget-object p0, p0, Landroid/support/v4/media/k;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_5

    :pswitch_0
    move-object p1, p0

    check-cast p1, Lvb/h;

    const/4 v1, 0x1

    iput-boolean v1, p1, Lvb/h;->k:Z

    iget-object v2, p1, Lvb/h;->o:Landroid/view/View;

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    if-nez v2, :cond_0

    const-string p0, "onServiceConnected : unbind service because window token is null"

    invoke-static {p1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Lvb/h;->j()V

    goto/16 :goto_3

    :cond_0
    sget v3, Lig/b;->e:I

    const-string v3, "com.samsung.android.app.spage.service.IPageOverlay"

    if-nez p2, :cond_1

    move-object v4, v0

    goto :goto_0

    :cond_1
    invoke-interface {p2, v3}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v4

    if-eqz v4, :cond_2

    instance-of v5, v4, Lig/c;

    if-eqz v5, :cond_2

    check-cast v4, Lig/c;

    goto :goto_0

    :cond_2
    new-instance v4, Lig/a;

    invoke-direct {v4, p2}, Lig/a;-><init>(Landroid/os/IBinder;)V

    :goto_0
    iput-object v4, p1, Lvb/h;->j:Lig/c;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v4, "onServiceConnected windowToken : "

    invoke-direct {p2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p2, 0x0

    :try_start_0
    move-object v4, p0

    check-cast v4, Lvb/h;

    iget-object v4, v4, Lvb/h;->j:Lig/c;

    if-eqz v4, :cond_3

    new-instance v5, Lvb/f;

    move-object v6, p0

    check-cast v6, Lvb/h;

    iget-object v6, v6, Lvb/h;->p:Lvb/g;

    move-object v7, p0

    check-cast v7, Lvb/h;

    iget-object v7, v7, Lvb/h;->q:Lvb/g;

    invoke-direct {v5, v6, v7}, Lvb/f;-><init>(Lvb/g;Lvb/g;)V

    check-cast v4, Lig/a;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v6

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v7
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v6, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    invoke-virtual {v6, v5}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    iget-object v2, v4, Lig/a;->e:Landroid/os/IBinder;

    invoke-interface {v2, v1, v6, v7, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    invoke-virtual {v7}, Landroid/os/Parcel;->readException()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v7}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    goto :goto_1

    :catchall_0
    move-exception p0

    invoke-virtual {v7}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    throw p0

    :cond_3
    :goto_1
    move-object v2, p0

    check-cast v2, Lvb/h;

    iget-object v2, v2, Lvb/h;->j:Lig/c;

    if-eqz v2, :cond_4

    check-cast p0, Lvb/h;

    iget-object p0, p0, Lvb/h;->e:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    check-cast v2, Lig/a;

    invoke-virtual {v2, p0}, Lig/a;->Y(Landroid/content/res/Configuration;)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    iput-object v0, p1, Lvb/h;->j:Lig/c;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onServiceConnected exception : "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_4
    :goto_2
    iget-boolean p0, p1, Lvb/h;->n:Z

    if-eqz p0, :cond_5

    iput-boolean p2, p1, Lvb/h;->n:Z

    invoke-virtual {p1, v1}, Lvb/h;->i(I)V

    :cond_5
    :goto_3
    return-void

    :cond_6
    const-string p0, "contentView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :pswitch_1
    const-string v0, "name"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "service"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lf3/x;

    sget p1, Lf3/y;->h:I

    const-string p1, "androidx.room.IMultiInstanceInvalidationService"

    invoke-interface {p2, p1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object p1

    if-eqz p1, :cond_7

    instance-of v0, p1, Lf3/q;

    if-eqz v0, :cond_7

    check-cast p1, Lf3/q;

    goto :goto_4

    :cond_7
    new-instance p1, Lf3/p;

    invoke-direct {p1, p2}, Lf3/p;-><init>(Landroid/os/IBinder;)V

    :goto_4
    iput-object p1, p0, Lf3/x;->g:Lf3/q;

    iget-object p1, p0, Lf3/x;->c:Ljava/util/concurrent/Executor;

    iget-object p0, p0, Lf3/x;->k:Lf3/v;

    invoke-interface {p1, p0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :pswitch_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw v0

    :goto_5
    check-cast p0, Lli/b;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MultiWindowLauncher: onServiceConnected - "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p1, Landroid/os/Messenger;

    invoke-direct {p1, p2}, Landroid/os/Messenger;-><init>(Landroid/os/IBinder;)V

    iput-object p1, p0, Lli/b;->i:Landroid/os/Messenger;

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 3

    iget v0, p0, Landroid/support/v4/media/k;->a:I

    const/4 v1, 0x0

    iget-object p0, p0, Landroid/support/v4/media/k;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lvb/h;

    iput-object v1, p0, Lvb/h;->j:Lig/c;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lvb/h;->k:Z

    iget-object p1, p0, Lvb/h;->r:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    iget-object p1, p0, Lvb/h;->o:Landroid/view/View;

    if-eqz p1, :cond_0

    new-instance v0, Lvb/e;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lvb/e;-><init>(Lvb/h;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    const-string p1, "onServiceDisconnected"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :pswitch_1
    const-string v0, "name"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lf3/x;

    iget-object p1, p0, Lf3/x;->c:Ljava/util/concurrent/Executor;

    iget-object v0, p0, Lf3/x;->l:Lf3/v;

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    iput-object v1, p0, Lf3/x;->g:Lf3/q;

    return-void

    :pswitch_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    invoke-static {p0}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    throw v1

    :goto_0
    check-cast p0, Lli/b;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "MultiWindowLauncher: onServiceDisconnected - "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object v1, p0, Lli/b;->i:Landroid/os/Messenger;

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
