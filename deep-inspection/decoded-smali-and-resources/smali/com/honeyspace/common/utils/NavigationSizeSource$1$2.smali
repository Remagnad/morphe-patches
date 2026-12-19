.class final Lcom/honeyspace/common/utils/NavigationSizeSource$1$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/NavigationSizeSource$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
.field final synthetic this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/utils/NavigationSizeSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lmm/k;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2;->emit(Lmm/k;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final emit(Lmm/k;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmm/k;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;

    iget v1, v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;-><init>(Lcom/honeyspace/common/utils/NavigationSizeSource$1$2;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 2
    iget v2, v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;->label:I

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_4

    if-eq v2, v5, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget p0, v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;->I$0:I

    iget-object p1, v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    iget p0, v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;->I$1:I

    iget p1, v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;->I$0:I

    iget-object v2, v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    move v7, p1

    move p1, p0

    move-object p0, v2

    move v2, v7

    goto :goto_1

    :cond_4
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    .line 3
    iget-object p2, p1, Lmm/k;->e:Ljava/lang/Object;

    .line 4
    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    iget-object v2, p1, Lmm/k;->h:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iget-object p1, p1, Lmm/k;->i:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    .line 5
    iget-object v6, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-static {v6}, Lcom/honeyspace/common/utils/NavigationSizeSource;->access$get_info$p(Lcom/honeyspace/common/utils/NavigationSizeSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v6

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p2

    iput-object p0, v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;->L$0:Ljava/lang/Object;

    iput v2, v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;->I$0:I

    iput p1, v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;->I$1:I

    iput v5, v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;->label:I

    invoke-interface {v6, p2, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_5

    return-object v1

    .line 6
    :cond_5
    :goto_1
    iget-object p2, p0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-static {p2}, Lcom/honeyspace/common/utils/NavigationSizeSource;->access$get_navibarGestureBaseHeight$p(Lcom/honeyspace/common/utils/NavigationSizeSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object p0, v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;->L$0:Ljava/lang/Object;

    iput p1, v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;->I$0:I

    iput v4, v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;->label:I

    invoke-interface {p2, v2, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_6

    return-object v1

    :cond_6
    move v7, p1

    move-object p1, p0

    move p0, v7

    .line 7
    :goto_2
    iget-object p1, p1, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2;->this$0:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-static {p1}, Lcom/honeyspace/common/utils/NavigationSizeSource;->access$get_navibarHeight$p(Lcom/honeyspace/common/utils/NavigationSizeSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 p2, 0x0

    iput-object p2, v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;->L$0:Ljava/lang/Object;

    iput v3, v0, Lcom/honeyspace/common/utils/NavigationSizeSource$1$2$emit$1;->label:I

    invoke-interface {p1, p0, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_7

    return-object v1

    .line 8
    :cond_7
    :goto_3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
