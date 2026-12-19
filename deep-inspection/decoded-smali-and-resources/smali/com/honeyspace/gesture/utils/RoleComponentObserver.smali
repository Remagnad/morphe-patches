.class public final Lcom/honeyspace/gesture/utils/RoleComponentObserver;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/utils/RoleComponentObserver$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/utils/RoleComponentObserver$Companion;

.field private static final MY_HOME_CLS_NAME:Ljava/lang/String; = "com.sec.android.app.launcher.activities.LauncherActivity"

.field private static final MY_HOME_CLS_NAME_REAL:Ljava/lang/String; = "com.sec.android.app.launcher.Launcher"

.field private static final RECENT_CLS_NAME:Ljava/lang/String; = "com.android.quickstep.RecentsActivity"


# instance fields
.field private final context:Landroid/content/Context;

.field private currentHomeIntent:Landroid/content/Intent;

.field private isDefaultHome:Z

.field private isHomeDisabled:Z

.field private myHomeIntent:Landroid/content/Intent;

.field private final otherHomeAppUpdateReceiver:Lcom/honeyspace/gesture/utils/RoleComponentObserver$otherHomeAppUpdateReceiver$1;

.field private recentIntent:Landroid/content/Intent;

.field private final singleScope:Lkotlinx/coroutines/CoroutineScope;

.field private final systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

.field private final tag:Ljava/lang/String;

.field private updateRegisteredPackage:Ljava/lang/String;

.field private updateRoleComponentsListener:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/utils/RoleComponentObserver$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/utils/RoleComponentObserver$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->Companion:Lcom/honeyspace/gesture/utils/RoleComponentObserver$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/common/utils/UserUnlockSource;)V
    .locals 6
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "broadcastDispatcher"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemGestureUseCase"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "userUnlockSource"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->context:Landroid/content/Context;

    iput-object p4, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    iput-object p5, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    const-string p4, "RoleComponentObserver"

    iput-object p4, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->tag:Ljava/lang/String;

    sget-object p4, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->Companion:Lcom/honeyspace/gesture/utils/RoleComponentObserver$Companion;

    invoke-static {p4, p1}, Lcom/honeyspace/gesture/utils/RoleComponentObserver$Companion;->access$createMyHomeIntent(Lcom/honeyspace/gesture/utils/RoleComponentObserver$Companion;Landroid/content/Context;)Landroid/content/Intent;

    move-result-object p5

    iput-object p5, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->myHomeIntent:Landroid/content/Intent;

    invoke-static {p4}, Lcom/honeyspace/gesture/utils/RoleComponentObserver$Companion;->access$createHomeIntent(Lcom/honeyspace/gesture/utils/RoleComponentObserver$Companion;)Landroid/content/Intent;

    move-result-object p5

    iput-object p5, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->currentHomeIntent:Landroid/content/Intent;

    invoke-static {p4, p1}, Lcom/honeyspace/gesture/utils/RoleComponentObserver$Companion;->access$createRecentIntent(Lcom/honeyspace/gesture/utils/RoleComponentObserver$Companion;Landroid/content/Context;)Landroid/content/Intent;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->recentIntent:Landroid/content/Intent;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    const-string p4, "newSingleThreadExecutor()"

    invoke-static {p1, p4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lkotlinx/coroutines/ExecutorsKt;->from(Ljava/util/concurrent/ExecutorService;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object p1

    invoke-static {p2, p1}, Lkotlinx/coroutines/CoroutineScopeKt;->plus(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->singleScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance p1, Lcom/honeyspace/gesture/utils/RoleComponentObserver$otherHomeAppUpdateReceiver$1;

    invoke-direct {p1, p0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver$otherHomeAppUpdateReceiver$1;-><init>(Lcom/honeyspace/gesture/utils/RoleComponentObserver;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->otherHomeAppUpdateReceiver:Lcom/honeyspace/gesture/utils/RoleComponentObserver$otherHomeAppUpdateReceiver$1;

    const-string p1, "android.intent.action.ACTION_PREFERRED_ACTIVITY_CHANGED"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->invoke([Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance p2, Lcom/honeyspace/gesture/utils/RoleComponentObserver$1;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lcom/honeyspace/gesture/utils/RoleComponentObserver$1;-><init>(Lcom/honeyspace/gesture/utils/RoleComponentObserver;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance p2, Lcom/honeyspace/gesture/utils/RoleComponentObserver$2;

    invoke-direct {p2, p0, p3}, Lcom/honeyspace/gesture/utils/RoleComponentObserver$2;-><init>(Lcom/honeyspace/gesture/utils/RoleComponentObserver;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p2}, Lkotlinx/coroutines/flow/FlowKt;->onStart(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/utils/RoleComponentObserver$3;

    invoke-direct {v3, p0, p3}, Lcom/honeyspace/gesture/utils/RoleComponentObserver$3;-><init>(Lcom/honeyspace/gesture/utils/RoleComponentObserver;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$getSingleScope$p(Lcom/honeyspace/gesture/utils/RoleComponentObserver;)Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->singleScope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public static final synthetic access$getUserUnlockSource$p(Lcom/honeyspace/gesture/utils/RoleComponentObserver;)Lcom/honeyspace/common/utils/UserUnlockSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    return-object p0
.end method

.method public static final synthetic access$updateRoleComponents(Lcom/honeyspace/gesture/utils/RoleComponentObserver;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->updateRoleComponents()V

    return-void
.end method

.method private final unregisterOtherHomeAppUpdateReceiver()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->updateRegisteredPackage:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->otherHomeAppUpdateReceiver:Lcom/honeyspace/gesture/utils/RoleComponentObserver$otherHomeAppUpdateReceiver$1;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->updateRegisteredPackage:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method private final updateRoleComponents()V
    .locals 5

    const-string v0, "updateRoleComponents"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Lcom/android/systemui/shared/system/PackageManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/PackageManagerWrapper;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v1}, Lcom/android/systemui/shared/system/PackageManagerWrapper;->getHomeActivities(Ljava/util/List;)Landroid/content/ComponentName;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "defaultHome: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isHomeDisabled()Z

    move-result v1

    iput-boolean v1, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->isHomeDisabled:Z

    iget-object v1, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->myHomeIntent:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->isDefaultHome:Z

    iget-boolean v2, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->isHomeDisabled:Z

    if-nez v2, :cond_1

    if-eqz v0, :cond_0

    if-eqz v1, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->currentHomeIntent:Landroid/content/Intent;

    iget-object v1, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->myHomeIntent:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-direct {p0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->unregisterOtherHomeAppUpdateReceiver()V

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->currentHomeIntent:Landroid/content/Intent;

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->updateRegisteredPackage:Ljava/lang/String;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->unregisterOtherHomeAppUpdateReceiver()V

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->updateRegisteredPackage:Ljava/lang/String;

    sget-object v1, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->Companion:Lcom/honeyspace/gesture/utils/RoleComponentObserver$Companion;

    const-string v2, "android.intent.action.PACKAGE_CHANGED"

    const-string v3, "android.intent.action.PACKAGE_REMOVED"

    const-string v4, "android.intent.action.PACKAGE_ADDED"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/honeyspace/gesture/utils/RoleComponentObserver$Companion;->access$getPackageFilter(Lcom/honeyspace/gesture/utils/RoleComponentObserver$Companion;Ljava/lang/String;[Ljava/lang/String;)Landroid/content/IntentFilter;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->otherHomeAppUpdateReceiver:Lcom/honeyspace/gesture/utils/RoleComponentObserver$otherHomeAppUpdateReceiver$1;

    const/4 v3, 0x2

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    :cond_2
    sget-object v0, Lmm/n;->a:Lmm/n;

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_4

    invoke-direct {p0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->unregisterOtherHomeAppUpdateReceiver()V

    :cond_4
    :goto_1
    iget-object v0, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->updateRoleComponentsListener:Ljava/util/function/Consumer;

    if-eqz v0, :cond_5

    iget-boolean p0, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->isDefaultHome:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_5
    return-void
.end method


# virtual methods
.method public final getHomeIntent()Landroid/content/Intent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->currentHomeIntent:Landroid/content/Intent;

    return-object p0
.end method

.method public final getMyHomeIntentForGesture()Landroid/content/Intent;
    .locals 3

    sget-object v0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->Companion:Lcom/honeyspace/gesture/utils/RoleComponentObserver$Companion;

    invoke-static {v0}, Lcom/honeyspace/gesture/utils/RoleComponentObserver$Companion;->access$createHomeIntent(Lcom/honeyspace/gesture/utils/RoleComponentObserver$Companion;)Landroid/content/Intent;

    move-result-object v0

    new-instance v1, Landroid/content/ComponentName;

    iget-object p0, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v2, "com.sec.android.app.launcher.Launcher"

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p0

    const-string v0, "createHomeIntent()\n     \u2026, MY_HOME_CLS_NAME_REAL))"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final getRecentIntent()Landroid/content/Intent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->recentIntent:Landroid/content/Intent;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final isDefaultHome()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->isDefaultHome:Z

    return p0
.end method

.method public final registerUpdateRoleComponentsListener(Ljava/util/function/Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const-string v0, "listener"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->updateRoleComponentsListener:Ljava/util/function/Consumer;

    iget-boolean p0, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->isDefaultHome:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public final unregisterUpdateRoleComponentsListener()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;->updateRoleComponentsListener:Ljava/util/function/Consumer;

    return-void
.end method
