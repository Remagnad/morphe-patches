.class final Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;->getFloatingWidgetView(Landroid/view/View;Landroid/graphics/RectF;Landroid/view/View;Landroid/util/Size;FZI)Lcom/honeyspace/transition/floating/FloatingWidgetView;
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
    c = "com.honeyspace.transition.floating.FloatingWidgetView$Companion$getFloatingWidgetView$1"
    f = "FloatingWidgetView.kt"
    i = {
        0x1
    }
    l = {
        0x14b,
        0x15c
    }
    m = "invokeSuspend"
    n = {
        "listener"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $originalView:Landroid/view/View;

.field final synthetic $parent:Landroid/view/ViewGroup;

.field final synthetic $view:Lcom/honeyspace/transition/floating/FloatingWidgetView;

.field final synthetic $widgetBackgroundPosition:Landroid/graphics/RectF;

.field L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/floating/FloatingWidgetView;Landroid/graphics/RectF;Landroid/view/View;Landroid/view/ViewGroup;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/transition/floating/FloatingWidgetView;",
            "Landroid/graphics/RectF;",
            "Landroid/view/View;",
            "Landroid/view/ViewGroup;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->$view:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    iput-object p2, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->$widgetBackgroundPosition:Landroid/graphics/RectF;

    iput-object p3, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->$originalView:Landroid/view/View;

    iput-object p4, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->$parent:Landroid/view/ViewGroup;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance p1, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;

    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->$view:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    iget-object v2, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->$widgetBackgroundPosition:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->$originalView:Landroid/view/View;

    iget-object v4, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->$parent:Landroid/view/ViewGroup;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;-><init>(Lcom/honeyspace/transition/floating/FloatingWidgetView;Landroid/graphics/RectF;Landroid/view/View;Landroid/view/ViewGroup;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-eq v1, v2, :cond_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1;

    :try_start_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_3

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->$view:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    invoke-static {p1}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->access$get_finalPosition$p(Lcom/honeyspace/transition/floating/FloatingWidgetView;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->$widgetBackgroundPosition:Landroid/graphics/RectF;

    iput v3, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->label:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    new-instance p1, Lkotlin/jvm/internal/z;

    invoke-direct {p1}, Lkotlin/jvm/internal/z;-><init>()V

    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->$view:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    invoke-static {v1}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->access$getWidgetBackgroundView$p(Lcom/honeyspace/transition/floating/FloatingWidgetView;)Landroid/view/View;

    move-result-object v1

    sget-object v3, Lmm/n;->a:Lmm/n;

    if-eqz v1, :cond_4

    iput-object v1, p1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    move-object v1, v3

    goto :goto_1

    :cond_4
    const/4 v1, 0x0

    :goto_1
    if-nez v1, :cond_5

    return-object v3

    :cond_5
    new-instance v1, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1;

    iget-object v3, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->$view:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    iget-object v4, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->$originalView:Landroid/view/View;

    iget-object v5, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->$parent:Landroid/view/ViewGroup;

    invoke-direct {v1, v3, v4, p1, v5}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1;-><init>(Lcom/honeyspace/transition/floating/FloatingWidgetView;Landroid/view/View;Lkotlin/jvm/internal/z;Landroid/view/ViewGroup;)V

    :try_start_1
    iget-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->$originalView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1, v1}, Landroid/view/ViewTreeObserver;->addOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    :cond_6
    iput-object v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->label:I

    invoke-static {p0}, Lkotlinx/coroutines/DelayKt;->awaitCancellation(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne p1, v0, :cond_7

    return-object v0

    :cond_7
    move-object v0, v1

    :goto_2
    :try_start_2
    new-instance p1, Landroidx/fragment/app/y;

    invoke-direct {p1}, Landroidx/fragment/app/y;-><init>()V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_1
    move-exception p1

    move-object v0, v1

    :goto_3
    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->$originalView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p0

    if-eqz p0, :cond_8

    invoke-virtual {p0, v0}, Landroid/view/ViewTreeObserver;->removeOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    :cond_8
    throw p1
.end method
