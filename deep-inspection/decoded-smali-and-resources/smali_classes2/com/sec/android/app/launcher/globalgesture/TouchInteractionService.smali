.class public final Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;
.super Lll/a;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# static fields
.field public static final synthetic q:I


# instance fields
.field public gestureInputHandler:Lcom/honeyspace/gesture/GestureInputHandler;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public inputConsumerProxy:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final j:Ljava/lang/String;

.field public k:Lcom/android/systemui/shared/system/InputMonitorCompat;

.field public l:Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;

.field public m:Lcom/android/systemui/shared/system/InputConsumerController;

.field public n:Lcom/android/systemui/shared/system/InputMonitorCompat;

.field public naviModeSource:Lcom/honeyspace/sdk/NavigationModeSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public o:Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;

.field public overviewEventHandler:Lcom/honeyspace/recents/OverviewEventHandler;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public overviewEventSource:Lcom/honeyspace/sdk/source/OverviewEventSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public p:Lcom/android/systemui/shared/system/InputConsumerController;

.field public roleComponentObserverProvider:Ljavax/inject/Provider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljavax/inject/Provider<",
            "Lcom/honeyspace/gesture/utils/RoleComponentObserver;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public tisBinder:Lt8/u;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public tracker:Lcom/honeyspace/core/repository/e1;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Lll/a;-><init>()V

    const-string v0, "TouchInteractionService"

    iput-object v0, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->j:Ljava/lang/String;

    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    new-instance v1, Lll/f;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lll/f;-><init>(Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;Lkotlin/coroutines/Continuation;)V

    invoke-virtual {v0, v1}, Landroidx/lifecycle/LifecycleCoroutineScope;->launchWhenCreated(Lum/e;)Lkotlinx/coroutines/Job;

    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    new-instance v1, Lll/k;

    invoke-direct {v1, p0, v2}, Lll/k;-><init>(Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;Lkotlin/coroutines/Continuation;)V

    invoke-virtual {v0, v1}, Landroidx/lifecycle/LifecycleCoroutineScope;->launchWhenCreated(Lum/e;)Lkotlinx/coroutines/Job;

    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    new-instance v1, Lll/m;

    invoke-direct {v1, p0, v2}, Lll/m;-><init>(Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;Lkotlin/coroutines/Continuation;)V

    invoke-virtual {v0, v1}, Landroidx/lifecycle/LifecycleCoroutineScope;->launchWhenCreated(Lum/e;)Lkotlinx/coroutines/Job;

    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    new-instance v1, Lll/o;

    invoke-direct {v1, p0, v2}, Lll/o;-><init>(Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;Lkotlin/coroutines/Continuation;)V

    invoke-virtual {v0, v1}, Landroidx/lifecycle/LifecycleCoroutineScope;->launchWhenCreated(Lum/e;)Lkotlinx/coroutines/Job;

    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    new-instance v1, Lll/s;

    invoke-direct {v1, p0, v2}, Lll/s;-><init>(Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;Lkotlin/coroutines/Continuation;)V

    invoke-virtual {v0, v1}, Landroidx/lifecycle/LifecycleCoroutineScope;->launchWhenCreated(Lum/e;)Lkotlinx/coroutines/Job;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .locals 1

    const-string v0, "disposeEventHandlers, reason : "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->l:Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;->dispose()V

    :cond_0
    iget-object p1, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->k:Lcom/android/systemui/shared/system/InputMonitorCompat;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/android/systemui/shared/system/InputMonitorCompat;->dispose()V

    :cond_1
    iget-object p1, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->o:Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;->dispose()V

    :cond_2
    iget-object p0, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->n:Lcom/android/systemui/shared/system/InputMonitorCompat;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lcom/android/systemui/shared/system/InputMonitorCompat;->dispose()V

    :cond_3
    return-void
.end method

.method public final b()Lcom/honeyspace/gesture/GestureInputHandler;
    .locals 0

    iget-object p0, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->gestureInputHandler:Lcom/honeyspace/gesture/GestureInputHandler;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "gestureInputHandler"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final c()Lcom/honeyspace/common/ui/taskbar/TaskbarController;
    .locals 1

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getTaskBarController(I)Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    move-result-object p0

    return-object p0
.end method

.method public final d()Lcom/honeyspace/common/utils/UserUnlockSource;
    .locals 0

    iget-object p0, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "userUnlockSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 2

    const-string v0, "fd"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "pw"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "args"

    invoke-static {p3, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "Input state:"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->k:Lcom/android/systemui/shared/system/InputMonitorCompat;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  inputMonitorCompat="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->l:Lcom/android/systemui/shared/system/InputChannelCompat$InputEventReceiver;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  inputEventReceiver="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->b()Lcom/honeyspace/gesture/GestureInputHandler;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Lcom/honeyspace/gesture/GestureInputHandler;->dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    const-string v0, "intent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroidx/lifecycle/LifecycleService;->onBind(Landroid/content/Intent;)Landroid/os/IBinder;

    const-string p1, "Touch service connected"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->tisBinder:Lt8/u;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "tisBinder"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final onCreate()V
    .locals 1

    invoke-super {p0}, Lll/a;->onCreate()V

    const-string v0, "onCreate"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->b()Lcom/honeyspace/gesture/GestureInputHandler;

    move-result-object v0

    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/honeyspace/gesture/GestureInputHandler;->init(Lkotlinx/coroutines/CoroutineScope;)V

    return-void
.end method

.method public final onDestroy()V
    .locals 7

    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lll/t;

    const/4 v6, 0x0

    invoke-direct {v3, p0, v6}, Lll/t;-><init>(Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->d()Lcom/honeyspace/common/utils/UserUnlockSource;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/UserUnlockSource;->getUserUnlocked()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->m:Lcom/android/systemui/shared/system/InputConsumerController;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->inputConsumerProxy:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    const-string v2, "inputConsumerProxy"

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->getController()Lcom/android/systemui/shared/system/InputConsumerController;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1, v6}, Lcom/android/systemui/shared/system/InputConsumerController;->setInputListener(Lcom/android/systemui/shared/system/InputConsumerController$InputListener;)V

    :cond_0
    iget-object v1, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->inputConsumerProxy:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v6}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->setController(Lcom/android/systemui/shared/system/InputConsumerController;)V

    invoke-virtual {v0}, Lcom/android/systemui/shared/system/InputConsumerController;->unregisterInputConsumer()V

    goto :goto_0

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->p:Lcom/android/systemui/shared/system/InputConsumerController;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/android/systemui/shared/system/InputConsumerController;->unregisterSubDisplayInputConsumer()V

    :cond_4
    invoke-virtual {p0}, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->c()Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/common/ui/taskbar/TaskbarController;->destroy()V

    iget-object v0, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->roleComponentObserverProvider:Ljavax/inject/Provider;

    if-eqz v0, :cond_5

    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->unregisterUpdateRoleComponentsListener()V

    goto :goto_1

    :cond_5
    const-string p0, "roleComponentObserverProvider"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_6
    :goto_1
    const-string v0, "TouchInteractionService onDestroy()"

    invoke-virtual {p0, v0}, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->tisBinder:Lt8/u;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lt8/u;->Y()V

    invoke-super {p0}, Landroidx/lifecycle/LifecycleService;->onDestroy()V

    const-string v0, "onDestroy"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_7
    const-string p0, "tisBinder"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6
.end method
