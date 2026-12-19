.class public final Lue/d1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

.field public final synthetic i:Lcom/android/systemui/shared/recents/model/Task;

.field public final synthetic j:Landroid/app/ActivityOptions;

.field public final synthetic k:Ljava/lang/Runnable;

.field public final synthetic l:Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/android/systemui/shared/recents/model/Task;Landroid/app/ActivityOptions;Ljava/lang/Runnable;Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lue/d1;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iput-object p2, p0, Lue/d1;->i:Lcom/android/systemui/shared/recents/model/Task;

    iput-object p3, p0, Lue/d1;->j:Landroid/app/ActivityOptions;

    iput-object p4, p0, Lue/d1;->k:Ljava/lang/Runnable;

    iput-object p5, p0, Lue/d1;->l:Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance p1, Lue/d1;

    iget-object v1, p0, Lue/d1;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-object v2, p0, Lue/d1;->i:Lcom/android/systemui/shared/recents/model/Task;

    iget-object v3, p0, Lue/d1;->j:Landroid/app/ActivityOptions;

    iget-object v4, p0, Lue/d1;->k:Ljava/lang/Runnable;

    iget-object v5, p0, Lue/d1;->l:Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-object v0, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lue/d1;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/android/systemui/shared/recents/model/Task;Landroid/app/ActivityOptions;Ljava/lang/Runnable;Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lue/d1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lue/d1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lue/d1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lue/d1;->e:I

    iget-object v2, p0, Lue/d1;->i:Lcom/android/systemui/shared/recents/model/Task;

    const/4 v3, 0x2

    const/4 v4, 0x1

    iget-object v5, p0, Lue/d1;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, v5, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->j:Lcom/honeyspace/sdk/HoneySystemController;

    iget-object v1, v2, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    const-string v6, "task.key"

    invoke-static {v1, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v6, p0, Lue/d1;->j:Landroid/app/ActivityOptions;

    invoke-interface {p1, v1, v6}, Lcom/honeyspace/sdk/HoneySystemController;->startActivityFromRecents(Lcom/android/systemui/shared/recents/model/Task$TaskKey;Landroid/app/ActivityOptions;)Z

    move-result v8

    iget-object p1, v5, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->k:Lkotlinx/coroutines/CoroutineDispatcher;

    new-instance v1, Lue/c1;

    iget-object v9, p0, Lue/d1;->k:Ljava/lang/Runnable;

    iget-object v10, p0, Lue/d1;->i:Lcom/android/systemui/shared/recents/model/Task;

    iget-object v11, p0, Lue/d1;->l:Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    const/4 v12, 0x0

    move-object v7, v1

    invoke-direct/range {v7 .. v12}, Lue/c1;-><init>(ZLjava/lang/Runnable;Lcom/android/systemui/shared/recents/model/Task;Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;Lkotlin/coroutines/Continuation;)V

    iput v4, p0, Lue/d1;->e:I

    invoke-static {p1, v1, p0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    iget-object p1, v5, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->p:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "PredictionSuggestedAppsLaunch"

    invoke-static {p1, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object v1, v2, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {v1}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    const-string v2, "task.key.component"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput v3, p0, Lue/d1;->e:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
