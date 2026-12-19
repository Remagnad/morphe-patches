.class final Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;->emit(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.honeyspace.search.plugin.honeyboard.BasePluginHoneyBoard$startSearch$1$1$2$4$1"
    f = "BasePluginHoneyBoard.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $callback:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;

.field final synthetic $it:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/search/plugin/honeyboard/BeeContent;",
            ">;"
        }
    .end annotation
.end field

.field label:I

.field final synthetic this$0:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;Ljava/util/List;Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;",
            "Ljava/util/List<",
            "+",
            "Lcom/honeyspace/search/plugin/honeyboard/BeeContent;",
            ">;",
            "Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;

    iput-object p2, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;->$it:Ljava/util/List;

    iput-object p3, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;->$callback:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;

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

    new-instance p1, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;

    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;->$it:Ljava/util/List;

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;->$callback:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;

    invoke-direct {p1, v0, v1, p0, p2}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;-><init>(Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;Ljava/util/List;Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;->label:I

    if-nez v0, :cond_1

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;->this$0:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;->$it:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    :cond_0
    invoke-virtual {p1, v1}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->updateResultView(I)V

    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;->$callback:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;->$it:Ljava/util/List;

    invoke-interface {p1, p0}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;->onSearchResult(Ljava/util/List;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
