.class final Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->getFloatingIconView(Landroid/view/View;Landroid/graphics/drawable/Drawable;ILandroid/view/View;Landroid/content/Intent;Landroid/os/UserHandle;ZLandroid/graphics/RectF;ZZ)Lcom/honeyspace/transition/floating/FloatingIconView;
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
    c = "com.honeyspace.transition.floating.FloatingIconView$Companion$getFloatingIconView$4"
    f = "FloatingIconView.kt"
    i = {
        0x1,
        0x1
    }
    l = {
        0x17e,
        0x192
    }
    m = "invokeSuspend"
    n = {
        "listener",
        "viewTreeObserver"
    }
    s = {
        "L$0",
        "L$1"
    }
.end annotation


# instance fields
.field final synthetic $iconSize:I

.field final synthetic $isOpening:Z

.field final synthetic $originalView:Landroid/view/View;

.field final synthetic $parent:Landroid/view/ViewGroup;

.field final synthetic $positionOut:Landroid/graphics/RectF;

.field final synthetic $view:Lcom/honeyspace/transition/floating/FloatingIconView;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/graphics/RectF;Landroid/view/View;Landroid/view/ViewGroup;ZILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/transition/floating/FloatingIconView;",
            "Landroid/graphics/RectF;",
            "Landroid/view/View;",
            "Landroid/view/ViewGroup;",
            "ZI",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$view:Lcom/honeyspace/transition/floating/FloatingIconView;

    iput-object p2, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$positionOut:Landroid/graphics/RectF;

    iput-object p3, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$originalView:Landroid/view/View;

    iput-object p4, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$parent:Landroid/view/ViewGroup;

    iput-boolean p5, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$isOpening:Z

    iput p6, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$iconSize:I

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

    new-instance p1, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;

    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$view:Lcom/honeyspace/transition/floating/FloatingIconView;

    iget-object v2, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$positionOut:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$originalView:Landroid/view/View;

    iget-object v4, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$parent:Landroid/view/ViewGroup;

    iget-boolean v5, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$isOpening:Z

    iget v6, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$iconSize:I

    move-object v0, p1

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;-><init>(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/graphics/RectF;Landroid/view/View;Landroid/view/ViewGroup;ZILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->label:I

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
    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->L$1:Ljava/lang/Object;

    check-cast v0, Landroid/view/ViewTreeObserver;

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4$listener$1;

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

    iget-object p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$view:Lcom/honeyspace/transition/floating/FloatingIconView;

    invoke-static {p1}, Lcom/honeyspace/transition/floating/FloatingIconView;->access$get_finalPosition$p(Lcom/honeyspace/transition/floating/FloatingIconView;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    new-instance v1, Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$positionOut:Landroid/graphics/RectF;

    invoke-direct {v1, v4}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    iput v3, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->label:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    new-instance p1, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4$listener$1;

    iget-object v4, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$parent:Landroid/view/ViewGroup;

    iget-object v5, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$originalView:Landroid/view/View;

    iget-boolean v6, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$isOpening:Z

    iget v7, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$iconSize:I

    iget-object v8, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$view:Lcom/honeyspace/transition/floating/FloatingIconView;

    move-object v3, p1

    invoke-direct/range {v3 .. v8}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4$listener$1;-><init>(Landroid/view/ViewGroup;Landroid/view/View;ZILcom/honeyspace/transition/floating/FloatingIconView;)V

    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->$originalView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    if-eqz v1, :cond_4

    :try_start_1
    invoke-virtual {v1, p1}, Landroid/view/ViewTreeObserver;->addOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    goto :goto_1

    :catchall_1
    move-exception p0

    move-object v0, v1

    move-object v9, p1

    move-object p1, p0

    move-object p0, v9

    goto :goto_3

    :cond_4
    :goto_1
    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->L$0:Ljava/lang/Object;

    iput-object v1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->L$1:Ljava/lang/Object;

    iput v2, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->label:I

    invoke-static {p0}, Lkotlinx/coroutines/DelayKt;->awaitCancellation(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne p0, v0, :cond_5

    return-object v0

    :cond_5
    move-object p0, p1

    move-object v0, v1

    :goto_2
    :try_start_2
    new-instance p1, Landroidx/fragment/app/y;

    invoke-direct {p1}, Landroidx/fragment/app/y;-><init>()V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_3
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    :cond_6
    throw p1
.end method
