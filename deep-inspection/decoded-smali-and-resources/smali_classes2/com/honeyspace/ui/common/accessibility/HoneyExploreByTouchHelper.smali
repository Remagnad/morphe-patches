.class public final Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;
.super Landroidx/customview/widget/b;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;
.implements Landroid/view/View$OnHoverListener;


# instance fields
.field private final operator:Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;

.field private final tag:Ljava/lang/String;

.field private final touchOffset:Landroid/graphics/Point;

.field private virtualViewRects:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;)V
    .locals 1

    const-string v0, "operator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getHost()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Landroidx/customview/widget/b;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;->operator:Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;

    const-string v0, "HoneyExploreByTouchHelper"

    iput-object v0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;->tag:Ljava/lang/String;

    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;->virtualViewRects:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getTouchOffset()Landroid/graphics/Point;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;->touchOffset:Landroid/graphics/Point;

    return-void
.end method


# virtual methods
.method public final getOperator()Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;->operator:Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public getVirtualViewAt(FF)I
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;->virtualViewRects:Landroid/util/ArrayMap;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Rect;

    invoke-static {p1}, Ltm/a;->m0(F)I

    move-result v3

    iget-object v4, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;->touchOffset:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->x:I

    add-int/2addr v3, v4

    invoke-static {p2}, Ltm/a;->m0(F)I

    move-result v4

    iget-object v5, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;->touchOffset:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->y:I

    add-int/2addr v4, v5

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Rect;->contains(II)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    const-string p1, "it.key"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_1
    const/high16 p0, -0x80000000

    return p0
.end method

.method public getVisibleVirtualViews(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;->operator:Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$getVisibleVirtualViews$1;-><init>(Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public onHover(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    if-eqz p2, :cond_0

    invoke-virtual {p0, p2}, Landroidx/customview/widget/b;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onPerformActionForVirtualView(IILandroid/os/Bundle;)Z
    .locals 6

    const/16 p3, 0x10

    if-ne p2, p3, :cond_1

    iget-object p2, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;->operator:Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$onPerformActionForVirtualView$1;

    const/4 p2, 0x0

    invoke-direct {v3, p0, p1, p2}, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper$onPerformActionForVirtualView$1;-><init>(Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;ILkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;->operator:Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;

    sget-object p1, Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;->SELF:Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->endMoveItem(Lcom/honeyspace/ui/common/accessibility/CustomAction$EndReason;)V

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public onPopulateNodeForVirtualView(ILz0/g;)V
    .locals 1

    const-string v0, "node"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;->operator:Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getContentDescription(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lz0/g;->k(Ljava/lang/CharSequence;)V

    const/16 v0, 0x10

    invoke-virtual {p2, v0}, Lz0/g;->a(I)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;->operator:Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->getCellRect(I)Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p2, v0}, Lz0/g;->f(Landroid/graphics/Rect;)V

    iget-object p2, p2, Lz0/g;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p2, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyExploreByTouchHelper;->virtualViewRects:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
