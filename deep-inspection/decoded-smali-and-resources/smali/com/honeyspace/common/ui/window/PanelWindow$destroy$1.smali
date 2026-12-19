.class final Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/ui/window/PanelWindow;->destroy()V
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
    c = "com.honeyspace.common.ui.window.PanelWindow$destroy$1"
    f = "PanelWindow.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/honeyspace/common/ui/window/PanelWindow;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/ui/window/PanelWindow;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/ui/window/PanelWindow;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;->this$0:Lcom/honeyspace/common/ui/window/PanelWindow;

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

    new-instance p1, Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;->this$0:Lcom/honeyspace/common/ui/window/PanelWindow;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;-><init>(Lcom/honeyspace/common/ui/window/PanelWindow;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;->label:I

    if-nez v0, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;->this$0:Lcom/honeyspace/common/ui/window/PanelWindow;

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/PanelWindow;->detach()V

    iget-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;->this$0:Lcom/honeyspace/common/ui/window/PanelWindow;

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/PanelWindow;->getRootView()Landroid/view/ViewGroup;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;->this$0:Lcom/honeyspace/common/ui/window/PanelWindow;

    invoke-static {v0}, Lcom/honeyspace/common/ui/window/PanelWindow;->access$getStateChangeListener$p(Lcom/honeyspace/common/ui/window/PanelWindow;)Lcom/honeyspace/common/ui/window/PanelWindow$stateChangeListener$1;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;->this$0:Lcom/honeyspace/common/ui/window/PanelWindow;

    invoke-static {p1}, Lcom/honeyspace/common/ui/window/PanelWindow;->access$getPanelWindowConfigCallback$p(Lcom/honeyspace/common/ui/window/PanelWindow;)Lcom/honeyspace/common/ui/window/PanelWindow$panelWindowConfigCallback$1;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    iget-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;->this$0:Lcom/honeyspace/common/ui/window/PanelWindow;

    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/PanelWindow;->onDestroy()V

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow$destroy$1;->this$0:Lcom/honeyspace/common/ui/window/PanelWindow;

    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_DESTROY:Landroidx/lifecycle/Lifecycle$Event;

    invoke-static {p0, p1}, Lcom/honeyspace/common/ui/window/PanelWindow;->access$setLifecycle(Lcom/honeyspace/common/ui/window/PanelWindow;Landroidx/lifecycle/Lifecycle$Event;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
