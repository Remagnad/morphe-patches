.class final Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/i;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Lcom/honeyspace/sdk/HoneyFactory;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;Lcom/honeyspace/ui/common/taskbar/TaskbarInsetController;Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/common/utils/ClassicDexModeHelper;Lcom/honeyspace/sdk/source/OverviewEventSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/ui/common/tips/TaskbarStashTips;Lcom/honeyspace/ui/common/util/TaskbarUtil;Lcom/honeyspace/common/utils/BroadcastDispatcher;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/i;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.ui.common.taskbar.TaskbarControllerImpl$taskbarStyleInfo$1"
    f = "TaskbarControllerImpl.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field synthetic L$0:Ljava/lang/Object;

.field synthetic Z$0:Z

.field synthetic Z$1:Z

.field synthetic Z$2:Z

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;

    const/4 p1, 0x6

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    move-object v3, p3

    check-cast v3, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    check-cast p4, Ljava/lang/Boolean;

    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    move-object v5, p5

    check-cast v5, Lkotlinx/coroutines/flow/Flow;

    move-object v6, p6

    check-cast v6, Lkotlin/coroutines/Continuation;

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;->invoke(ZZLcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;ZLkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(ZZLcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;ZLkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;",
            "Z",
            "Lkotlinx/coroutines/flow/Flow<",
            "+",
            "Landroid/content/Intent;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyleInfo;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    new-instance p5, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;

    invoke-direct {p5, p0, p6}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lkotlin/coroutines/Continuation;)V

    iput-boolean p1, p5, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;->Z$0:Z

    iput-boolean p2, p5, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;->Z$1:Z

    iput-object p3, p5, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;->L$0:Ljava/lang/Object;

    iput-boolean p4, p5, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;->Z$2:Z

    sget-object p0, Lmm/n;->a:Lmm/n;

    invoke-virtual {p5, p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;->label:I

    if-nez v0, :cond_3

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;->Z$0:Z

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;->Z$1:Z

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    iget-boolean v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;->Z$2:Z

    const/4 v3, 0x0

    if-eqz p1, :cond_0

    sget-object p1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getHOME_SUPPORT_TASKBAR()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v3

    :goto_0
    instance-of v4, v1, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$STANDALONE;

    if-nez v4, :cond_2

    iget-object v4, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;

    invoke-static {v4, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->access$isEnteringStandAloneMode(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$taskbarStyleInfo$1;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;

    invoke-static {p0, p1, v0, v2}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;->access$getTaskbarStyleInfo(Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;ZZZ)Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyleInfo;

    move-result-object p0

    goto :goto_2

    :cond_2
    :goto_1
    new-instance p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyleInfo;

    sget-object p1, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;->NONE:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    invoke-direct {p0, v3, p1, v3}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyleInfo;-><init>(ZLcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;Z)V

    :goto_2
    return-object p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
