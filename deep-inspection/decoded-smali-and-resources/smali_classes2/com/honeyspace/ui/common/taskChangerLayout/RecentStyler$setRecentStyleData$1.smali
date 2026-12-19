.class final Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->setRecentStyleData(Lkotlinx/coroutines/flow/MutableStateFlow;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;)V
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
    c = "com.honeyspace.ui.common.taskChangerLayout.RecentStyler$setRecentStyleData$1"
    f = "RecentStyler.kt"
    i = {}
    l = {
        0x68
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $dataFlow:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;",
            ">;"
        }
    .end annotation
.end field

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/flow/MutableStateFlow;Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;",
            ">;",
            "Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;",
            "Landroid/content/Context;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;->$dataFlow:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    iput-object p3, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;->$context:Landroid/content/Context;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;->$dataFlow:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;->$context:Landroid/content/Context;

    invoke-direct {p1, v0, v1, p0, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;-><init>(Lkotlinx/coroutines/flow/MutableStateFlow;Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;->$dataFlow:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    iget-object v3, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;->$context:Landroid/content/Context;

    invoke-static {v1, v3}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->access$getRecentStyleData(Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;Landroid/content/Context;)Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    move-result-object v1

    iput v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$setRecentStyleData$1;->label:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
