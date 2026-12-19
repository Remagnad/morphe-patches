.class final Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$startTaskBar$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;->startTaskBar()V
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
    c = "com.honeyspace.ui.common.taskbar.HotseatAndTaskbarSALoggingHelper$startTaskBar$1"
    f = "HotseatAndTaskbarSALoggingHelper.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$startTaskBar$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$startTaskBar$1;->this$0:Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1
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

    new-instance v0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$startTaskBar$1;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$startTaskBar$1;->this$0:Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$startTaskBar$1;-><init>(Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$startTaskBar$1;->L$0:Ljava/lang/Object;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/time/LocalDateTime;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$startTaskBar$1;->invoke(Ljava/time/LocalDateTime;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Ljava/time/LocalDateTime;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/LocalDateTime;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$startTaskBar$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$startTaskBar$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$startTaskBar$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$startTaskBar$1;->label:I

    if-nez v0, :cond_2

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$startTaskBar$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/time/LocalDateTime;

    sget-object v0, Lmm/n;->a:Lmm/n;

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$startTaskBar$1;->this$0:Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;

    const-string v2, "9001"

    invoke-static {v1}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;->access$getTaskbarOnOffAndStyle$p(Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;->insertStatusLog$default(Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Object;)V

    iget-object v7, p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$startTaskBar$1;->this$0:Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;

    const-string v8, "9008"

    invoke-static {v7}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;->access$getShowHideTaskbar$p(Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x4

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;->insertStatusLog$default(Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Object;)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$startTaskBar$1;->this$0:Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;

    const-string v2, "9009"

    invoke-static {v1}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;->access$getRecentAppsInTaskbar$p(Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;->insertStatusLog$default(Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$startTaskBar$1;->this$0:Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;

    invoke-static {p1}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;->access$getNaviTypeHotseatRecent$p(Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "9010"

    const/4 v3, -0x1

    invoke-static {p1, v2, v3, v1}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;->access$insertStatusLog(Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;Ljava/lang/String;ILjava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$startTaskBar$1;->this$0:Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;

    invoke-static {p0}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;->access$getInsertTaskbarLogging$p(Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;)Lum/a;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_1
    return-object v0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
