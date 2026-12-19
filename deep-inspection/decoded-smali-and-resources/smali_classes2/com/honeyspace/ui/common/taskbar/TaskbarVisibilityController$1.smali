.class final Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/f;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/f;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.ui.common.taskbar.TaskbarVisibilityController$1"
    f = "TaskbarVisibilityController.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field synthetic Z$0:Z

.field synthetic Z$1:Z

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    check-cast p3, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;->invoke(ZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(ZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    new-instance v0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-direct {v0, p0, p3}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;Lkotlin/coroutines/Continuation;)V

    iput-boolean p1, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;->Z$0:Z

    iput-boolean p2, v0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;->Z$1:Z

    sget-object p0, Lmm/n;->a:Lmm/n;

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;->label:I

    if-nez v0, :cond_7

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;->Z$0:Z

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;->Z$1:Z

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "launcher showing: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " recent showing: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$initMinusOnePage(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)V

    sget-object v1, Lmm/n;->a:Lmm/n;

    if-nez p1, :cond_0

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {v2}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$isGestureTransition$p(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_0
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez p1, :cond_2

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move p1, v2

    goto :goto_1

    :cond_2
    :goto_0
    move p1, v3

    :goto_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskState()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-ne v0, v3, :cond_3

    move v2, v3

    :cond_3
    if-eq p1, v2, :cond_4

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$isDock(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Z

    move-result p1

    if-eqz p1, :cond_6

    :cond_4
    iget-object v4, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    const/4 v5, 0x0

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskState()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    if-ne p0, v3, :cond_5

    const-wide/16 p0, 0x64

    goto :goto_2

    :cond_5
    const-wide/16 p0, 0xfa

    :goto_2
    move-wide v6, p0

    const/4 v8, 0x1

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->updateVisibility$default(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;ZJILjava/lang/Object;)V

    :cond_6
    return-object v1

    :cond_7
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
