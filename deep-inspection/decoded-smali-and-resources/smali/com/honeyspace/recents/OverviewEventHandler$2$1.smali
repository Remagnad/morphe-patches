.class final Lcom/honeyspace/recents/OverviewEventHandler$2$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/recents/OverviewEventHandler$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
.field final synthetic this$0:Lcom/honeyspace/recents/OverviewEventHandler;


# direct methods
.method public constructor <init>(Lcom/honeyspace/recents/OverviewEventHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/recents/OverviewEventHandler$2$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Lcom/honeyspace/sdk/source/entity/GestureEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/source/entity/GestureEvent;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/RecentsAnimation;

    if-eqz p2, :cond_2

    .line 3
    iget-object p2, p0, Lcom/honeyspace/recents/OverviewEventHandler$2$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/RecentsAnimation;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/RecentsAnimation;->getStarted()Z

    move-result p1

    invoke-static {p2, p1}, Lcom/honeyspace/recents/OverviewEventHandler;->access$setRecentsAnimationRunning$p(Lcom/honeyspace/recents/OverviewEventHandler;Z)V

    .line 4
    iget-object p1, p0, Lcom/honeyspace/recents/OverviewEventHandler$2$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p1}, Lcom/honeyspace/recents/OverviewEventHandler;->access$isRecentsAnimationRunning$p(Lcom/honeyspace/recents/OverviewEventHandler;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 5
    iget-object p1, p0, Lcom/honeyspace/recents/OverviewEventHandler$2$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    .line 6
    invoke-static {p1}, Lcom/honeyspace/recents/OverviewEventHandler;->access$getOnRecentAnimationFinishCallback$p(Lcom/honeyspace/recents/OverviewEventHandler;)Lum/a;

    move-result-object p2

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onRecentAnimationFinishCallback: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 7
    invoke-static {p1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 8
    iget-object p1, p0, Lcom/honeyspace/recents/OverviewEventHandler$2$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p1}, Lcom/honeyspace/recents/OverviewEventHandler;->access$getOnRecentAnimationFinishCallback$p(Lcom/honeyspace/recents/OverviewEventHandler;)Lum/a;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    .line 9
    :cond_1
    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler$2$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/honeyspace/recents/OverviewEventHandler;->access$setOnRecentAnimationFinishCallback$p(Lcom/honeyspace/recents/OverviewEventHandler;Lum/a;)V

    .line 10
    :cond_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/GestureEvent;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/recents/OverviewEventHandler$2$1;->emit(Lcom/honeyspace/sdk/source/entity/GestureEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
