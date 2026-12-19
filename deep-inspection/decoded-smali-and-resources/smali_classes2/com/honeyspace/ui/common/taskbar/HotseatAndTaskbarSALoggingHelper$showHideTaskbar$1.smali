.class final Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/i;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/common/log/SALogging;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/NavigationModeSource;)V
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
    c = "com.honeyspace.ui.common.taskbar.HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1"
    f = "HotseatAndTaskbarSALoggingHelper.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field synthetic L$0:Ljava/lang/Object;

.field synthetic L$1:Ljava/lang/Object;

.field synthetic L$2:Ljava/lang/Object;

.field synthetic L$3:Ljava/lang/Object;

.field synthetic Z$0:Z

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
            "Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;->this$0:Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;

    const/4 p1, 0x6

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Lcom/honeyspace/sdk/NaviMode;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Lcom/honeyspace/sdk/NaviMode;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    new-instance v0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;->this$0:Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;

    invoke-direct {v0, p0, p6}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;-><init>(Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;->L$0:Ljava/lang/Object;

    iput-object p2, v0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;->L$1:Ljava/lang/Object;

    iput-object p3, v0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;->L$2:Ljava/lang/Object;

    iput-object p4, v0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;->L$3:Ljava/lang/Object;

    iput-boolean p5, v0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;->Z$0:Z

    sget-object p0, Lmm/n;->a:Lmm/n;

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2
    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Ljava/lang/Integer;

    check-cast p4, Lcom/honeyspace/sdk/NaviMode;

    check-cast p5, Ljava/lang/Boolean;

    invoke-virtual {p5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p5

    check-cast p6, Lkotlin/coroutines/Continuation;

    invoke-virtual/range {p0 .. p6}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;->invoke(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Lcom/honeyspace/sdk/NaviMode;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;->label:I

    if-nez v0, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;->L$0:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Ljava/lang/Integer;

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;->L$1:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, Ljava/lang/Integer;

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;->L$2:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, Ljava/lang/Integer;

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;->L$3:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, Lcom/honeyspace/sdk/NaviMode;

    iget-boolean v5, p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;->Z$0:Z

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper$showHideTaskbar$1;->this$0:Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;->access$getTaskbarShowHideValue(Lcom/honeyspace/ui/common/taskbar/HotseatAndTaskbarSALoggingHelper;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Lcom/honeyspace/sdk/NaviMode;Z)I

    move-result p0

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
