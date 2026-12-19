.class final Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->onActivityPinned(Ljava/lang/String;III)V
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
    c = "com.honeyspace.gesture.datasource.TopTaskSource$1$listener$1$onActivityPinned$1"
    f = "TopTaskSource.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $packageName:Ljava/lang/String;

.field final synthetic $stackId:I

.field final synthetic $taskId:I

.field final synthetic $userId:I

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

.field final synthetic this$1:Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/datasource/TopTaskSource;Ljava/lang/String;IIILcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/datasource/TopTaskSource;",
            "Ljava/lang/String;",
            "III",
            "Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    iput-object p2, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->$packageName:Ljava/lang/String;

    iput p3, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->$userId:I

    iput p4, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->$taskId:I

    iput p5, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->$stackId:I

    iput-object p6, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->this$1:Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance p1, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;

    iget-object v1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    iget-object v2, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->$packageName:Ljava/lang/String;

    iget v3, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->$userId:I

    iget v4, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->$taskId:I

    iget v5, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->$stackId:I

    iget-object v6, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->this$1:Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;

    move-object v0, p1

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;-><init>(Lcom/honeyspace/gesture/datasource/TopTaskSource;Ljava/lang/String;IIILcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->label:I

    if-nez v0, :cond_1

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->$packageName:Ljava/lang/String;

    iget v1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->$userId:I

    iget v2, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->$taskId:I

    iget v3, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->$stackId:I

    const-string v4, "onActivityPinned: "

    const-string v5, ", "

    invoke-static {v4, v0, v5, v1, v5}, Landroid/support/v4/media/e;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->this$1:Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->$packageName:Ljava/lang/String;

    iget v1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->$userId:I

    iget v2, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->$taskId:I

    iget v3, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->$stackId:I

    invoke-static {p1, v0, v1, v2, v3}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;->access$onActivityPinned$s-392251577(Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1;Ljava/lang/String;III)V

    iget-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-static {p1}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$get_pinnedTaskId$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iget p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onActivityPinned$1;->$taskId:I

    :cond_0
    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
