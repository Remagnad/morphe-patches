.class final Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/NavigationSizeSource;->updateNaviSize()V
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
    c = "com.honeyspace.common.utils.NavigationSizeSource$updateNaviSize$1"
    f = "NavigationSizeSource.kt"
    i = {
        0x0,
        0x0,
        0x1
    }
    l = {
        0xc7,
        0xc8,
        0xc9
    }
    m = "invokeSuspend"
    n = {
        "infoWithoutScale",
        "navibarHeight",
        "navibarHeight"
    }
    s = {
        "I$0",
        "I$1",
        "I$0"
    }
.end annotation


# instance fields
.field I$0:I

.field I$1:I

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/utils/NavigationSizeSource;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/utils/NavigationSizeSource;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0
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

    new-instance p1, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;

    iget-object p0, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;-><init>(Lcom/honeyspace/common/utils/NavigationSizeSource;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->label:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_3

    if-eq v1, v4, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget v1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->I$0:I

    iget-object v3, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    iget v1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->I$1:I

    iget v4, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->I$0:I

    iget-object v5, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-static {p1}, Lcom/honeyspace/common/utils/NavigationSizeSource;->access$loadGestureBarHeight(Lcom/honeyspace/common/utils/NavigationSizeSource;)Lmm/k;

    move-result-object p1

    iget-object v1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    iget-object v5, p1, Lmm/k;->e:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    iget-object v6, p1, Lmm/k;->h:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    iget-object p1, p1, Lmm/k;->i:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-static {v1}, Lcom/honeyspace/common/utils/NavigationSizeSource;->access$get_info$p(Lcom/honeyspace/common/utils/NavigationSizeSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v7

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    iput-object v1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->L$0:Ljava/lang/Object;

    iput v6, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->I$0:I

    iput p1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->I$1:I

    iput v4, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->label:I

    invoke-interface {v7, v5, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_4

    return-object v0

    :cond_4
    move-object v5, v1

    move v4, v6

    move v1, p1

    :goto_0
    invoke-static {v5}, Lcom/honeyspace/common/utils/NavigationSizeSource;->access$get_navibarGestureBaseHeight$p(Lcom/honeyspace/common/utils/NavigationSizeSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    iput-object v5, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->L$0:Ljava/lang/Object;

    iput v1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->I$0:I

    iput v3, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->label:I

    invoke-interface {p1, v4, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    move-object v3, v5

    :goto_1
    invoke-static {v3}, Lcom/honeyspace/common/utils/NavigationSizeSource;->access$get_navibarHeight$p(Lcom/honeyspace/common/utils/NavigationSizeSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x0

    iput-object v3, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$updateNaviSize$1;->label:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_6

    return-object v0

    :cond_6
    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
