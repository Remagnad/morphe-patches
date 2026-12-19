.class final Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$1$1;->this$0:Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(FLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$1$1;->this$0:Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;

    invoke-static {p0}, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;->access$getTaskViewMoveListener$p(Lcom/honeyspace/gesture/presentation/EmptyMessagePanel;)Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/honeyspace/gesture/recentinteraction/TaskViewMoveListener;->homeFadeOutProgress(F)V

    .line 3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/EmptyMessagePanel$1$1;->emit(FLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
