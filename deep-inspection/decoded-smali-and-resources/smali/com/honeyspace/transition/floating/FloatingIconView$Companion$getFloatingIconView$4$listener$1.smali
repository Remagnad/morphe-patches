.class public final Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4$listener$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $iconSize:I

.field final synthetic $isOpening:Z

.field final synthetic $originalView:Landroid/view/View;

.field final synthetic $parent:Landroid/view/ViewGroup;

.field final synthetic $view:Lcom/honeyspace/transition/floating/FloatingIconView;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;Landroid/view/View;ZILcom/honeyspace/transition/floating/FloatingIconView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4$listener$1;->$parent:Landroid/view/ViewGroup;

    iput-object p2, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4$listener$1;->$originalView:Landroid/view/View;

    iput-boolean p3, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4$listener$1;->$isOpening:Z

    iput p4, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4$listener$1;->$iconSize:I

    iput-object p5, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4$listener$1;->$view:Lcom/honeyspace/transition/floating/FloatingIconView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDraw()V
    .locals 13

    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6}, Landroid/graphics/RectF;-><init>()V

    sget-object v0, Lcom/honeyspace/transition/floating/FloatingIconView;->Companion:Lcom/honeyspace/transition/floating/FloatingIconView$Companion;

    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4$listener$1;->$parent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4$listener$1;->$originalView:Landroid/view/View;

    iget-boolean v3, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4$listener$1;->$isOpening:Z

    iget v5, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4$listener$1;->$iconSize:I

    move-object v4, v6

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion;->access$getLocationBoundsForView(Lcom/honeyspace/transition/floating/FloatingIconView$Companion;Landroid/view/View;Landroid/view/View;ZLandroid/graphics/RectF;I)V

    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4$listener$1;->$view:Lcom/honeyspace/transition/floating/FloatingIconView;

    invoke-virtual {v0}, Lcom/honeyspace/transition/floating/FloatingIconView;->getFinalPosition()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v6, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4$listener$1;->$view:Lcom/honeyspace/transition/floating/FloatingIconView;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4$listener$1$onDraw$1;

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4$listener$1;->$view:Lcom/honeyspace/transition/floating/FloatingIconView;

    const/4 v0, 0x0

    invoke-direct {v10, p0, v6, v0}, Lcom/honeyspace/transition/floating/FloatingIconView$Companion$getFloatingIconView$4$listener$1$onDraw$1;-><init>(Lcom/honeyspace/transition/floating/FloatingIconView;Landroid/graphics/RectF;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
