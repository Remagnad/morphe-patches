.class public final Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition$Companion;
    }
.end annotation


# static fields
.field public static final ABOVE_ANCHOR:I = 0x0

.field private static final BELOW_ANCHOR:I = 0x1

.field public static final Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition$Companion;

.field private static final LEFT_OF_ANCHOR:I = 0x10

.field private static final ORIENTATION_BIT_MASK:I = 0x10

.field private static final RIGHT_OF_ANCHOR:I = 0x11


# instance fields
.field private final anchorViewRect:Landroid/graphics/Rect;

.field private final context:Landroid/content/Context;

.field private final insets:Landroid/graphics/Insets;

.field private final isHorizontalIcon:Z

.field private final isLandscapeMode:Z

.field private final itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

.field private final itemView:Landroid/view/View;

.field private final latestTouchPoint:Landroid/graphics/PointF;

.field private final layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

.field private locationRelativeToAnchor:I

.field private final popup:Landroid/view/View;

.field private popupHeight:I

.field private popupWidth:I

.field private final screen:Landroid/view/ViewGroup;

.field private spacing:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Landroid/view/View;Landroid/graphics/PointF;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "screen"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemInfo"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemView"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "popup"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "latestTouchPoint"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->context:Landroid/content/Context;

    .line 3
    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->screen:Landroid/view/ViewGroup;

    .line 4
    iput-object p3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    .line 5
    iput-object p4, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->itemView:Landroid/view/View;

    .line 6
    iput-object p5, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popup:Landroid/view/View;

    .line 7
    iput-object p6, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->latestTouchPoint:Landroid/graphics/PointF;

    .line 8
    new-instance p5, Landroid/graphics/Rect;

    invoke-direct {p5}, Landroid/graphics/Rect;-><init>()V

    iput-object p5, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->anchorViewRect:Landroid/graphics/Rect;

    .line 9
    sget-object p6, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;

    invoke-virtual {p6, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getInstance(Landroid/content/Context;)Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    move-result-object p6

    iput-object p6, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    .line 10
    invoke-virtual {p2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    .line 11
    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    iget p2, p2, Landroid/content/res/Configuration;->orientation:I

    const/4 p6, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p2, p6, :cond_0

    move p2, v0

    goto :goto_0

    :cond_0
    move p2, v1

    .line 12
    :goto_0
    iput-boolean p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->isLandscapeMode:Z

    const-string p2, "window"

    .line 13
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {p1, p2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/WindowManager;

    .line 14
    invoke-interface {p1}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object p1

    .line 15
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p2

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result p6

    or-int/2addr p2, p6

    .line 16
    invoke-virtual {p1, p2}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->insets:Landroid/graphics/Insets;

    .line 17
    instance-of p1, p4, Lcom/honeyspace/sdk/transition/AnimatableIconView;

    if-eqz p1, :cond_1

    check-cast p4, Lcom/honeyspace/sdk/transition/AnimatableIconView;

    invoke-interface {p4}, Lcom/honeyspace/sdk/transition/AnimatableIconView;->getHorizontalStyle()Z

    move-result p1

    goto :goto_1

    :cond_1
    move p1, v1

    .line 18
    :goto_1
    iput-boolean p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->isHorizontalIcon:Z

    .line 19
    invoke-direct {p0, p5}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->getTargetObjectLocation(Landroid/graphics/Rect;)V

    .line 20
    invoke-interface {p3}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isAppOverlayWindow()Z

    move-result p1

    if-nez p1, :cond_4

    .line 21
    invoke-interface {p3}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isWidgetItem()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-interface {p3}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isStackedWidgetItem()Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    move v0, v1

    :cond_3
    :goto_2
    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->setPosition(Z)V

    :cond_4
    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Landroid/view/View;Landroid/graphics/PointF;ILkotlin/jvm/internal/f;)V
    .locals 7

    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_0

    .line 22
    new-instance p6, Landroid/graphics/PointF;

    const/4 p7, 0x0

    invoke-direct {p6, p7, p7}, Landroid/graphics/PointF;-><init>(FF)V

    :cond_0
    move-object v6, p6

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 23
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Landroid/view/View;Landroid/graphics/PointF;)V

    return-void
.end method

.method private final adjustXPositionNotToClip(Landroid/widget/FrameLayout$LayoutParams;I)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->screen:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popupWidth:I

    add-int/2addr v1, p2

    sub-int v1, v0, v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getPopupHorizontalMinMargin()I

    move-result v2

    iget-object v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->insets:Landroid/graphics/Insets;

    iget v3, v3, Landroid/graphics/Insets;->left:I

    add-int/2addr v2, v3

    if-ge p2, v2, :cond_0

    iget-object p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getPopupHorizontalMinMargin()I

    move-result p2

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->insets:Landroid/graphics/Insets;

    iget v1, v1, Landroid/graphics/Insets;->left:I

    add-int/2addr p2, v1

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getPopupHorizontalMinMargin()I

    move-result v2

    iget-object v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->insets:Landroid/graphics/Insets;

    iget v3, v3, Landroid/graphics/Insets;->right:I

    add-int/2addr v2, v3

    if-ge v1, v2, :cond_1

    iget p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popupWidth:I

    sub-int p2, v0, p2

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getPopupHorizontalMinMargin()I

    move-result v1

    sub-int/2addr p2, v1

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->insets:Landroid/graphics/Insets;

    iget v1, v1, Landroid/graphics/Insets;->right:I

    sub-int/2addr p2, v1

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    goto :goto_0

    :cond_1
    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    :goto_0
    iget p2, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popupWidth:I

    add-int/2addr p2, p0

    sub-int/2addr v0, p2

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    return-void
.end method

.method private final adjustYPositionNotToClip(Landroid/widget/FrameLayout$LayoutParams;I)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->screen:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popupHeight:I

    add-int/2addr v1, p2

    sub-int v1, v0, v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getPopupTopMinMargin()I

    move-result v2

    if-ge p2, v2, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getPopupTopMinMargin()I

    move-result p0

    iput p0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getPopupBottomMinMargin()I

    move-result v2

    iget-object v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->insets:Landroid/graphics/Insets;

    iget v3, v3, Landroid/graphics/Insets;->bottom:I

    add-int/2addr v2, v3

    if-ge v1, v2, :cond_1

    iget p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popupHeight:I

    sub-int/2addr v0, p2

    iget-object p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getPopupBottomMinMargin()I

    move-result p2

    sub-int/2addr v0, p2

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->insets:Landroid/graphics/Insets;

    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    sub-int/2addr v0, p0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    goto :goto_0

    :cond_1
    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    :goto_0
    return-void
.end method

.method private final getDescendantCoordRelativeToAncestor(Landroid/view/View;Landroid/view/View;[F)F
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    move-object v1, p1

    :goto_0
    if-eq v1, p2, :cond_2

    if-eqz v1, :cond_2

    if-eq v1, p1, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getScrollX()I

    move-result v2

    int-to-float v2, v2

    neg-float v2, v2

    invoke-virtual {v1}, Landroid/view/View;->getScrollY()I

    move-result v3

    int-to-float v3, v3

    neg-float v3, v3

    invoke-direct {p0, p3, v2, v3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->offsetPoints([FFF)V

    :cond_0
    invoke-virtual {v1}, Landroid/view/View;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v2

    invoke-virtual {v2, p3}, Landroid/graphics/Matrix;->mapPoints([F)V

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0, p3, v2, v3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->offsetPoints([FFF)V

    invoke-virtual {v1}, Landroid/view/View;->getScaleX()F

    move-result v2

    mul-float/2addr v0, v2

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    if-nez v2, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.view.View"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/View;

    goto :goto_0

    :cond_2
    return v0
.end method

.method private final getDescendantRectRelativeToSelf(Landroid/view/View;Landroid/graphics/Rect;)F
    .locals 6

    const/4 v0, 0x4

    new-array v0, v0, [F

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput v2, v0, v1

    const/4 v3, 0x1

    aput v2, v0, v3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/4 v4, 0x2

    aput v2, v0, v4

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v5, 0x3

    aput v2, v0, v5

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->screen:Landroid/view/ViewGroup;

    invoke-direct {p0, p1, v2, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->getDescendantCoordRelativeToAncestor(Landroid/view/View;Landroid/view/View;[F)F

    move-result p0

    aget p1, v0, v1

    aget v2, v0, v4

    invoke-static {p1, v2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {p1}, Ltm/a;->m0(F)I

    move-result p1

    iput p1, p2, Landroid/graphics/Rect;->left:I

    aget p1, v0, v3

    aget v2, v0, v5

    invoke-static {p1, v2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {p1}, Ltm/a;->m0(F)I

    move-result p1

    iput p1, p2, Landroid/graphics/Rect;->top:I

    aget p1, v0, v1

    aget v1, v0, v4

    invoke-static {p1, v1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {p1}, Ltm/a;->m0(F)I

    move-result p1

    iput p1, p2, Landroid/graphics/Rect;->right:I

    aget p1, v0, v3

    aget v0, v0, v5

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {p1}, Ltm/a;->m0(F)I

    move-result p1

    iput p1, p2, Landroid/graphics/Rect;->bottom:I

    return p0
.end method

.method private final getLocationForAnchor()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->anchorViewRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popupHeight:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->spacing:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getPopupTopMinMargin()I

    move-result v1

    if-lt v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->anchorViewRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->spacing:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popupHeight:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getArrowInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;->getHeight()I

    move-result v1

    add-int/2addr v1, v0

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->screen:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getPopupBottomMinMargin()I

    move-result v2

    sub-int/2addr v0, v2

    if-gt v1, v0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->isLandscapeMode:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->anchorViewRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popupWidth:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->spacing:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->screen:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->insets:Landroid/graphics/Insets;

    iget v2, v2, Landroid/graphics/Insets;->right:I

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getPopupHorizontalMinMargin()I

    move-result v2

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_2

    const/16 p0, 0x11

    return p0

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->anchorViewRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popupWidth:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->spacing:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->insets:Landroid/graphics/Insets;

    iget v1, v1, Landroid/graphics/Insets;->left:I

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getPopupHorizontalMinMargin()I

    move-result v2

    add-int/2addr v2, v1

    if-lt v0, v2, :cond_3

    const/16 p0, 0x10

    return p0

    :cond_3
    iget v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->spacing:I

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->getLocationForAnchorByTouchArea(I)I

    move-result p0

    return p0
.end method

.method private final getLocationForAnchorByTouchArea(I)I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->anchorViewRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->latestTouchPoint:Landroid/graphics/PointF;

    iget v2, v1, Landroid/graphics/PointF;->x:F

    float-to-int v2, v2

    iput v2, v0, Landroid/graphics/Rect;->right:I

    iput v2, v0, Landroid/graphics/Rect;->left:I

    iget v1, v1, Landroid/graphics/PointF;->y:F

    float-to-int v1, v1

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    iput v1, v0, Landroid/graphics/Rect;->top:I

    iget v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popupHeight:I

    sub-int/2addr v1, v0

    sub-int/2addr v1, p1

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getPopupTopMinMargin()I

    move-result p0

    if-lt v1, p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    :goto_0
    return p0
.end method

.method private final getTargetObjectLocation(Landroid/graphics/Rect;)V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->itemView:Landroid/view/View;

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->getDescendantRectRelativeToSelf(Landroid/view/View;Landroid/graphics/Rect;)F

    iget v0, p1, Landroid/graphics/Rect;->top:I

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    add-int/2addr v1, v0

    iput v1, p1, Landroid/graphics/Rect;->top:I

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->itemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getStyle()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    iget v1, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/IconStyle;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v2

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    add-int/2addr v1, v2

    iput v1, p1, Landroid/graphics/Rect;->bottom:I

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->isHorizontalIcon:Z

    if-eqz v1, :cond_3

    iget v1, p1, Landroid/graphics/Rect;->left:I

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->itemView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p0

    add-int/2addr p0, v1

    iput p0, p1, Landroid/graphics/Rect;->left:I

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v3

    :cond_1
    add-int/2addr p0, v3

    iput p0, p1, Landroid/graphics/Rect;->right:I

    goto :goto_1

    :cond_2
    iget v0, p1, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->itemView:Landroid/view/View;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getScale(Landroid/view/View;)F

    move-result p0

    mul-float/2addr p0, v1

    add-float/2addr p0, v0

    float-to-int p0, p0

    iput p0, p1, Landroid/graphics/Rect;->bottom:I

    :cond_3
    :goto_1
    return-void
.end method

.method private final offsetPoints([FFF)V
    .locals 2

    const/4 p0, 0x0

    :goto_0
    array-length v0, p1

    if-ge p0, v0, :cond_0

    aget v0, p1, p0

    add-float/2addr v0, p2

    aput v0, p1, p0

    add-int/lit8 v0, p0, 0x1

    aget v1, p1, v0

    add-float/2addr v1, p3

    aput v1, p1, v0

    add-int/lit8 p0, p0, 0x2

    goto :goto_0

    :cond_0
    return-void
.end method

.method private final setPivot()V
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popup:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->locationRelativeToAnchor:I

    and-int/lit8 v2, v1, 0x10

    const/4 v3, 0x0

    if-nez v2, :cond_0

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->anchorViewRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_1

    :cond_0
    const/16 v2, 0x10

    if-ne v1, v2, :cond_1

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popupWidth:I

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    int-to-float v1, v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    :goto_1
    iget v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->locationRelativeToAnchor:I

    and-int/lit8 v4, v2, 0x10

    if-eqz v4, :cond_2

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->anchorViewRect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    sub-int/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_2

    :cond_2
    if-nez v2, :cond_3

    iget v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popupHeight:I

    :cond_3
    int-to-float v0, v3

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    :goto_2
    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popup:Landroid/view/View;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-virtual {v2, v1}, Landroid/view/View;->setPivotX(F)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popup:Landroid/view/View;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setPivotY(F)V

    return-void
.end method

.method private final setPosition(Z)V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popup:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popupWidth:I

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popup:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popupHeight:I

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getPopupGapBetweenWidget()I

    move-result p1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getPopupGapBetweenIcon()I

    move-result p1

    :goto_0
    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->spacing:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->getLocationForAnchor()I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->locationRelativeToAnchor:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->setXPosition()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->setYPosition()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->setPivot()V

    return-void
.end method

.method private final setXPosition()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popup:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->locationRelativeToAnchor:I

    const/16 v2, 0x10

    if-eq v1, v2, :cond_1

    const/16 v2, 0x11

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->anchorViewRect:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->right:I

    iget v1, v1, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v1

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popupWidth:I

    sub-int/2addr v2, v1

    div-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->anchorViewRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    iget v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->spacing:I

    add-int/2addr v2, v1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->anchorViewRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    iget v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->spacing:I

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popupWidth:I

    sub-int v2, v1, v2

    :goto_0
    invoke-direct {p0, v0, v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->adjustXPositionNotToClip(Landroid/widget/FrameLayout$LayoutParams;I)V

    return-void
.end method


# virtual methods
.method public final getAnchorView()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->anchorViewRect:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final getArrowXPosition()I
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popup:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->anchorViewRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Rect;->centerX()I

    move-result p0

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    sub-int/2addr p0, v0

    return p0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getLocationRelativeToAnchor()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->locationRelativeToAnchor:I

    return p0
.end method

.method public final getScreen()Landroid/view/ViewGroup;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->screen:Landroid/view/ViewGroup;

    return-object p0
.end method

.method public final isAboveAnchor()Z
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->locationRelativeToAnchor:I

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isLocatedUpAndDown()Z
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->locationRelativeToAnchor:I

    and-int/lit8 p0, p0, 0x10

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final setYPosition()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popup:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->locationRelativeToAnchor:I

    if-eqz v1, :cond_1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->anchorViewRect:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->top:I

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v2, v1

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popupHeight:I

    sub-int/2addr v2, v1

    div-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->anchorViewRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    iget v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->spacing:I

    add-int/2addr v2, v1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->anchorViewRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->spacing:I

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->popupHeight:I

    sub-int v2, v1, v2

    :goto_0
    invoke-direct {p0, v0, v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->adjustYPositionNotToClip(Landroid/widget/FrameLayout$LayoutParams;I)V

    return-void
.end method
