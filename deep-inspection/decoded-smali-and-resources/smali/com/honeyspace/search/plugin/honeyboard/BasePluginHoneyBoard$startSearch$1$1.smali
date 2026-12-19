.class final Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->startSearch(Lg9/f0;Ljava/lang/String;ZILcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;)V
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
    c = "com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard$startSearch$1$1"
    f = "BasePluginHoneyBoard.kt"
    i = {
        0x0
    }
    l = {
        0xb0,
        0xb9,
        0xb9
    }
    m = "invokeSuspend"
    n = {
        "$this$launch"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $callback:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;

.field final synthetic $engine:Lg9/f0;

.field final synthetic $isPreview:Z

.field final synthetic $it:Landroid/content/Context;

.field final synthetic $limit:I

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lg9/f0;Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;ZILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lg9/f0;",
            "Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;",
            "Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;",
            "ZI",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->$it:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->$engine:Lg9/f0;

    iput-object p3, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;

    iput-object p4, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->$callback:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;

    iput-boolean p5, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->$isPreview:Z

    iput p6, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->$limit:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9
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

    new-instance v8, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;

    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->$it:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->$engine:Lg9/f0;

    iget-object v3, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;

    iget-object v4, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->$callback:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;

    iget-boolean v5, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->$isPreview:Z

    iget v6, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->$limit:I

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;-><init>(Landroid/content/Context;Lg9/f0;Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;ZILkotlin/coroutines/Continuation;)V

    iput-object p1, v8, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->L$0:Ljava/lang/Object;

    return-object v8
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->label:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_3

    if-eq v1, v4, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->L$0:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    new-instance v6, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$1;

    iget-object v7, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;

    invoke-direct {v6, v7, v5}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$1;-><init>(Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;Lkotlin/coroutines/Continuation;)V

    iput-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->L$0:Ljava/lang/Object;

    iput v4, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->label:I

    invoke-static {p1, v6, p0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_0
    new-instance p1, Lg9/v;

    iget-object v4, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->$it:Landroid/content/Context;

    new-instance v6, Landroid/os/CancellationSignal;

    invoke-direct {v6}, Landroid/os/CancellationSignal;-><init>()V

    invoke-direct {p1, v4, v6, v1, v5}, Lg9/v;-><init>(Landroid/content/Context;Landroid/os/CancellationSignal;Lkotlinx/coroutines/CoroutineScope;Lg9/a;)V

    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->$engine:Lg9/f0;

    iput-object v5, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->L$0:Ljava/lang/Object;

    iput v3, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->label:I

    invoke-virtual {v1, p1}, Lg9/f0;->f(Lg9/v;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_1
    check-cast p1, Lkotlinx/coroutines/flow/Flow;

    new-instance v1, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;

    iget-object v3, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;

    iget-object v4, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->$callback:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;

    iget-boolean v5, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->$isPreview:Z

    iget v6, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->$limit:I

    invoke-direct {v1, v3, v4, v5, v6}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;-><init>(Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;ZI)V

    iput v2, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->label:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_6

    return-object v0

    :cond_6
    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
