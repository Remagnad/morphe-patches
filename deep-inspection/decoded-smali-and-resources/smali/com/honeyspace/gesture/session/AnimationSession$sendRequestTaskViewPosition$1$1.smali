.class final Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/FlowCollector;"
    }
.end annotation


# instance fields
.field final synthetic $$this$launch:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $isToggle:Z

.field final synthetic $targetTaskAdapterPosition:I

.field final synthetic this$0:Lcom/honeyspace/gesture/session/AnimationSession;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/session/AnimationSession;ZILkotlinx/coroutines/CoroutineScope;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    iput-boolean p2, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1;->$isToggle:Z

    iput p3, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1;->$targetTaskAdapterPosition:I

    iput-object p4, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1;->emit(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final emit(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    iget-object p2, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "toggleRecents recentsActivityStarted: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 3
    iget-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-static {p1}, Lcom/honeyspace/gesture/session/AnimationSession;->access$getRecentInteraction$p(Lcom/honeyspace/gesture/session/AnimationSession;)Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;

    move-result-object p1

    .line 4
    iget-boolean p2, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1;->$isToggle:Z

    .line 5
    iget v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1;->$targetTaskAdapterPosition:I

    .line 6
    invoke-virtual {p1, p2, v0}, Lcom/honeyspace/gesture/recentinteraction/RecentInteraction;->sendRequestTaskViewPositionEvent(ZI)V

    .line 7
    iget-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    .line 8
    new-instance p2, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1$1;

    iget-object v0, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    invoke-direct {p2, v0}, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1$1;-><init>(Ljava/lang/Object;)V

    const-string v0, "Request TaskView position."

    .line 9
    invoke-static {p1, p2, v0}, Lcom/honeyspace/gesture/session/AnimationSession;->access$timeoutStartFinishRecentAnimation(Lcom/honeyspace/gesture/session/AnimationSession;Lum/a;Ljava/lang/String;)V

    .line 10
    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    const/4 p1, 0x1

    const/4 p2, 0x0

    invoke-static {p0, p2, p1, p2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    goto :goto_0

    .line 11
    :cond_0
    iget-object p1, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1;->this$0:Lcom/honeyspace/gesture/session/AnimationSession;

    new-instance p2, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1$2;

    iget-object p0, p0, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1;->$$this$launch:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {p2, p1, p0}, Lcom/honeyspace/gesture/session/AnimationSession$sendRequestTaskViewPosition$1$1$2;-><init>(Lcom/honeyspace/gesture/session/AnimationSession;Lkotlinx/coroutines/CoroutineScope;)V

    const-string p0, "Waiting Recents activity started."

    invoke-static {p1, p2, p0}, Lcom/honeyspace/gesture/session/AnimationSession;->access$timeoutStartFinishRecentAnimation(Lcom/honeyspace/gesture/session/AnimationSession;Lum/a;Ljava/lang/String;)V

    .line 12
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
