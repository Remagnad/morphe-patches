.class public abstract Lpl/a;
.super Lcom/samsung/android/app/SemUiSupportService;
.source "SourceFile"

# interfaces
.implements Ldagger/hilt/internal/GeneratedComponentManagerHolder;


# instance fields
.field public final synthetic e:I

.field public volatile h:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

.field public final i:Ljava/lang/Object;

.field public j:Z


# direct methods
.method public constructor <init>(I)V
    .locals 2

    iput p1, p0, Lpl/a;->e:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p1, v0, :cond_0

    invoke-direct {p0}, Lcom/samsung/android/app/SemUiSupportService;-><init>()V

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpl/a;->i:Ljava/lang/Object;

    iput-boolean v1, p0, Lpl/a;->j:Z

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/samsung/android/app/SemUiSupportService;-><init>()V

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpl/a;->i:Ljava/lang/Object;

    iput-boolean v1, p0, Lpl/a;->j:Z

    return-void
.end method


# virtual methods
.method public final a()Ldagger/hilt/android/internal/managers/ServiceComponentManager;
    .locals 2

    iget v0, p0, Lpl/a;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_3

    :pswitch_0
    iget-object v0, p0, Lpl/a;->h:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    if-nez v0, :cond_1

    iget-object v0, p0, Lpl/a;->i:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lpl/a;->h:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    if-nez v1, :cond_0

    iget v1, p0, Lpl/a;->e:I

    packed-switch v1, :pswitch_data_1

    goto :goto_0

    :pswitch_1
    new-instance v1, Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    invoke-direct {v1, p0}, Ldagger/hilt/android/internal/managers/ServiceComponentManager;-><init>(Landroid/app/Service;)V

    goto :goto_1

    :goto_0
    new-instance v1, Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    invoke-direct {v1, p0}, Ldagger/hilt/android/internal/managers/ServiceComponentManager;-><init>(Landroid/app/Service;)V

    :goto_1
    iput-object v1, p0, Lpl/a;->h:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    :cond_0
    monitor-exit v0

    goto :goto_2

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_2
    iget-object p0, p0, Lpl/a;->h:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    return-object p0

    :goto_3
    iget-object v0, p0, Lpl/a;->h:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    if-nez v0, :cond_3

    iget-object v0, p0, Lpl/a;->i:Ljava/lang/Object;

    monitor-enter v0

    :try_start_1
    iget-object v1, p0, Lpl/a;->h:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    if-nez v1, :cond_2

    iget v1, p0, Lpl/a;->e:I

    packed-switch v1, :pswitch_data_2

    goto :goto_4

    :pswitch_2
    new-instance v1, Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    invoke-direct {v1, p0}, Ldagger/hilt/android/internal/managers/ServiceComponentManager;-><init>(Landroid/app/Service;)V

    goto :goto_5

    :goto_4
    new-instance v1, Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    invoke-direct {v1, p0}, Ldagger/hilt/android/internal/managers/ServiceComponentManager;-><init>(Landroid/app/Service;)V

    :goto_5
    iput-object v1, p0, Lpl/a;->h:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    :cond_2
    monitor-exit v0

    goto :goto_6

    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p0

    :cond_3
    :goto_6
    iget-object p0, p0, Lpl/a;->h:Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_2
    .end packed-switch
.end method

.method public final b()V
    .locals 2

    iget v0, p0, Lpl/a;->e:I

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-boolean v0, p0, Lpl/a;->j:Z

    if-nez v0, :cond_0

    iput-boolean v1, p0, Lpl/a;->j:Z

    invoke-virtual {p0}, Lpl/a;->generatedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lpl/g;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;

    check-cast v0, Lgl/r;

    iget-object v0, v0, Lgl/r;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object v1, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iget-object v1, v0, Lgl/t;->P:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh8/y2;

    iput-object v1, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->honeySpaceManagerContainer:Lh8/y2;

    iget-object v0, v0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    :cond_0
    return-void

    :goto_0
    iget-boolean v0, p0, Lpl/a;->j:Z

    if-nez v0, :cond_1

    iput-boolean v1, p0, Lpl/a;->j:Z

    invoke-virtual {p0}, Lpl/a;->generatedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltl/e;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sec/android/app/launcher/search/dex/SearchService;

    check-cast v0, Lgl/r;

    iget-object v0, v0, Lgl/r;->a:Lgl/t;

    iget-object v1, v0, Lgl/t;->P:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh8/y2;

    iput-object v1, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->honeySpaceManagerContainer:Lh8/y2;

    iget-object v1, v0, Lgl/t;->h1:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/BackgroundManager;

    iput-object v1, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    iget-object v1, v0, Lgl/t;->p2:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le9/d;

    iput-object v1, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->searchHoneyPotManager:Le9/d;

    iget-object v0, v0, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v0}, Lcom/honeyspace/common/di/CoroutineModule_ProvideMainDispatcherFactory;->provideMainDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/launcher/search/dex/SearchService;->dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    :cond_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic componentManager()Ldagger/hilt/internal/GeneratedComponentManager;
    .locals 1

    iget v0, p0, Lpl/a;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lpl/a;->a()Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    move-result-object p0

    return-object p0

    :goto_0
    invoke-virtual {p0}, Lpl/a;->a()Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final generatedComponent()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lpl/a;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lpl/a;->a()Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    move-result-object p0

    invoke-virtual {p0}, Ldagger/hilt/android/internal/managers/ServiceComponentManager;->generatedComponent()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :goto_0
    invoke-virtual {p0}, Lpl/a;->a()Ldagger/hilt/android/internal/managers/ServiceComponentManager;

    move-result-object p0

    invoke-virtual {p0}, Ldagger/hilt/android/internal/managers/ServiceComponentManager;->generatedComponent()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public onCreate()V
    .locals 1

    iget v0, p0, Lpl/a;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lpl/a;->b()V

    invoke-super {p0}, Lcom/samsung/android/app/SemUiSupportService;->onCreate()V

    return-void

    :goto_0
    invoke-virtual {p0}, Lpl/a;->b()V

    invoke-super {p0}, Lcom/samsung/android/app/SemUiSupportService;->onCreate()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
