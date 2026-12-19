.class public final Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomescreenPot$setUiLifecycleObserver$1;
.super Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;
.source "SourceFile"


# instance fields
.field public final synthetic e:Lxb/m0;


# direct methods
.method public constructor <init>(Lxb/m0;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomescreenPot$setUiLifecycleObserver$1;->e:Lxb/m0;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDestroy(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 4

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomescreenPot$setUiLifecycleObserver$1;->e:Lxb/m0;

    iget-object p1, p0, Lxb/m0;->x:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->f()V

    iget-object p1, p0, Lxb/m0;->B:Lvb/a;

    if-eqz p1, :cond_1

    :try_start_0
    iget-boolean v1, p1, Lc6/b;->q:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p1, Lc6/b;->j:Lq0/c;

    const-string v2, "detachedFromWindow"

    invoke-virtual {v1, v2}, Lq0/c;->a(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lc6/b;->c(Landroid/view/WindowManager$LayoutParams;)V

    :goto_0
    sget-object v1, Lmm/n;->a:Lmm/n;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    invoke-static {v1}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object v1

    :goto_1
    invoke-static {v1}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error while onDetachFromWindow : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    iput-object v0, p0, Lxb/m0;->B:Lvb/a;

    return-void

    :cond_2
    const-string p0, "homeView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final onPause(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 6

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomescreenPot$setUiLifecycleObserver$1;->e:Lxb/m0;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iget-object v1, p0, Lxb/m0;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 p1, 0x0

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    new-instance v3, Lxb/c0;

    invoke-direct {v3, p0, p1}, Lxb/c0;-><init>(Lxb/m0;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_0
    const-string p0, "defaultDispatcher"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1
.end method

.method public final onResume(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 6

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomescreenPot$setUiLifecycleObserver$1;->e:Lxb/m0;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iget-object v1, p0, Lxb/m0;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 p1, 0x0

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    new-instance v3, Lxb/d0;

    invoke-direct {v3, p0, p1}, Lxb/d0;-><init>(Lxb/m0;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_0
    const-string p0, "defaultDispatcher"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1
.end method

.method public final onStart(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 6

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomescreenPot$setUiLifecycleObserver$1;->e:Lxb/m0;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iget-object v1, p0, Lxb/m0;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 p1, 0x0

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    new-instance v3, Lxb/e0;

    invoke-direct {v3, p0, p1}, Lxb/e0;-><init>(Lxb/m0;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_0
    const-string p0, "defaultDispatcher"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1
.end method

.method public final onStop(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 6

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomescreenPot$setUiLifecycleObserver$1;->e:Lxb/m0;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iget-object v1, p0, Lxb/m0;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 p1, 0x0

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    new-instance v3, Lxb/f0;

    invoke-direct {v3, p0, p1}, Lxb/f0;-><init>(Lxb/m0;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_0
    const-string p0, "defaultDispatcher"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1
.end method
