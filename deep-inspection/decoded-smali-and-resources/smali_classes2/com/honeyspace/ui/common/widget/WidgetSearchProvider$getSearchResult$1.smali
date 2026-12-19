.class final Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/widget/WidgetSearchProvider;->getSearchResult(Ljava/lang/String;ILandroid/os/CancellationSignal;)Lkg/a;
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
    c = "com.honeyspace.ui.common.widget.WidgetSearchProvider$getSearchResult$1"
    f = "WidgetSearchProvider.kt"
    i = {}
    l = {
        0x6d
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $isBixbySearch:Lkotlin/jvm/internal/v;

.field final synthetic $limit:I

.field final synthetic $query:Ljava/lang/String;

.field final synthetic $widgetProviderUtils:Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/widget/WidgetSearchProvider;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;Ljava/lang/String;Lkotlin/jvm/internal/v;Lcom/honeyspace/ui/common/widget/WidgetSearchProvider;ILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/internal/v;",
            "Lcom/honeyspace/ui/common/widget/WidgetSearchProvider;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->$widgetProviderUtils:Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->$query:Ljava/lang/String;

    iput-object p3, p0, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->$isBixbySearch:Lkotlin/jvm/internal/v;

    iput-object p4, p0, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->this$0:Lcom/honeyspace/ui/common/widget/WidgetSearchProvider;

    iput p5, p0, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->$limit:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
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

    new-instance p1, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->$widgetProviderUtils:Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;

    iget-object v2, p0, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->$query:Ljava/lang/String;

    iget-object v3, p0, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->$isBixbySearch:Lkotlin/jvm/internal/v;

    iget-object v4, p0, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->this$0:Lcom/honeyspace/ui/common/widget/WidgetSearchProvider;

    iget v5, p0, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->$limit:I

    move-object v0, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;-><init>(Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;Ljava/lang/String;Lkotlin/jvm/internal/v;Lcom/honeyspace/ui/common/widget/WidgetSearchProvider;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1$1;

    iget-object v4, p0, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->$widgetProviderUtils:Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;

    iget-object v5, p0, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->$query:Ljava/lang/String;

    iget-object v6, p0, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->$isBixbySearch:Lkotlin/jvm/internal/v;

    iget-object v7, p0, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->this$0:Lcom/honeyspace/ui/common/widget/WidgetSearchProvider;

    iget v8, p0, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->$limit:I

    const/4 v9, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1$1;-><init>(Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;Ljava/lang/String;Lkotlin/jvm/internal/v;Lcom/honeyspace/ui/common/widget/WidgetSearchProvider;ILkotlin/coroutines/Continuation;)V

    iput v2, p0, Lcom/honeyspace/ui/common/widget/WidgetSearchProvider$getSearchResult$1;->label:I

    invoke-static {p1, v1, p0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    return-object p1
.end method
