.class public final Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
.field final synthetic $$this$flow:Lkotlinx/coroutines/flow/FlowCollector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/FlowCollector<",
            "Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$State;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/flow/FlowCollector;Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V
    .locals 0

    iput-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1;->$$this$flow:Lkotlinx/coroutines/flow/FlowCollector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1$1;

    iget v1, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1$1;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1$1;-><init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1;->$$this$flow:Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    new-instance v2, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$State;

    const/4 v4, 0x0

    if-eqz p1, :cond_3

    move p1, v3

    goto :goto_1

    :cond_3
    move p1, v4

    :goto_1
    iget-object v5, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {v5}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getScale(Landroid/view/View;)F

    move-result v5

    const v6, 0x3f75c28f    # 0.96f

    cmpl-float v5, v5, v6

    if-gtz v5, :cond_4

    iget-object v5, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {v5}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$isHomeQuickSwitch$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Z

    move-result v5

    if-eqz v5, :cond_5

    :cond_4
    move v4, v3

    :cond_5
    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$isTouchMoving$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Z

    move-result p0

    invoke-direct {v2, p1, v4, p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$State;-><init>(ZZZ)V

    iput v3, v0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$1$invokeSuspend$$inlined$transform$1$1$1;->label:I

    invoke-interface {p2, v2, v0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_6

    return-object v1

    :cond_6
    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
