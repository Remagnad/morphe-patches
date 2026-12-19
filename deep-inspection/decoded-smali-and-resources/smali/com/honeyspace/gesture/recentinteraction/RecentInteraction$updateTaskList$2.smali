.class final Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->updateTaskList(Ljava/util/List;ZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.honeyspace.gesture.recentinteraction.RecentInteraction$updateTaskList$2"
    f = "RecentInteraction.kt"
    i = {}
    l = {
        0xaa
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $enterFromHomeQuickSwitch:Z

.field final synthetic $homeIsOnTop:Z

.field final synthetic $taskList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/util/GroupTask;",
            ">;"
        }
    .end annotation
.end field

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;ZZLjava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;",
            "ZZ",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/util/GroupTask;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->this$0:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    iput-boolean p2, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->$homeIsOnTop:Z

    iput-boolean p3, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->$enterFromHomeQuickSwitch:Z

    iput-object p4, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->$taskList:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance p1, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;

    iget-object v1, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->this$0:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    iget-boolean v2, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->$homeIsOnTop:Z

    iget-boolean v3, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->$enterFromHomeQuickSwitch:Z

    iget-object v4, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->$taskList:Ljava/util/List;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;-><init>(Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;ZZLjava/util/List;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->label:I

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

    iget-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->this$0:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    iget-boolean v1, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->$homeIsOnTop:Z

    iget-boolean v3, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->$enterFromHomeQuickSwitch:Z

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "InitBeforeEnter: homeIsOnTop="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", homeQuickswitch="

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->this$0:Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    invoke-static {p1}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->access$gestureMoveEvent(Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    if-eqz p1, :cond_3

    new-instance v1, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->$taskList:Ljava/util/List;

    iget-boolean v6, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->$homeIsOnTop:Z

    iget-boolean v7, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->$enterFromHomeQuickSwitch:Z

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x20

    const/4 v11, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v11}, Lcom/honeyspace/sdk/source/entity/InitBeforeEnter;-><init>(ZLjava/util/List;ZZZZILkotlin/jvm/internal/f;)V

    iput v2, p0, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction$updateTaskList$2;->label:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method
