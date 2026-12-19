.class final Lcom/honeyspace/common/utils/TaskChangerSource$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/TaskChangerSource;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/utils/UserUnlockSource;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/e;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.common.utils.TaskChangerSource$2"
    f = "TaskChangerSource.kt"
    i = {}
    l = {
        0xa1,
        0x4c
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/honeyspace/common/utils/TaskChangerSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/utils/TaskChangerSource;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/utils/TaskChangerSource;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/common/utils/TaskChangerSource$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/utils/TaskChangerSource$2;->this$0:Lcom/honeyspace/common/utils/TaskChangerSource;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    new-instance p1, Lcom/honeyspace/common/utils/TaskChangerSource$2;

    iget-object p0, p0, Lcom/honeyspace/common/utils/TaskChangerSource$2;->this$0:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/common/utils/TaskChangerSource$2;-><init>(Lcom/honeyspace/common/utils/TaskChangerSource;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/utils/TaskChangerSource$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/utils/TaskChangerSource$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/TaskChangerSource$2;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/TaskChangerSource$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/common/utils/TaskChangerSource$2;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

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

    iget-object p1, p0, Lcom/honeyspace/common/utils/TaskChangerSource$2;->this$0:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-static {p1}, Lcom/honeyspace/common/utils/TaskChangerSource;->access$getUserUnlockSource$p(Lcom/honeyspace/common/utils/TaskChangerSource;)Lcom/honeyspace/common/utils/UserUnlockSource;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/UserUnlockSource;->getUserUnlocked()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/common/utils/UserUnlockSource$awaitUserUnlocked$2;

    invoke-direct {v1, v2}, Lcom/honeyspace/common/utils/UserUnlockSource$awaitUserUnlocked$2;-><init>(Lkotlin/coroutines/Continuation;)V

    iput v4, p0, Lcom/honeyspace/common/utils/TaskChangerSource$2;->label:I

    invoke-static {p1, v1, p0}, Lkotlinx/coroutines/flow/FlowKt;->first(Lkotlinx/coroutines/flow/Flow;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/honeyspace/common/utils/TaskChangerSource$2;->this$0:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-static {p1}, Lcom/honeyspace/common/utils/TaskChangerSource;->access$getHomeUpEnabled$p(Lcom/honeyspace/common/utils/TaskChangerSource;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    iget-object p1, p0, Lcom/honeyspace/common/utils/TaskChangerSource$2;->this$0:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/TaskChangerSource;->getTaskChanger()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v5

    iget-object p1, p0, Lcom/honeyspace/common/utils/TaskChangerSource$2;->this$0:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/TaskChangerSource;->getOverlayWindow()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v6

    iget-object p1, p0, Lcom/honeyspace/common/utils/TaskChangerSource$2;->this$0:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/TaskChangerSource;->getGestureSensitivity()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v7

    iget-object p1, p0, Lcom/honeyspace/common/utils/TaskChangerSource$2;->this$0:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/TaskChangerSource;->getGestureSensitivitySetting()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v8

    new-instance v9, Lcom/honeyspace/common/utils/TaskChangerSource$2$1;

    iget-object p1, p0, Lcom/honeyspace/common/utils/TaskChangerSource$2;->this$0:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-direct {v9, p1, v2}, Lcom/honeyspace/common/utils/TaskChangerSource$2$1;-><init>(Lcom/honeyspace/common/utils/TaskChangerSource;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/flow/FlowKt;->combine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lum/i;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/common/utils/TaskChangerSource$2$2;

    iget-object v2, p0, Lcom/honeyspace/common/utils/TaskChangerSource$2;->this$0:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-direct {v1, v2}, Lcom/honeyspace/common/utils/TaskChangerSource$2$2;-><init>(Lcom/honeyspace/common/utils/TaskChangerSource;)V

    iput v3, p0, Lcom/honeyspace/common/utils/TaskChangerSource$2;->label:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
