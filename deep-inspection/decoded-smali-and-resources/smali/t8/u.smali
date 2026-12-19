.class public final Lt8/u;
.super Lcom/android/systemui/shared/recents/IOverviewProxy$Stub;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lkotlinx/coroutines/CoroutineScope;

.field public final h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

.field public final i:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

.field public final j:Ls8/d;

.field public final k:Ls8/p;

.field public final l:Ls8/b;

.field public final m:Lcom/honeyspace/sdk/transition/ShellTransitions;

.field public final n:Ls8/q;

.field public final o:Ls8/s;

.field public final p:Ls8/k;

.field public final q:Ls8/a;

.field public final r:Ljava/lang/String;

.field public final s:Lt8/a;

.field public taskbarTracker:Lcom/honeyspace/core/repository/t2;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public tracker:Lcom/honeyspace/core/repository/e1;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Lcom/honeyspace/sdk/systemui/SystemUiProxy;Ls8/d;Ls8/p;Ls8/b;Lcom/honeyspace/sdk/transition/ShellTransitions;Ls8/q;Ls8/s;Ls8/k;Ls8/a;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appSingleDispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemUiProxy"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pip"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "splitScreen"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "oneHanded"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shellTransitions"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "startingWindow"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sysuiUnlockAnimationController"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "recentTasks"

    invoke-static {p10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backAnimation"

    invoke-static {p11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/systemui/shared/recents/IOverviewProxy$Stub;-><init>()V

    iput-object p1, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    iput-object p3, p0, Lt8/u;->i:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    iput-object p4, p0, Lt8/u;->j:Ls8/d;

    iput-object p5, p0, Lt8/u;->k:Ls8/p;

    iput-object p6, p0, Lt8/u;->l:Ls8/b;

    iput-object p7, p0, Lt8/u;->m:Lcom/honeyspace/sdk/transition/ShellTransitions;

    iput-object p8, p0, Lt8/u;->n:Ls8/q;

    iput-object p9, p0, Lt8/u;->o:Ls8/s;

    iput-object p10, p0, Lt8/u;->p:Ls8/k;

    iput-object p11, p0, Lt8/u;->q:Ls8/a;

    const-string p1, "TISBinder"

    iput-object p1, p0, Lt8/u;->r:Ljava/lang/String;

    new-instance p1, Lt8/a;

    invoke-direct {p1, p0}, Lt8/a;-><init>(Lt8/u;)V

    iput-object p1, p0, Lt8/u;->s:Lt8/a;

    return-void
.end method


# virtual methods
.method public final Y()V
    .locals 5

    const-string v0, "clearProxy: "

    const-string v1, "unlinkToDeath"

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lt8/u;->i:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-interface {v1}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v3, p0, Lt8/u;->s:Lt8/a;

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    :cond_0
    new-instance v2, Lcom/android/systemui/shared/recents/ISystemUiProxy$Default;

    invoke-direct {v2}, Lcom/android/systemui/shared/recents/ISystemUiProxy$Default;-><init>()V

    invoke-interface {v1, v2}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->setProxy(Lcom/android/systemui/shared/recents/ISystemUiProxy;)V

    new-instance v1, Lcom/android/wm/shell/pip/a;

    invoke-direct {v1}, Lcom/android/wm/shell/pip/a;-><init>()V

    iget-object v2, p0, Lt8/u;->j:Ls8/d;

    invoke-virtual {v2, v1}, Ls8/d;->Y(Lcom/android/wm/shell/pip/d;)V

    iget-object v1, p0, Lt8/u;->k:Ls8/p;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    iget-object v2, v1, Ls8/p;->h:Lcom/android/wm/shell/splitscreen/d;

    iget-object v3, v1, Ls8/p;->k:Ls8/o;

    invoke-interface {v2, v3}, Lcom/android/wm/shell/splitscreen/d;->s(Lcom/android/wm/shell/splitscreen/g;)V
    :try_end_0
    .catch Landroid/os/DeadObjectException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    new-instance v2, Lcom/android/wm/shell/splitscreen/a;

    invoke-direct {v2}, Lcom/android/wm/shell/splitscreen/a;-><init>()V

    iput-object v2, v1, Ls8/p;->h:Lcom/android/wm/shell/splitscreen/d;

    new-instance v1, Le5/a;

    invoke-direct {v1}, Le5/a;-><init>()V

    iget-object v2, p0, Lt8/u;->l:Ls8/b;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "setProxy() called with: binder = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v1, Lh5/a;

    invoke-direct {v1}, Lh5/a;-><init>()V

    iget-object v2, p0, Lt8/u;->m:Lcom/honeyspace/sdk/transition/ShellTransitions;

    invoke-interface {v2, v1}, Lcom/honeyspace/sdk/transition/ShellTransitions;->setProxy(Lh5/c;)V

    iget-object v1, p0, Lt8/u;->n:Ls8/q;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_1
    iget-object v2, v1, Ls8/q;->e:Lcom/android/wm/shell/startingsurface/d;

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Lcom/android/wm/shell/startingsurface/d;->A(Lcom/android/wm/shell/startingsurface/g;)V
    :try_end_1
    .catch Landroid/os/DeadObjectException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_1
    new-instance v2, Lcom/android/wm/shell/startingsurface/a;

    invoke-direct {v2}, Lcom/android/wm/shell/startingsurface/a;-><init>()V

    iput-object v2, v1, Ls8/q;->e:Lcom/android/wm/shell/startingsurface/d;

    new-instance v1, Lcom/android/systemui/shared/system/smartspace/ISysuiUnlockAnimationController$Default;

    invoke-direct {v1}, Lcom/android/systemui/shared/system/smartspace/ISysuiUnlockAnimationController$Default;-><init>()V

    iget-object v2, p0, Lt8/u;->o:Ls8/s;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object v1, v2, Ls8/s;->e:Lcom/android/systemui/shared/system/smartspace/ISysuiUnlockAnimationController;

    iget-object v1, p0, Lt8/u;->p:Ls8/k;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_2
    iget-object v2, v1, Ls8/k;->h:Lg5/d;

    iget-object v3, v1, Ls8/k;->l:Ls8/h;

    invoke-interface {v2, v3}, Lg5/d;->F(Lg5/g;)V
    :try_end_2
    .catch Landroid/os/DeadObjectException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_2
    new-instance v0, Lg5/a;

    invoke-direct {v0}, Lg5/a;-><init>()V

    iput-object v0, v1, Ls8/k;->h:Lg5/d;

    new-instance v0, Lb5/a;

    invoke-direct {v0}, Lb5/a;-><init>()V

    iget-object p0, p0, Lt8/u;->q:Ls8/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final Z()Lcom/honeyspace/core/repository/t2;
    .locals 0

    iget-object p0, p0, Lt8/u;->taskbarTracker:Lcom/honeyspace/core/repository/t2;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "taskbarTracker"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final a0()Lcom/honeyspace/core/repository/e1;
    .locals 0

    iget-object p0, p0, Lt8/u;->tracker:Lcom/honeyspace/core/repository/e1;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "tracker"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final disable(IIIZ)V
    .locals 11

    iget-object v0, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v10, Lt8/c;

    const/4 v9, 0x0

    move-object v3, v10

    move-object v4, p0

    move v5, p1

    move v6, p2

    move v7, p3

    move v8, p4

    invoke-direct/range {v3 .. v9}, Lt8/c;-><init>(Lt8/u;IIIZLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final enterStageSplitFromRunningApp(Z)V
    .locals 0

    const-string p1, "enterStageSplitFromRunningApp: Not yet implemented"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final executeSearcle()V
    .locals 7

    const-string v0, "Execute searcle"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lt8/d;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lt8/d;-><init>(Lt8/u;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lt8/u;->r:Ljava/lang/String;

    return-object p0
.end method

.method public final handleNavigationBarEvent(Lcom/android/systemui/shared/navigationbar/NavBarEvents;)V
    .locals 6

    iget-object v0, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lt8/e;

    const/4 v4, 0x0

    invoke-direct {v3, p1, p0, v4}, Lt8/e;-><init>(Lcom/android/systemui/shared/navigationbar/NavBarEvents;Lt8/u;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final isTaskbarEnabled(Z)V
    .locals 6

    iget-object v0, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lt8/f;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Lt8/f;-><init>(Lt8/u;ZLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final notifyPayInfo(ZI)V
    .locals 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyPayInfo, isShowing = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", width = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lt8/g;

    const/4 v0, 0x0

    invoke-direct {v4, p2, p0, v0, p1}, Lt8/g;-><init>(ILt8/u;Lkotlin/coroutines/Continuation;Z)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onActiveNavBarRegionChanges(Landroid/graphics/Region;)V
    .locals 0

    const-string p1, "onActiveNavBarRegionChanges: Not yet implemented"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final onAssistantAvailable(ZZ)V
    .locals 6

    iget-object v0, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lt8/h;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, p2, v4}, Lt8/h;-><init>(Lt8/u;ZZLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onAssistantVisibilityChanged(F)V
    .locals 0

    const-string p1, "onAssistantVisibilityChanged: Not yet implemented"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final onInitialize(Landroid/os/Bundle;)V
    .locals 11

    const-string v0, "bundle"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onInitialize() called with: bundle = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v0, "unlinkToDeath"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lt8/u;->i:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-interface {v0}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    iget-object v3, p0, Lt8/u;->s:Lt8/a;

    if-eqz v1, :cond_0

    invoke-interface {v1, v3, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    :cond_0
    const-string v1, "extra_sysui_proxy"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/shared/recents/ISystemUiProxy$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/systemui/shared/recents/ISystemUiProxy;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->setProxy(Lcom/android/systemui/shared/recents/ISystemUiProxy;)V

    :cond_1
    const-string v1, "extra_shell_pip"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    const/4 v4, 0x0

    if-nez v1, :cond_2

    move-object v5, v4

    goto :goto_0

    :cond_2
    const-string v5, "com.android.wm.shell.pip.IPip"

    invoke-interface {v1, v5}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v5

    if-eqz v5, :cond_3

    instance-of v6, v5, Lcom/android/wm/shell/pip/d;

    if-eqz v6, :cond_3

    check-cast v5, Lcom/android/wm/shell/pip/d;

    goto :goto_0

    :cond_3
    new-instance v5, Lcom/android/wm/shell/pip/b;

    invoke-direct {v5, v1}, Lcom/android/wm/shell/pip/b;-><init>(Landroid/os/IBinder;)V

    :goto_0
    if-eqz v5, :cond_4

    iget-object v1, p0, Lt8/u;->j:Ls8/d;

    invoke-virtual {v1, v5}, Ls8/d;->Y(Lcom/android/wm/shell/pip/d;)V

    :cond_4
    const-string v1, "extra_shell_split_screen"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    if-nez v1, :cond_5

    move-object v5, v4

    goto :goto_1

    :cond_5
    const-string v5, "com.android.wm.shell.splitscreen.ISplitScreen"

    invoke-interface {v1, v5}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v5

    if-eqz v5, :cond_6

    instance-of v6, v5, Lcom/android/wm/shell/splitscreen/d;

    if-eqz v6, :cond_6

    check-cast v5, Lcom/android/wm/shell/splitscreen/d;

    goto :goto_1

    :cond_6
    new-instance v5, Lcom/android/wm/shell/splitscreen/b;

    invoke-direct {v5, v1}, Lcom/android/wm/shell/splitscreen/b;-><init>(Landroid/os/IBinder;)V

    :goto_1
    const-string v1, "setProxy() called with: binder = "

    if-eqz v5, :cond_7

    iget-object v6, p0, Lt8/u;->k:Ls8/p;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v7, v6, Ls8/p;->h:Lcom/android/wm/shell/splitscreen/d;

    iget-object v8, v6, Ls8/p;->k:Ls8/o;

    invoke-interface {v7, v8}, Lcom/android/wm/shell/splitscreen/d;->s(Lcom/android/wm/shell/splitscreen/g;)V

    iput-object v5, v6, Ls8/p;->h:Lcom/android/wm/shell/splitscreen/d;

    invoke-interface {v5, v8}, Lcom/android/wm/shell/splitscreen/d;->z(Lcom/android/wm/shell/splitscreen/g;)V

    :cond_7
    const-string v5, "extra_shell_one_handed"

    invoke-virtual {p1, v5}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v5

    if-nez v5, :cond_8

    move-object v6, v4

    goto :goto_2

    :cond_8
    const-string v6, "com.android.wm.shell.onehanded.IOneHanded"

    invoke-interface {v5, v6}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v6

    if-eqz v6, :cond_9

    instance-of v7, v6, Le5/d;

    if-eqz v7, :cond_9

    check-cast v6, Le5/d;

    goto :goto_2

    :cond_9
    new-instance v6, Le5/b;

    invoke-direct {v6, v5}, Le5/b;-><init>(Landroid/os/IBinder;)V

    :goto_2
    if-eqz v6, :cond_a

    iget-object v5, p0, Lt8/u;->l:Ls8/b;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_a
    const-string v5, "extra_shell_shell_transitions"

    invoke-virtual {p1, v5}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v5

    if-nez v5, :cond_b

    move-object v6, v4

    goto :goto_3

    :cond_b
    const-string v6, "com.android.wm.shell.transition.IShellTransitions"

    invoke-interface {v5, v6}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v6

    if-eqz v6, :cond_c

    instance-of v7, v6, Lh5/c;

    if-eqz v7, :cond_c

    check-cast v6, Lh5/c;

    goto :goto_3

    :cond_c
    new-instance v6, Lh5/b;

    invoke-direct {v6, v5}, Lh5/b;-><init>(Landroid/os/IBinder;)V

    :goto_3
    if-eqz v6, :cond_d

    iget-object v5, p0, Lt8/u;->m:Lcom/honeyspace/sdk/transition/ShellTransitions;

    invoke-interface {v5, v6}, Lcom/honeyspace/sdk/transition/ShellTransitions;->setProxy(Lh5/c;)V

    :cond_d
    const-string v5, "extra_shell_starting_window"

    invoke-virtual {p1, v5}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v5

    if-nez v5, :cond_e

    move-object v6, v4

    goto :goto_4

    :cond_e
    const-string v6, "com.android.wm.shell.startingsurface.IStartingWindow"

    invoke-interface {v5, v6}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v6

    if-eqz v6, :cond_f

    instance-of v7, v6, Lcom/android/wm/shell/startingsurface/d;

    if-eqz v7, :cond_f

    check-cast v6, Lcom/android/wm/shell/startingsurface/d;

    goto :goto_4

    :cond_f
    new-instance v6, Lcom/android/wm/shell/startingsurface/b;

    invoke-direct {v6, v5}, Lcom/android/wm/shell/startingsurface/b;-><init>(Landroid/os/IBinder;)V

    :goto_4
    if-eqz v6, :cond_10

    iget-object v5, p0, Lt8/u;->n:Ls8/q;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object v6, v5, Ls8/q;->e:Lcom/android/wm/shell/startingsurface/d;

    :cond_10
    const-string v5, "unlock_animation"

    invoke-virtual {p1, v5}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v5

    invoke-static {v5}, Lcom/android/systemui/shared/system/smartspace/ISysuiUnlockAnimationController$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/systemui/shared/system/smartspace/ISysuiUnlockAnimationController;

    move-result-object v5

    if-eqz v5, :cond_11

    iget-object v6, p0, Lt8/u;->o:Ls8/s;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object v5, v6, Ls8/s;->e:Lcom/android/systemui/shared/system/smartspace/ISysuiUnlockAnimationController;

    :cond_11
    const-string v5, "extra_shell_recent_tasks"

    invoke-virtual {p1, v5}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v5

    if-nez v5, :cond_12

    move-object v6, v4

    goto :goto_5

    :cond_12
    const-string v6, "com.android.wm.shell.recents.IRecentTasks"

    invoke-interface {v5, v6}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v6

    if-eqz v6, :cond_13

    instance-of v7, v6, Lg5/d;

    if-eqz v7, :cond_13

    check-cast v6, Lg5/d;

    goto :goto_5

    :cond_13
    new-instance v6, Lg5/b;

    invoke-direct {v6, v5}, Lg5/b;-><init>(Landroid/os/IBinder;)V

    :goto_5
    if-eqz v6, :cond_14

    iget-object v5, p0, Lt8/u;->p:Ls8/k;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v7, v5, Ls8/k;->h:Lg5/d;

    iget-object v8, v5, Ls8/k;->l:Ls8/h;

    invoke-interface {v7, v8}, Lg5/d;->F(Lg5/g;)V

    iput-object v6, v5, Ls8/k;->h:Lg5/d;

    invoke-interface {v6, v8}, Lg5/d;->y(Lg5/g;)V

    iget-object v6, v5, Ls8/k;->h:Lg5/d;

    iget-object v5, v5, Ls8/k;->n:Ls8/j;

    invoke-interface {v6, v5}, Lg5/d;->d(Lg5/j;)V

    :cond_14
    const-string v5, "extra_shell_back_animation"

    invoke-virtual {p1, v5}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p1

    if-nez p1, :cond_15

    move-object v5, v4

    goto :goto_6

    :cond_15
    const-string v5, "com.android.wm.shell.back.IBackAnimation"

    invoke-interface {p1, v5}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v5

    if-eqz v5, :cond_16

    instance-of v6, v5, Lb5/d;

    if-eqz v6, :cond_16

    check-cast v5, Lb5/d;

    goto :goto_6

    :cond_16
    new-instance v5, Lb5/b;

    invoke-direct {v5, p1}, Lb5/b;-><init>(Landroid/os/IBinder;)V

    :goto_6
    if-eqz v5, :cond_17

    iget-object p1, p0, Lt8/u;->q:Ls8/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_17
    const-string p1, "linkToDeath"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v0}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    if-eqz p1, :cond_18

    invoke-interface {p1, v3, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    :cond_18
    iget-object v5, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v6, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v7, 0x0

    new-instance v8, Lt8/i;

    invoke-direct {v8, p0, v4}, Lt8/i;-><init>(Lt8/u;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x2

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onNavButtonsDarkIntensityChanged(F)V
    .locals 6

    iget-object v0, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lt8/j;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Lt8/j;-><init>(Lt8/u;FLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onNavigationBarSurface(Landroid/view/SurfaceControl;)V
    .locals 0

    const-string p1, "onNavigationBarSurface: Not yet implemented"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final onNumberOfVisibleFgsChanged(I)V
    .locals 6

    iget-object v0, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lt8/k;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Lt8/k;-><init>(Lt8/u;ILkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onOverviewHidden(ZZ)V
    .locals 7

    const-string v0, "onOverviewHidden"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lt8/l;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, p2, v0}, Lt8/l;-><init>(Lt8/u;ZZLkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onOverviewShown(Z)V
    .locals 7

    const-string v0, "onOverviewShown"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lt8/m;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lt8/m;-><init>(Lt8/u;ZLkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onOverviewToggle()V
    .locals 7

    const-string v0, "onOverviewToggle"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lt8/n;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lt8/n;-><init>(Lt8/u;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onQuickScrubEnd()V
    .locals 6

    iget-object v0, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lt8/o;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lt8/o;-><init>(Lt8/u;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onQuickScrubStart()V
    .locals 6

    iget-object v0, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lt8/p;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lt8/p;-><init>(Lt8/u;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onRotationProposal(IZ)V
    .locals 6

    iget-object v0, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lt8/q;

    const/4 v4, 0x0

    invoke-direct {v3, p1, p0, v4, p2}, Lt8/q;-><init>(ILt8/u;Lkotlin/coroutines/Continuation;Z)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onScreenTurnedOn()V
    .locals 1

    const-string v0, "onScreenTurnedOn: Not yet implemented"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final onScreenTurningOff()V
    .locals 7

    const-string v0, "onScreenTurningOff"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lt8/r;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lt8/r;-><init>(Lt8/u;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onScreenTurningOn()V
    .locals 1

    const-string v0, "onScreenTurningOn: Not yet implemented"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final onSystemBarAttributesChanged(II)V
    .locals 6

    iget-object v0, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lt8/s;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, p2, v4}, Lt8/s;-><init>(Lt8/u;IILkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onSystemUiStateChanged(J)V
    .locals 6

    iget-object v0, p0, Lt8/u;->e:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lt8/u;->h:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lt8/t;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, p2, v4}, Lt8/t;-><init>(Lt8/u;JLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final onTaskbarToggled()V
    .locals 1

    const-string v0, "onTaskbarToggled: Not yet implemented"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method
