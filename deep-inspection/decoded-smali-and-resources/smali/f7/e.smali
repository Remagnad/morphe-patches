.class public final synthetic Lf7/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lf7/f;

.field public final synthetic i:Ljava/lang/String;

.field public final synthetic j:Landroid/os/Bundle;


# direct methods
.method public synthetic constructor <init>(Lf7/f;Ljava/lang/String;Landroid/os/Bundle;I)V
    .locals 0

    iput p4, p0, Lf7/e;->e:I

    iput-object p1, p0, Lf7/e;->h:Lf7/f;

    iput-object p2, p0, Lf7/e;->i:Ljava/lang/String;

    iput-object p3, p0, Lf7/e;->j:Landroid/os/Bundle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    const/4 v0, 0x0

    const-string v1, "com.google.android.setupcompat.ISetupCompatService"

    iget v2, p0, Lf7/e;->e:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    iget-object v5, p0, Lf7/e;->h:Lf7/f;

    iget-object v6, p0, Lf7/e;->j:Landroid/os/Bundle;

    iget-object p0, p0, Lf7/e;->i:Ljava/lang/String;

    packed-switch v2, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lf7/f;->d:Lj7/a;

    :try_start_0
    iget-object v7, v5, Lf7/f;->a:Landroid/content/Context;

    iget-wide v8, v5, Lf7/f;->c:J

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v7, v8, v9, v5}, Lf7/i;->a(Landroid/content/Context;JLjava/util/concurrent/TimeUnit;)Le7/c;

    move-result-object v5

    if-eqz v5, :cond_2

    check-cast v5, Le7/a;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v7
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v7, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v7, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    if-eqz v6, :cond_0

    invoke-virtual {v7, v4}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v6, v7, v3}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_0

    :cond_0
    invoke-virtual {v7, v3}, Landroid/os/Parcel;->writeInt(I)V

    :goto_0
    iget-object v1, v5, Le7/a;->e:Landroid/os/IBinder;

    invoke-interface {v1, v4, v7, v0, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    if-nez v0, :cond_1

    sget v0, Le7/b;->e:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    :try_start_2
    invoke-virtual {v7}, Landroid/os/Parcel;->recycle()V

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-virtual {v7}, Landroid/os/Parcel;->recycle()V

    throw v0

    :cond_2
    const-string v0, "BindBack failed since service reference is null. Are the permissions valid?"

    invoke-virtual {v2, v0}, Lj7/a;->c(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    new-array v1, v4, [Ljava/lang/Object;

    aput-object p0, v1, v3

    const-string p0, "Exception occurred while %s trying bind back to SetupWizard."

    invoke-static {p0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0, v0}, Lj7/a;->b(Ljava/lang/String;Ljava/lang/Exception;)V

    :goto_1
    return-void

    :goto_2
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lf7/f;->d:Lj7/a;

    :try_start_3
    iget-object v7, v5, Lf7/f;->a:Landroid/content/Context;

    iget-wide v8, v5, Lf7/f;->c:J

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v7, v8, v9, v5}, Lf7/i;->a(Landroid/content/Context;JLjava/util/concurrent/TimeUnit;)Le7/c;

    move-result-object v5

    if-eqz v5, :cond_5

    check-cast v5, Le7/a;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v7
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_3 .. :try_end_3} :catch_1

    :try_start_4
    invoke-virtual {v7, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    if-eqz v6, :cond_3

    invoke-virtual {v7, v4}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v6, v7, v3}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_3

    :cond_3
    invoke-virtual {v7, v3}, Landroid/os/Parcel;->writeInt(I)V

    :goto_3
    iget-object v1, v5, Le7/a;->e:Landroid/os/IBinder;

    const/4 v5, 0x3

    invoke-interface {v1, v5, v7, v0, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    if-nez v0, :cond_4

    sget v0, Le7/b;->e:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :cond_4
    :try_start_5
    invoke-virtual {v7}, Landroid/os/Parcel;->recycle()V

    goto :goto_4

    :catchall_1
    move-exception v0

    invoke-virtual {v7}, Landroid/os/Parcel;->recycle()V

    throw v0

    :cond_5
    const-string v0, "Report focusChange failed since service reference is null. Are the permission valid?"

    invoke-virtual {v2, v0}, Lj7/a;->c(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_4

    :catch_1
    move-exception v0

    new-array v1, v4, [Ljava/lang/Object;

    aput-object p0, v1, v3

    const-string p0, "Exception occurred while %s trying report windowFocusChange to SetupWizard."

    invoke-static {p0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0, v0}, Lj7/a;->b(Ljava/lang/String;Ljava/lang/Exception;)V

    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
