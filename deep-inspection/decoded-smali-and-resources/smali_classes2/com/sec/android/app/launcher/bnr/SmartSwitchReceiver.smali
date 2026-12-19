.class public final Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# instance fields
.field public volatile e:Z

.field public generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final h:Ljava/lang/Object;

.field public honeySpaceComponentManager:Lq8/g;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final i:Ljava/lang/String;

.field public final j:Lmm/j;

.field public k:Landroid/content/Context;

.field public final l:Lkotlinx/coroutines/CoroutineScope;

.field public final m:Lil/n;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->e:Z

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->h:Ljava/lang/Object;

    const-string v0, "SmartSwitchReceiver"

    iput-object v0, p0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->i:Ljava/lang/String;

    new-instance v0, Lil/o;

    invoke-direct {v0, p0}, Lil/o;-><init>(Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->j:Lmm/j;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->l:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lil/n;

    invoke-direct {v0, p0}, Lil/n;-><init>(Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;)V

    iput-object v0, p0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->m:Lil/n;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    iget-boolean p2, p0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->e:Z

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->h:Ljava/lang/Object;

    monitor-enter p2

    :try_start_0
    iget-boolean v0, p0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->e:Z

    if-nez v0, :cond_0

    invoke-static {p1}, Ldagger/hilt/android/internal/managers/BroadcastReceiverComponentManager;->generatedComponent(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lil/p;

    invoke-static {p0}, Ldagger/hilt/internal/UnsafeCasts;->unsafeCast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;

    check-cast p1, Lgl/t;

    iget-object v1, p1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq8/g;

    iput-object v1, v0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->honeySpaceComponentManager:Lq8/g;

    iget-object p1, p1, Lgl/t;->v:Ljavax/inject/Provider;

    invoke-interface {p1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    iput-object p1, v0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->e:Z

    :cond_0
    monitor-exit p2

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->i:Ljava/lang/String;

    return-object p0
.end method

.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 13

    invoke-virtual {p0, p1, p2}, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->a(Landroid/content/Context;Landroid/content/Intent;)V

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v2, p0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->l:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[onReceive] intent:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    iput-object p1, p0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->k:Landroid/content/Context;

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, v0

    :goto_0
    const-string v2, "com.sec.android.intent.action.REQUEST_REBUILD_HOMELAYOUT"

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v2, p0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->l:Lkotlinx/coroutines/CoroutineScope;

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lil/k;

    invoke-direct {v5, p0, p1, v0}, Lil/k;-><init>(Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_2
    if-eqz p2, :cond_3

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    iget-object v6, p0, Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;->l:Lkotlinx/coroutines/CoroutineScope;

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v12, Lil/l;

    const/4 v5, 0x0

    move-object v0, v12

    move-object v1, p1

    move-object v2, p2

    move-object v4, p0

    invoke-direct/range {v0 .. v5}, Lil/l;-><init>(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;Lcom/sec/android/app/launcher/bnr/SmartSwitchReceiver;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    move-object v4, v6

    move-object v5, v10

    move-object v6, v11

    move-object v7, v12

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_3
    return-void
.end method
