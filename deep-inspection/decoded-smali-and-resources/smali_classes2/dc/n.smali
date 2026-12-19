.class public final Ldc/n;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:[Ljava/lang/Object;

.field public h:Ldc/r;

.field public i:I

.field public j:I

.field public k:I

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Ldc/r;


# direct methods
.method public constructor <init>(Ldc/r;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ldc/n;->m:Ldc/r;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Ldc/n;

    iget-object p0, p0, Ldc/n;->m:Ldc/r;

    invoke-direct {v0, p0, p2}, Ldc/n;-><init>(Ldc/r;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Ldc/n;->l:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ldc/n;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ldc/n;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ldc/n;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Ldc/n;->k:I

    const/4 v2, 0x4

    const/4 v3, 0x2

    const/4 v4, 0x3

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v1, :cond_4

    if-eq v1, v5, :cond_3

    if-eq v1, v3, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-object v1, p0, Ldc/n;->l:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/flow/FlowCollector;

    :try_start_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1

    goto/16 :goto_4

    :cond_2
    iget v1, p0, Ldc/n;->j:I

    iget v6, p0, Ldc/n;->i:I

    iget-object v8, p0, Ldc/n;->h:Ldc/r;

    iget-object v9, p0, Ldc/n;->e:[Ljava/lang/Object;

    iget-object v10, p0, Ldc/n;->l:Ljava/lang/Object;

    check-cast v10, Lkotlinx/coroutines/flow/FlowCollector;

    :try_start_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_2

    :catch_0
    move-exception p1

    goto/16 :goto_3

    :cond_3
    iget-object v1, p0, Ldc/n;->l:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/flow/FlowCollector;

    :try_start_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :cond_4
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Ldc/n;->l:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Lkotlinx/coroutines/flow/FlowCollector;

    :try_start_3
    sget-object p1, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-static {p1, v6, v6, v4, v7}, Lcom/honeyspace/ui/common/Outcome$Companion;->start$default(Lcom/honeyspace/ui/common/Outcome$Companion;IZILjava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object p1

    iput-object v1, p0, Ldc/n;->l:Ljava/lang/Object;

    iput v5, p0, Ldc/n;->k:I

    invoke-interface {v1, p1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_0
    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object p1

    const v8, 0x7fffffff

    const/4 v9, -0x1

    invoke-virtual {p1, v8, v6, v9}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getRunningTasks(IZI)[Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object p1

    const-string v8, "getInstance().getRunning\u2026LID_DISPLAY\n            )"

    invoke-static {p1, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v8, p0, Ldc/n;->m:Ldc/r;

    array-length v9, p1
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_1

    move-object v10, v1

    move v1, v9

    move-object v9, p1

    :goto_1
    if-ge v6, v1, :cond_7

    :try_start_4
    aget-object p1, v9, v6

    check-cast p1, Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v11, p1, Landroid/app/ActivityManager$RunningTaskInfo;->baseIntent:Landroid/content/Intent;

    invoke-virtual {v11}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v11

    if-eqz v11, :cond_6

    iget-object v11, v8, Ldc/r;->j:Lcom/honeyspace/common/reflection/UserManagerReflection;

    invoke-static {p1}, Lcom/honeyspace/common/reflection/RunningTaskInfoExtensionKt;->getUserId(Landroid/app/ActivityManager$RunningTaskInfo;)I

    move-result v12

    invoke-virtual {v11, v12}, Lcom/honeyspace/common/reflection/UserManagerReflection;->isSecondaryorGuestUser(I)Z

    move-result v11

    if-nez v11, :cond_6

    sget-object v11, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-virtual {v8, p1}, Ldc/r;->c(Landroid/app/ActivityManager$RunningTaskInfo;)Lyc/g;

    move-result-object p1

    invoke-virtual {v11, p1}, Lcom/honeyspace/ui/common/Outcome$Companion;->loading(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object p1

    iput-object v10, p0, Ldc/n;->l:Ljava/lang/Object;

    iput-object v9, p0, Ldc/n;->e:[Ljava/lang/Object;

    iput-object v8, p0, Ldc/n;->h:Ldc/r;

    iput v6, p0, Ldc/n;->i:I

    iput v1, p0, Ldc/n;->j:I

    iput v3, p0, Ldc/n;->k:I

    invoke-interface {v10, p1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    return-object v0

    :cond_6
    :goto_2
    add-int/2addr v6, v5

    goto :goto_1

    :cond_7
    sget-object p1, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-virtual {p1, v7}, Lcom/honeyspace/ui/common/Outcome$Companion;->success(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object p1

    iput-object v10, p0, Ldc/n;->l:Ljava/lang/Object;

    iput-object v7, p0, Ldc/n;->e:[Ljava/lang/Object;

    iput-object v7, p0, Ldc/n;->h:Ldc/r;

    iput v4, p0, Ldc/n;->k:I

    invoke-interface {v10, p1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_4} :catch_0

    if-ne p0, v0, :cond_8

    return-object v0

    :catch_1
    move-exception p1

    move-object v10, v1

    :goto_3
    iget-object v1, p0, Ldc/n;->m:Ldc/r;

    const-string v3, "Failed to get current tasks"

    invoke-static {v1, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v1, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-virtual {v1, p1}, Lcom/honeyspace/ui/common/Outcome$Companion;->failure(Ljava/lang/Throwable;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object p1

    iput-object v7, p0, Ldc/n;->l:Ljava/lang/Object;

    iput-object v7, p0, Ldc/n;->e:[Ljava/lang/Object;

    iput-object v7, p0, Ldc/n;->h:Ldc/r;

    iput v2, p0, Ldc/n;->k:I

    invoke-interface {v10, p1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_8

    return-object v0

    :cond_8
    :goto_4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
