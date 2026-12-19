.class public final Lcom/honeyspace/transition/floating/FloatingWidgetView;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.implements Lcom/honeyspace/transition/floating/FloatingView;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;

.field private static final INVALID_VALUE:F = -1.0f

.field private static final tmpMatrix:Landroid/graphics/Matrix;

.field private static final viewCache$delegate:Lmm/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmm/d;"
        }
    .end annotation
.end field


# instance fields
.field private final _finalPosition:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private appTargetIsTranslucent:Z

.field private appWidgetView:Landroid/view/View;

.field private final backgroundOffset:Landroid/graphics/RectF;

.field private backgroundPosition:Landroid/graphics/RectF;

.field private endRunnable:Ljava/lang/Runnable;

.field private fastFinishRunnable:Ljava/lang/Runnable;

.field private final finalPosition:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private foregroundOverlayView:Landroid/view/GhostView;

.field private fwBackgroundView:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;

.field private iconOffsetY:F

.field private onTargetChangeRunnable:Ljava/lang/Runnable;

.field private final tag:Ljava/lang/String;

.field private widgetBackgroundView:Landroid/view/View;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->Companion:Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->tmpMatrix:Landroid/graphics/Matrix;

    sget-object v0, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$viewCache$2;->INSTANCE:Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion$viewCache$2;

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->viewCache$delegate:Lmm/d;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "attrs"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 6
    invoke-direct {p0, p1, p2, v0}, Lcom/honeyspace/transition/floating/FloatingWidgetView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 7
    new-instance v1, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;

    invoke-direct {v1, p1, p2, v0}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->fwBackgroundView:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;

    .line 8
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 9
    invoke-virtual {p0, v0}, Landroid/view/View;->setWillNotDraw(Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "attrs"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p1, "FloatingWidgetView"

    .line 2
    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->tag:Ljava/lang/String;

    .line 3
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->backgroundOffset:Landroid/graphics/RectF;

    .line 4
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->_finalPosition:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 5
    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->finalPosition:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/transition/floating/FloatingWidgetView;Landroid/view/ViewGroup;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->init$lambda$2$lambda$0(Lcom/honeyspace/transition/floating/FloatingWidgetView;Landroid/view/ViewGroup;)V

    return-void
.end method

.method public static final synthetic access$getRelativePositionOrNot(Lcom/honeyspace/transition/floating/FloatingWidgetView;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/graphics/RectF;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->getRelativePositionOrNot(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/graphics/RectF;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$getViewCache$delegate$cp()Lmm/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->viewCache$delegate:Lmm/d;

    return-object v0
.end method

.method public static final synthetic access$getWidgetBackgroundView$p(Lcom/honeyspace/transition/floating/FloatingWidgetView;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->widgetBackgroundView:Landroid/view/View;

    return-object p0
.end method

.method public static final synthetic access$get_finalPosition$p(Lcom/honeyspace/transition/floating/FloatingWidgetView;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->_finalPosition:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$init(Lcom/honeyspace/transition/floating/FloatingWidgetView;Landroid/view/ViewGroup;Landroid/view/View;Landroid/graphics/RectF;Landroid/util/Size;FZI)V
    .locals 0

    invoke-direct/range {p0 .. p7}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->init(Landroid/view/ViewGroup;Landroid/view/View;Landroid/graphics/RectF;Landroid/util/Size;FZI)V

    return-void
.end method

.method public static final synthetic access$recycle(Lcom/honeyspace/transition/floating/FloatingWidgetView;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->recycle()V

    return-void
.end method

.method private final calcScaledDiff(FLandroid/view/View;Landroid/view/View;)F
    .locals 1

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p0

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    int-to-float p2, p2

    mul-float/2addr p2, p1

    float-to-int p2, p2

    invoke-virtual {p3}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-virtual {p3}, Landroid/view/View;->getHeight()I

    move-result p3

    int-to-float p3, p3

    mul-float/2addr p3, p1

    float-to-int p1, p3

    sub-int/2addr p0, v0

    int-to-float p0, p0

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr p0, p3

    sub-int/2addr p2, p1

    int-to-float p1, p2

    div-float/2addr p1, p3

    sub-float/2addr p0, p1

    return p0
.end method

.method private final finish(Landroid/view/ViewGroup;)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->appWidgetView:Landroid/view/View;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "finish - appWidgetView:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->appWidgetView:Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :goto_0
    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->appWidgetView:Landroid/view/View;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_1
    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->appWidgetView:Landroid/view/View;

    invoke-static {v0}, Landroid/view/GhostView;->removeGhost(Landroid/view/View;)V

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->fwBackgroundView:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->finish()V

    iget-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->appWidgetView:Landroid/view/View;

    if-eqz p1, :cond_2

    instance-of v0, p1, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;

    if-eqz v0, :cond_2

    check-cast p1, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;

    invoke-interface {p1}, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;->endDeferringUpdates()V

    :cond_2
    invoke-direct {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->recycle()V

    sget-object p1, Lcom/honeyspace/transition/floating/FloatingWidgetView;->Companion:Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;

    invoke-static {p1}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;->access$getViewCache(Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;)Lcom/honeyspace/transition/utils/ViewCache;

    move-result-object p1

    sget v0, Lcom/honeyspace/transition/R$layout;->floating_widget_view:I

    invoke-virtual {p1, v0, p0}, Lcom/honeyspace/transition/utils/ViewCache;->recycleView(ILandroid/view/View;)V

    return-void

    :cond_3
    const-string p0, "fwBackgroundView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final getRelativePositionOrNot(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/graphics/RectF;)Z
    .locals 7

    instance-of v0, p1, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;->getScaleToResize()F

    move-result v0

    goto :goto_1

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_1
    const/4 v1, 0x4

    new-array v1, v1, [F

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput v3, v1, v2

    const/4 v4, 0x1

    aput v3, v1, v4

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    const/4 v5, 0x2

    aput v3, v1, v5

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    const/4 v6, 0x3

    aput v3, v1, v6

    invoke-direct {p0, v0, p1, p2}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->calcScaledDiff(FLandroid/view/View;Landroid/view/View;)F

    move-result p0

    sget-object p1, Lcom/honeyspace/transition/floating/FloatingWidgetView;->Companion:Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;

    invoke-static {p1, p2, p3, v1, v4}, Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;->access$getDescendantCoordRelativeToAncestor(Lcom/honeyspace/transition/floating/FloatingWidgetView$Companion;Landroid/view/View;Landroid/view/View;[FZ)F

    move-result p1

    aget p2, v1, v2

    aget p3, v1, v5

    invoke-static {p2, p3}, Ljava/lang/Float;->min(FF)F

    move-result p2

    aget p3, v1, v4

    aget v0, v1, v6

    invoke-static {p3, v0}, Ljava/lang/Float;->min(FF)F

    move-result p3

    sub-float/2addr p3, p0

    aget v0, v1, v2

    aget v3, v1, v5

    invoke-static {v0, v3}, Ljava/lang/Float;->max(FF)F

    move-result v0

    aget v3, v1, v4

    aget v1, v1, v6

    sub-float/2addr v1, p0

    invoke-static {v3, v1}, Ljava/lang/Float;->max(FF)F

    move-result p0

    invoke-virtual {p4, p2, p3, v0, p0}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 p0, -0x40800000    # -1.0f

    cmpg-float p0, p1, p0

    if-nez p0, :cond_2

    move v2, v4

    :cond_2
    xor-int/lit8 p0, v2, 0x1

    return p0
.end method

.method private final init(Landroid/view/ViewGroup;Landroid/view/View;Landroid/graphics/RectF;Landroid/util/Size;FZI)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "init - appWidgetView:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->appWidgetView:Landroid/view/View;

    if-eqz p2, :cond_5

    instance-of v0, p2, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;

    invoke-interface {v0}, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;->beginDeferringUpdates()V

    :cond_0
    iput-object p3, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->backgroundPosition:Landroid/graphics/RectF;

    iput-boolean p6, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->appTargetIsTranslucent:Z

    new-instance p6, Lf/e;

    const/16 v0, 0x16

    invoke-direct {p6, v0, p0, p1}, Lf/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object p6, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->endRunnable:Ljava/lang/Runnable;

    move-object p6, p2

    check-cast p6, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;

    invoke-interface {p6}, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;->findBackground()Landroid/view/View;

    move-result-object p6

    iput-object p6, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->widgetBackgroundView:Landroid/view/View;

    const/4 v0, 0x0

    if-eqz p6, :cond_2

    invoke-virtual {p6}, Landroid/view/View;->getWidth()I

    move-result p6

    if-nez p6, :cond_1

    const/4 p6, 0x1

    goto :goto_0

    :cond_1
    move p6, v0

    :goto_0
    if-eqz p6, :cond_3

    :cond_2
    iput-object p2, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->widgetBackgroundView:Landroid/view/View;

    :cond_3
    iget-object p6, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->widgetBackgroundView:Landroid/view/View;

    if-eqz p6, :cond_5

    invoke-direct {p0, p2, p6, p1, p3}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->getRelativePositionOrNot(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/graphics/RectF;)Z

    iget-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->backgroundOffset:Landroid/graphics/RectF;

    invoke-direct {p0, p2, p6, p2, p1}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->getRelativePositionOrNot(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/graphics/RectF;)Z

    iget-boolean p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->appTargetIsTranslucent:Z

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->fwBackgroundView:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;

    if-eqz p1, :cond_4

    invoke-virtual {p1, p2, p6, p5, p7}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->init(Landroid/view/View;Landroid/view/View;FI)V

    invoke-virtual {p4}, Landroid/util/Size;->getWidth()I

    move-result p1

    invoke-virtual {p4}, Landroid/util/Size;->getHeight()I

    move-result p3

    invoke-virtual {p0, v0, v0, p1, p3}, Landroid/view/View;->layout(IIII)V

    invoke-static {p2, p0}, Landroid/view/GhostView;->addGhost(Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/GhostView;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->foregroundOverlayView:Landroid/view/GhostView;

    invoke-direct {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->positionViews()V

    goto :goto_1

    :cond_4
    const-string p0, "fwBackgroundView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_5
    :goto_1
    return-void
.end method

.method private static final init$lambda$2$lambda$0(Lcom/honeyspace/transition/floating/FloatingWidgetView;Landroid/view/ViewGroup;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$parent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->finish(Landroid/view/ViewGroup;)V

    return-void
.end method

.method private final isUninitialized()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->foregroundOverlayView:Landroid/view/GhostView;

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final positionViews()V
    .locals 7

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->fwBackgroundView:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;

    const-string v3, "fwBackgroundView"

    const/4 v4, 0x0

    if-eqz v0, :cond_8

    iget-object v5, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->backgroundPosition:Landroid/graphics/RectF;

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    iget v5, v5, Landroid/graphics/RectF;->left:F

    invoke-virtual {v0, v5}, Landroid/view/View;->setTranslationX(F)V

    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->fwBackgroundView:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;

    if-eqz v0, :cond_7

    iget-object v5, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->backgroundPosition:Landroid/graphics/RectF;

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget v6, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->iconOffsetY:F

    add-float/2addr v5, v6

    invoke-virtual {v0, v5}, Landroid/view/View;->setTranslationY(F)V

    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->fwBackgroundView:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->backgroundPosition:Landroid/graphics/RectF;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->backgroundPosition:Landroid/graphics/RectF;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->fwBackgroundView:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;

    if-eqz v1, :cond_5

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->foregroundOverlayView:Landroid/view/GhostView;

    if-eqz v0, :cond_4

    sget-object v0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->tmpMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->backgroundPosition:Landroid/graphics/RectF;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v3, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->widgetBackgroundView:Landroid/view/View;

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget-object v5, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->appWidgetView:Landroid/view/View;

    instance-of v6, v5, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;

    if-eqz v6, :cond_0

    move-object v4, v5

    check-cast v4, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;

    :cond_0
    if-eqz v4, :cond_1

    invoke-interface {v4}, Lcom/honeyspace/sdk/transition/AnimatableWidgetView;->getScaleToResize()F

    move-result v4

    goto :goto_0

    :cond_1
    const/high16 v4, 0x3f800000    # 1.0f

    :goto_0
    mul-float/2addr v3, v4

    div-float/2addr v1, v3

    iget-object v3, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->backgroundOffset:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    neg-float v3, v3

    iget-object v4, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->appWidgetView:Landroid/view/View;

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v4

    goto :goto_1

    :cond_2
    move v4, v2

    :goto_1
    int-to-float v4, v4

    sub-float/2addr v3, v4

    iget-object v4, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->backgroundOffset:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    neg-float v4, v4

    iget-object v5, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->appWidgetView:Landroid/view/View;

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v2

    :cond_3
    int-to-float v2, v2

    sub-float/2addr v4, v2

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Matrix;->setTranslate(FF)V

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Matrix;->postScale(FF)Z

    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->backgroundPosition:Landroid/graphics/RectF;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->backgroundPosition:Landroid/graphics/RectF;

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget v3, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->iconOffsetY:F

    add-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->foregroundOverlayView:Landroid/view/GhostView;

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Landroid/view/GhostView;->setMatrix(Landroid/graphics/Matrix;)V

    :cond_4
    return-void

    :cond_5
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_6
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_7
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_8
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method

.method private final recycle()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->iconOffsetY:F

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->endRunnable:Ljava/lang/Runnable;

    iput-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->fastFinishRunnable:Ljava/lang/Runnable;

    iput-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->onTargetChangeRunnable:Ljava/lang/Runnable;

    iput-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->backgroundPosition:Landroid/graphics/RectF;

    iput-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->appWidgetView:Landroid/view/View;

    iput-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->foregroundOverlayView:Landroid/view/GhostView;

    iput-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->widgetBackgroundView:Landroid/view/View;

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->fwBackgroundView:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->recycle()V

    return-void

    :cond_0
    const-string p0, "fwBackgroundView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public fastFinish()V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->fastFinishRunnable:Ljava/lang/Runnable;

    iget-object v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->endRunnable:Ljava/lang/Runnable;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "fastFinishRunnable-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", endRunnable-"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->isUninitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->fastFinishRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->endRunnable:Ljava/lang/Runnable;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->endRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_2
    return-void
.end method

.method public final getFinalPosition()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->finalPosition:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getInitialCornerRadius()F
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->fwBackgroundView:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->getMaximumRadius()F

    move-result p0

    return p0

    :cond_0
    const-string p0, "fwBackgroundView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->endRunnable:Ljava/lang/Runnable;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "end fwv anim - "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->endRunnable:Ljava/lang/Runnable;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->endRunnable:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "start fwv anim"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public onAttachedToWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method public onGlobalLayout()V
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->isUninitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->positionViews()V

    iget-object p0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->onTargetChangeRunnable:Ljava/lang/Runnable;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method

.method public final setFastFinishRunnable(Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->fastFinishRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public final setOnTargetChangeListener(Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->onTargetChangeRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public setPositionOffsetY(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->iconOffsetY:F

    invoke-virtual {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->onGlobalLayout()V

    return-void
.end method

.method public final update(Landroid/graphics/RectF;FFFF)V
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->isUninitialized()Z

    move-result v0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->appTargetIsTranslucent:Z

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0, p2}, Landroid/view/View;->setAlpha(F)V

    iget-object p2, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->fwBackgroundView:Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;

    if-eqz p2, :cond_2

    invoke-virtual {p2, p5, p4}, Lcom/honeyspace/transition/floating/FloatingWidgetBackgroundView;->update(FF)V

    iget-object p2, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->appWidgetView:Landroid/view/View;

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p2, p3}, Landroid/view/View;->setAlpha(F)V

    :goto_0
    iput-object p1, p0, Lcom/honeyspace/transition/floating/FloatingWidgetView;->backgroundPosition:Landroid/graphics/RectF;

    invoke-direct {p0}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->positionViews()V

    return-void

    :cond_2
    const-string p0, "fwBackgroundView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_3
    :goto_1
    return-void
.end method
