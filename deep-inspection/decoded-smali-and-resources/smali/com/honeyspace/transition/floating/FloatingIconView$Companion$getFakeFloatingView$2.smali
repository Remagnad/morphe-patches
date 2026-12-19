.class final Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFakeFloatingView$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getFakeFloatingView(Landroid/view/View;Landroid/graphics/RectF;)Lcom/honeyspace/transition/floating/FloatingIconView;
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
    c = "com.honeyspace.transition.floating.FloatingIconView$Companion$getFakeFloatingView$2"
    f = "FloatingIconView.kt"
    i = {}
    l = {
        0x1c2
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $positionOut:Landroid/graphics/RectF;

.field final synthetic $view:Lcom/honeyspace/transition/floating/FloatingIconView;

.field label:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/graphics/RectF;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/transition/floating/FloatingIconView;",
            "Landroid/graphics/RectF;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFakeFloatingView$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFakeFloatingView$2;->$view:Lcom/honeyspace/transition/floating/FloatingIconView;

    iput-object p2, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFakeFloatingView$2;->$positionOut:Landroid/graphics/RectF;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance p1, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFakeFloatingView$2;

    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFakeFloatingView$2;->$view:Lcom/honeyspace/transition/floating/FloatingIconView;

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFakeFloatingView$2;->$positionOut:Landroid/graphics/RectF;

    invoke-direct {p1, v0, p0, p2}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFakeFloatingView$2;-><init>(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/graphics/RectF;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFakeFloatingView$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFakeFloatingView$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFakeFloatingView$2;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFakeFloatingView$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFakeFloatingView$2;->label:I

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

    iget-object p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFakeFloatingView$2;->$view:Lcom/honeyspace/transition/floating/FloatingIconView;

    invoke-static {p1}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$get_finalPosition$p(Lcom/honeyspace/transition/floating/FloatingIconView;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    new-instance v1, Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFakeFloatingView$2;->$positionOut:Landroid/graphics/RectF;

    invoke-direct {v1, v3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    iput v2, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFakeFloatingView$2;->label:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
