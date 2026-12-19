.class public final Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $descendant:Lkotlin/jvm/internal/z;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/z;"
        }
    .end annotation
.end field

.field final synthetic $originalView:Landroid/view/View;

.field final synthetic $parent:Landroid/view/ViewGroup;

.field final synthetic $view:Lcom/honeyspace/transition/floating/FloatingWidgetView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/floating/FloatingWidgetView;Landroid/view/View;Lkotlin/jvm/internal/z;Landroid/view/ViewGroup;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/transition/floating/FloatingWidgetView;",
            "Landroid/view/View;",
            "Lkotlin/jvm/internal/z;",
            "Landroid/view/ViewGroup;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1;->$view:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    iput-object p2, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1;->$originalView:Landroid/view/View;

    iput-object p3, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1;->$descendant:Lkotlin/jvm/internal/z;

    iput-object p4, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1;->$parent:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDraw()V
    .locals 11

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1;->$view:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    iget-object v2, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1;->$originalView:Landroid/view/View;

    iget-object v3, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1;->$descendant:Lkotlin/jvm/internal/z;

    iget-object v3, v3, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    check-cast v3, Landroid/view/View;

    iget-object v5, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1;->$parent:Landroid/view/ViewGroup;

    invoke-static {v1, v2, v3, v5, v0}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->access$getRelativePositionOrNot(Lcom/honeyspace/transition/floating/FloatingWidgetView;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/graphics/RectF;)Z

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1;->$view:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    if-eqz v1, :cond_1

    invoke-virtual {v2}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->getFinalPosition()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1;->$view:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1$onDraw$2;

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1;->$view:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    invoke-direct {v8, p0, v0, v4}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$getFloatingWidgetView$1$listener$1$onDraw$2;-><init>(Lcom/honeyspace/transition/floating/FloatingWidgetView;Landroid/graphics/RectF;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    :goto_0
    return-void

    :cond_2
    const-string p0, "descendant"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method
