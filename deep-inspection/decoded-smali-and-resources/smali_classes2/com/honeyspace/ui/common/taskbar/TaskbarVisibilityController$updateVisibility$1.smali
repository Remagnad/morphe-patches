.class final Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->updateVisibility(ZJ)V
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
    c = "com.honeyspace.ui.common.taskbar.TaskbarVisibilityController$updateVisibility$1"
    f = "TaskbarVisibilityController.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0xb5
    }
    m = "invokeSuspend"
    n = {
        "oldState",
        "appPicker"
    }
    s = {
        "I$0",
        "Z$0"
    }
.end annotation


# instance fields
.field final synthetic $delay:J

.field final synthetic $isLauncherPackage:Z

.field I$0:I

.field Z$0:Z

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;JZLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;",
            "JZ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    iput-wide p2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->$delay:J

    iput-boolean p4, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->$isLauncherPackage:Z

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

    new-instance p1, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    iget-wide v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->$delay:J

    iget-boolean v4, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->$isLauncherPackage:Z

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;JZLkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->Z$0:Z

    iget v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->I$0:I

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskState()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v1

    sget-object p1, Lcom/honeyspace/common/utils/AppPickerUtils;->INSTANCE:Lcom/honeyspace/common/utils/AppPickerUtils;

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/AppPickerUtils;->isAppsPickerOpened()Z

    move-result p1

    iget-object v4, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getNeedToHide()Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskState()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_2
    iget-wide v4, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->$delay:J

    iput v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->I$0:I

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->Z$0:Z

    iput v3, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->label:I

    invoke-static {v4, v5, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_3

    return-object v0

    :cond_3
    move v0, p1

    :goto_0
    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$isDock(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskState()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_3

    :cond_4
    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$isResume(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_5

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->$isLauncherPackage:Z

    if-eqz p1, :cond_6

    :cond_5
    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$isMinusOnePage$p(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Z

    move-result p1

    if-nez p1, :cond_6

    move p1, v3

    goto :goto_1

    :cond_6
    move p1, v2

    :goto_1
    if-nez p1, :cond_8

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$isRecent(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_8

    if-eqz v0, :cond_7

    goto :goto_2

    :cond_7
    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskState()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_3

    :cond_8
    :goto_2
    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskState()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :goto_3
    move p1, v0

    :goto_4
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    iget-wide v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->$delay:J

    invoke-static {v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$isDock(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Z

    move-result v4

    iget-object v5, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getNeedToHide()Z

    move-result v5

    iget-object v6, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {v6}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$getNeedToHideFlag$p(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Z

    move-result v6

    iget-object v7, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {v7}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$isResume(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Ljava/lang/Boolean;

    move-result-object v7

    iget-object v8, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {v8}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$isRecent(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Ljava/lang/Boolean;

    move-result-object v8

    iget-object v9, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {v9}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$isMinusOnePage$p(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Z

    move-result v9

    iget-boolean v10, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->$isLauncherPackage:Z

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskState()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "updateVisibility("

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ") isDock:"

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " needToHide:"

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " hideFlag:"

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " launcher:"

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " recent:"

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " minus:"

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " homePackage:"

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " AppPicker:"

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " :: state "

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " -> "

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
