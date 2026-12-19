.class final Lcom/honeyspace/gesture/presentation/GestureTaskListView$2$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/presentation/GestureTaskListView$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
.field final synthetic this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$2$2;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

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

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView$2$2;->emit(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final emit(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8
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
    iget-object p2, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$2$2;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p2}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$isTouchMoving$p(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)Z

    move-result p2

    sget-object v0, Lmm/n;->a:Lmm/n;

    if-eqz p2, :cond_0

    return-object v0

    :cond_0
    if-eqz p1, :cond_1

    .line 3
    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$2$2;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p0}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->access$onScrollEnd(Lcom/honeyspace/gesture/presentation/GestureTaskListView;)V

    goto :goto_0

    .line 4
    :cond_1
    iget-object v1, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$2$2;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getScale(Landroid/view/View;)F

    move-result v2

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/GestureTaskListView$2$2;->this$0:Lcom/honeyspace/gesture/presentation/GestureTaskListView;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getScale(Landroid/view/View;)F

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/gesture/presentation/GestureTaskListView;->updateLeashWithRunningTaskView$default(Lcom/honeyspace/gesture/presentation/GestureTaskListView;FFFZILjava/lang/Object;)V

    :goto_0
    return-object v0
.end method
