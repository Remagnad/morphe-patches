.class final Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;->getVisibleVirtualViews(Ljava/util/List;)V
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
    c = "com.honeyspace.ui.common.accessibility.HoneyExploreByTouchHelper$getVisibleVirtualViews$1"
    f = "HoneyExploreByTouchHelper.kt"
    i = {
        0x0
    }
    l = {
        0x27
    }
    m = "invokeSuspend"
    n = {
        "i"
    }
    s = {
        "I$0"
    }
.end annotation


# instance fields
.field final synthetic $virtualViewIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field I$0:I

.field I$1:I

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;->this$0:Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;

    iput-object p2, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;->$virtualViewIds:Ljava/util/List;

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

    new-instance p1, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;

    iget-object v0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;->this$0:Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;->$virtualViewIds:Ljava/util/List;

    invoke-direct {p1, v0, p0, p2}, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;-><init>(Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget v1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;->I$1:I

    iget v3, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;->I$0:I

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;->this$0:Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;->getOperator()Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getCellSize()I

    move-result p1

    sub-int/2addr p1, v2

    if-ltz p1, :cond_4

    const/4 v1, 0x0

    move v3, v1

    move v1, p1

    :goto_0
    iget-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;->this$0:Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;->getOperator()Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;

    move-result-object p1

    iput v3, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;->I$0:I

    iput v1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;->I$1:I

    iput v2, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;->label:I

    invoke-virtual {p1, v3, p0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->shouldMakeVirtualView(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;->$virtualViewIds:Ljava/util/List;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    if-eq v3, v1, :cond_4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
