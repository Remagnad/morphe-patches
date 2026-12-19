.class public abstract Lt4/c;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public volatile h:Z

.field public final i:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 2

    iput p1, p0, Lt4/c;->e:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    iput-boolean v1, p0, Lt4/c;->h:Z

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt4/c;->i:Ljava/lang/Object;

    return-void

    :cond_0
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    iput-boolean v1, p0, Lt4/c;->h:Z

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt4/c;->i:Ljava/lang/Object;

    return-void

    :cond_1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    iput-boolean v1, p0, Lt4/c;->h:Z

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt4/c;->i:Ljava/lang/Object;

    return-void

    :cond_2
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    iput-boolean v1, p0, Lt4/c;->h:Z

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt4/c;->i:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;)V
    .locals 4

    iget v0, p0, Lt4/c;->e:I

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_3

    :pswitch_0
    iget-boolean v0, p0, Lt4/c;->h:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lt4/c;->i:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v2, p0, Lt4/c;->h:Z

    if-nez v2, :cond_0

    invoke-static {p1}, Ldagger/hilt/android/internal/managers/BroadcastReceiverComponentManager;->generatedComponent(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldi/e;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/app/honeyspace/edge/appsedge/app/bnr/AppsEdgeBRReceiver;

    check-cast p1, Lgl/t;

    invoke-virtual {p1, v2}, Lgl/t;->p0(Lcom/samsung/app/honeyspace/edge/appsedge/app/bnr/AppsEdgeBRReceiver;)V

    iput-boolean v1, p0, Lt4/c;->h:Z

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
    return-void

    :pswitch_1
    iget-boolean v0, p0, Lt4/c;->h:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lt4/c;->i:Ljava/lang/Object;

    monitor-enter v0

    :try_start_1
    iget-boolean v2, p0, Lt4/c;->h:Z

    if-nez v2, :cond_2

    invoke-static {p1}, Ldagger/hilt/android/internal/managers/BroadcastReceiverComponentManager;->generatedComponent(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lci/h;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;

    check-cast p1, Lgl/t;

    invoke-virtual {p1, v2}, Lgl/t;->o0(Lcom/samsung/app/honeyspace/edge/appsedge/app/addpair/AppsEdgeAddPairReceiver;)V

    iput-boolean v1, p0, Lt4/c;->h:Z

    :cond_2
    monitor-exit v0

    goto :goto_1

    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p0

    :cond_3
    :goto_1
    return-void

    :pswitch_2
    iget-boolean v0, p0, Lt4/c;->h:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lt4/c;->i:Ljava/lang/Object;

    monitor-enter v0

    :try_start_2
    iget-boolean v2, p0, Lt4/c;->h:Z

    if-nez v2, :cond_4

    invoke-static {p1}, Ldagger/hilt/android/internal/managers/BroadcastReceiverComponentManager;->generatedComponent(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lt4/b;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/ForceLauncherRefreshReceiver;

    check-cast p1, Lgl/t;

    iget-object p1, p1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lq8/g;

    iput-object p1, v2, Lcom/android/launcher3/ForceLauncherRefreshReceiver;->honeySpaceComponentManager:Lq8/g;

    iput-boolean v1, p0, Lt4/c;->h:Z

    :cond_4
    monitor-exit v0

    goto :goto_2

    :catchall_2
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    throw p0

    :cond_5
    :goto_2
    return-void

    :goto_3
    iget-boolean v0, p0, Lt4/c;->h:Z

    if-nez v0, :cond_7

    iget-object v0, p0, Lt4/c;->i:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-boolean v2, p0, Lt4/c;->h:Z

    if-nez v2, :cond_6

    invoke-static {p1}, Ldagger/hilt/android/internal/managers/BroadcastReceiverComponentManager;->generatedComponent(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lfi/b;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/app/honeyspace/edge/appsedge/app/retail/AppsEdgeRetailResetReceiver;

    check-cast p1, Lgl/t;

    iget-object v3, p1, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v3, v2, Lcom/samsung/app/honeyspace/edge/appsedge/app/retail/AppsEdgeRetailResetReceiver;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iget-object p1, p1, Lgl/t;->W0:Ljavax/inject/Provider;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lwi/a;

    iput-object p1, v2, Lcom/samsung/app/honeyspace/edge/appsedge/app/retail/AppsEdgeRetailResetReceiver;->preferencesHelper:Lwi/a;

    iput-boolean v1, p0, Lt4/c;->h:Z

    :cond_6
    monitor-exit v0

    goto :goto_4

    :catchall_3
    move-exception p0

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    throw p0

    :cond_7
    :goto_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    iget p2, p0, Lt4/c;->e:I

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0, p1}, Lt4/c;->a(Landroid/content/Context;)V

    return-void

    :pswitch_1
    invoke-virtual {p0, p1}, Lt4/c;->a(Landroid/content/Context;)V

    return-void

    :pswitch_2
    invoke-virtual {p0, p1}, Lt4/c;->a(Landroid/content/Context;)V

    return-void

    :goto_0
    invoke-virtual {p0, p1}, Lt4/c;->a(Landroid/content/Context;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
