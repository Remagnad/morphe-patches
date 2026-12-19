.class final Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/FlowCollector;"
    }
.end annotation


# instance fields
.field final synthetic $callback:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;

.field final synthetic $isPreview:Z

.field final synthetic $limit:I

.field final synthetic this$0:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;ZI)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;->this$0:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;

    iput-object p2, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;->$callback:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;

    iput-boolean p3, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;->$isPreview:Z

    iput p4, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;->$limit:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc9/w0;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;

    iget v1, v0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;-><init>(Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1
    iget v2, v0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;->label:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v2, :cond_4

    if-eq v2, v6, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;->L$1:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    iget-object p0, v0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_4
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    .line 2
    instance-of p2, p1, Lc9/v0;

    if-nez p2, :cond_b

    .line 3
    iget-object p2, p1, Lc9/w0;->e:Ljava/util/ArrayList;

    .line 4
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5

    goto :goto_4

    .line 5
    :cond_5
    iget-object p1, p1, Lc9/w0;->e:Ljava/util/ArrayList;

    .line 6
    iget-object p2, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;->$callback:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;

    .line 7
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 8
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 9
    check-cast v6, Lc9/i0;

    .line 10
    invoke-interface {p2, v6}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;->makeBeeContent(Lc9/i0;)Lcom/honeyspace/search/plugin/honeyboard/BeeContent;

    move-result-object v6

    if-eqz v6, :cond_6

    .line 11
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 12
    :cond_7
    iget-boolean p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;->$isPreview:Z

    iget p2, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;->$limit:I

    if-eqz p1, :cond_8

    .line 13
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Integer;->min(II)I

    move-result p1

    const/4 p2, 0x0

    invoke-virtual {v2, p2, p1}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v2

    .line 14
    :cond_8
    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;->this$0:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;

    iget-object p2, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;->$callback:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;

    .line 15
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v6

    new-instance v8, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;

    invoke-direct {v8, p1, v2, p2, v7}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$4$1;-><init>(Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;Ljava/util/List;Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;Lkotlin/coroutines/Continuation;)V

    iput-object p0, v0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;->L$0:Ljava/lang/Object;

    iput-object v2, v0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;->L$1:Ljava/lang/Object;

    iput v5, v0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;->label:I

    invoke-static {v6, v8, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_9

    return-object v1

    .line 16
    :cond_9
    :goto_2
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    new-instance p2, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$5;

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;->$callback:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;

    invoke-direct {p2, p0, v7}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$5;-><init>(Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;Lkotlin/coroutines/Continuation;)V

    iput-object v7, v0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;->L$0:Ljava/lang/Object;

    iput-object v7, v0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;->L$1:Ljava/lang/Object;

    iput v4, v0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;->label:I

    invoke-static {p1, p2, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_a

    return-object v1

    :cond_a
    :goto_3
    return-object v3

    .line 17
    :cond_b
    :goto_4
    iget-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;->this$0:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;

    invoke-static {p1}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;->access$getTAG$p(Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "startSearch invalid or empty"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    new-instance p2, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$1;

    iget-object v2, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;->this$0:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;->$callback:Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;

    invoke-direct {p2, v2, p0, v7}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$1;-><init>(Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard;Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$SearchCallback;Lkotlin/coroutines/Continuation;)V

    iput v6, v0, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2$emit$1;->label:I

    invoke-static {p1, p2, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_c

    return-object v1

    :cond_c
    :goto_5
    return-object v3
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 19
    check-cast p1, Lc9/w0;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/BasePluginHoneyBoard$startSearch$1$1$2;->emit(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
