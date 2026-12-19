.class final Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1;->onPipResourceDimensionsChanged(II)V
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
    c = "com.honeyspace.gesture.datasource.PipSource$1$listener$1$onPipResourceDimensionsChanged$1"
    f = "PipSource.kt"
    i = {}
    l = {
        0x35,
        0x36
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $cornerRadius:I

.field final synthetic $shadowRadius:I

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/datasource/PipSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/datasource/PipSource;IILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/datasource/PipSource;",
            "II",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;->this$0:Lcom/honeyspace/gesture/datasource/PipSource;

    iput p2, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;->$cornerRadius:I

    iput p3, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;->$shadowRadius:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance p1, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;->this$0:Lcom/honeyspace/gesture/datasource/PipSource;

    iget v1, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;->$cornerRadius:I

    iget p0, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;->$shadowRadius:I

    invoke-direct {p1, v0, v1, p0, p2}, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;-><init>(Lcom/honeyspace/gesture/datasource/PipSource;IILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;->this$0:Lcom/honeyspace/gesture/datasource/PipSource;

    invoke-static {p1}, Lcom/honeyspace/gesture/datasource/PipSource;->access$get_cornerRadius$p(Lcom/honeyspace/gesture/datasource/PipSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iget v1, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;->$cornerRadius:I

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    iput v3, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;->label:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;->this$0:Lcom/honeyspace/gesture/datasource/PipSource;

    invoke-static {p1}, Lcom/honeyspace/gesture/datasource/PipSource;->access$get_shadowRadius$p(Lcom/honeyspace/gesture/datasource/PipSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iget v1, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;->$shadowRadius:I

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    iput v2, p0, Lcom/honeyspace/gesture/datasource/PipSource$1$listener$1$onPipResourceDimensionsChanged$1;->label:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
