.class final Lcom/honeyspace/gesture/GestureInputHandler$init$4$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/GestureInputHandler$init$4;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
.field final synthetic this$0:Lcom/honeyspace/gesture/GestureInputHandler;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/GestureInputHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/GestureInputHandler$init$4$1;->this$0:Lcom/honeyspace/gesture/GestureInputHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Lcom/honeyspace/sdk/source/entity/OverviewEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/source/entity/OverviewEvent;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$TouchpadSwipeWithThreeFinger;

    if-eqz p2, :cond_1

    .line 3
    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$TouchpadSwipeWithThreeFinger;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$TouchpadSwipeWithThreeFinger;->getDirection()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler$init$4$1;->this$0:Lcom/honeyspace/gesture/GestureInputHandler;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/GestureInputHandler;->access$onTouchpadEventWithThreeFinger(Lcom/honeyspace/gesture/GestureInputHandler;Z)V

    goto :goto_0

    .line 4
    :cond_0
    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler$init$4$1;->this$0:Lcom/honeyspace/gesture/GestureInputHandler;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/GestureInputHandler;->access$onTouchpadEventWithThreeFinger(Lcom/honeyspace/gesture/GestureInputHandler;Z)V

    goto :goto_0

    .line 5
    :cond_1
    instance-of p1, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$ExecuteSearcle;

    if-eqz p1, :cond_2

    .line 6
    iget-object p0, p0, Lcom/honeyspace/gesture/GestureInputHandler$init$4$1;->this$0:Lcom/honeyspace/gesture/GestureInputHandler;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/GestureInputHandler;->getSystemUiProxy()Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->invokeSearcle()V

    .line 7
    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/GestureInputHandler$init$4$1;->emit(Lcom/honeyspace/sdk/source/entity/OverviewEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
