.class public final Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;
.super Landroid/widget/LinearLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/touch/TouchController;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/widget/WidgetResizableFrame$Companion;
    }
.end annotation


# static fields
.field private static final BOTTOM:I = 0x3

.field public static final Companion:Lcom/honeyspace/ui/common/widget/WidgetResizableFrame$Companion;

.field private static final HANDLES_COUNT:I = 0x4

.field private static final INVALID:I = -0x1

.field private static final LEFT:I = 0x0

.field private static final RESIZE_THRESHOLD:F = 0.66f

.field private static final RIGHT:I = 0x2

.field private static final TOP:I = 0x1

.field private static final VALID:I = 0x64


# instance fields
.field private final backgroundPadding:I

.field private final cellHeight:I

.field private final cellWidth:I

.field private final cellX:I

.field private final cellY:I

.field private currentDraggingHandle:I

.field private dismissRequestLambda:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private final dragHandles:[Landroid/view/View;

.field private edgeFrame:Landroid/view/View;

.field private final frameLineCenter:I

.field private final handleTouchOffset:I

.field private isActiveResize:Z

.field private isHorizontallyResizable:Z

.field private isLocked:Z

.field private final isRtl:Z

.field private isTouchDownExist:Z

.field private isVerticallyResizable:Z

.field private final minimumFrameSize:I

.field private onDetachedFromWindowLambda:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field public quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

.field private final saLogging$delegate:Lmm/d;

.field private spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

.field private final tag:Ljava/lang/String;

.field private targetItemId:I

.field private final touchDownCoordinate:Landroid/graphics/Point;

.field private final touchDownDiff:Landroid/graphics/Point;

.field private final viewRect:Landroid/graphics/Rect;

.field private widgetResizableFrameListener:Lcom/honeyspace/ui/common/widget/WidgetResizableFrameListener;

.field public widgetSizeUtil:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->Companion:Lcom/honeyspace/ui/common/widget/WidgetResizableFrame$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IIIIZ)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->cellX:I

    iput p3, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->cellY:I

    iput p4, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->cellWidth:I

    iput p5, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->cellHeight:I

    iput-boolean p6, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isRtl:Z

    const-string p2, "WidgetResizableFrame"

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->tag:Ljava/lang/String;

    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->touchDownDiff:Landroid/graphics/Point;

    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2}, Landroid/graphics/Point;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->touchDownCoordinate:Landroid/graphics/Point;

    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->viewRect:Landroid/graphics/Rect;

    const/4 p2, 0x4

    new-array p2, p2, [Landroid/view/View;

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    const/4 p2, -0x1

    iput p2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->targetItemId:I

    iput p2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->currentDraggingHandle:I

    new-instance p2, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame$saLogging$2;

    invoke-direct {p2, p1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame$saLogging$2;-><init>(Landroid/content/Context;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->saLogging$delegate:Lmm/d;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/honeyspace/ui/common/R$dimen;->resize_frame_touch_target_length:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    mul-int/lit8 p2, p2, 0x2

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p4, Lcom/honeyspace/ui/common/R$dimen;->resize_frame_background_padding:I

    invoke-virtual {p3, p4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    iput p3, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->backgroundPadding:I

    add-int/2addr p3, p2

    iput p3, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->handleTouchOffset:I

    mul-int/lit8 p2, p2, 0x2

    iput p2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->minimumFrameSize:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/honeyspace/ui/common/R$dimen;->resize_frame_margin:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p4, Lcom/honeyspace/ui/common/R$dimen;->resize_frame_line_thickness:I

    invoke-virtual {p3, p4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    div-int/lit8 p3, p3, 0x2

    add-int/2addr p3, p2

    iput p3, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->frameLineCenter:I

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lcom/honeyspace/ui/common/R$layout;->widget_resizable_frame:I

    invoke-virtual {p1, p2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->initViews()V

    return-void
.end method

.method private final applyToWidgetLayoutParams(Landroid/view/View;Landroid/graphics/Point;Landroid/graphics/Point;)V
    .locals 17

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v3, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    iget v4, v1, Landroid/graphics/Point;->x:I

    invoke-virtual {v3, v4}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setCellHSpan(I)V

    iget v4, v1, Landroid/graphics/Point;->y:I

    invoke-virtual {v3, v4}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setCellVSpan(I)V

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v4

    iget v5, v2, Landroid/graphics/Point;->x:I

    add-int/2addr v4, v5

    invoke-virtual {v3, v4}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setCellX(I)V

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v4

    iget v2, v2, Landroid/graphics/Point;->y:I

    add-int/2addr v4, v2

    invoke-virtual {v3, v4}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setCellY(I)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getWidgetSizeUtil$uicommon_release()Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    move-result-object v5

    iget v6, v1, Landroid/graphics/Point;->x:I

    iget v7, v1, Landroid/graphics/Point;->y:I

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getWidgetSizeUtil$uicommon_release()Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->getWorkspaceScreenSize()Landroid/graphics/Point;

    move-result-object v8

    const/4 v14, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x18

    const/4 v12, 0x0

    const/4 v9, 0x0

    invoke-static/range {v5 .. v12}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->getWidgetSizePx$default(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;IILandroid/graphics/Point;Landroid/graphics/Point;ZILjava/lang/Object;)Landroid/util/Size;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getWidgetSizeUtil$uicommon_release()Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    move-result-object v9

    iget v10, v1, Landroid/graphics/Point;->x:I

    iget v11, v1, Landroid/graphics/Point;->y:I

    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v12

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v13

    const/16 v15, 0x10

    const/16 v16, 0x0

    invoke-static/range {v9 .. v16}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->calculateWidgetSize$default(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;IIIILandroid/graphics/Point;ILjava/lang/Object;)Lcom/honeyspace/ui/common/widget/ResizeResult;

    move-result-object v1

    instance-of v2, v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v2, :cond_0

    check-cast v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setResizeScaleResult(Lcom/honeyspace/ui/common/widget/ResizeResult;)V

    invoke-virtual {v3, v1}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setResizeResult(Lcom/honeyspace/ui/common/widget/ResizeResult;)V

    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->setupLayoutParams()V

    return-void
.end method

.method private final beginResizeIfPointInRegion(II)Z
    .locals 9

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isHorizontallyResizable:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget v3, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->handleTouchOffset:I

    if-ge p1, v3, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget v4, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->handleTouchOffset:I

    sub-int/2addr v0, v4

    if-le p1, v0, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    move v0, v2

    :goto_1
    iget-boolean v4, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isVerticallyResizable:Z

    if-eqz v4, :cond_2

    iget v5, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->handleTouchOffset:I

    if-ge p2, v5, :cond_2

    move v5, v1

    goto :goto_2

    :cond_2
    move v5, v2

    :goto_2
    if-eqz v4, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v4

    iget v6, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->handleTouchOffset:I

    sub-int/2addr v4, v6

    if-le p2, v4, :cond_3

    move v4, v1

    goto :goto_3

    :cond_3
    move v4, v2

    :goto_3
    iget-object v6, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->touchDownDiff:Landroid/graphics/Point;

    iput v2, v6, Landroid/graphics/Point;->x:I

    iput v2, v6, Landroid/graphics/Point;->y:I

    if-eqz v3, :cond_4

    iget v7, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->frameLineCenter:I

    sub-int v7, p1, v7

    iput v7, v6, Landroid/graphics/Point;->x:I

    :cond_4
    if-eqz v0, :cond_5

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v7

    iget v8, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->frameLineCenter:I

    sub-int/2addr v7, v8

    sub-int/2addr p1, v7

    iput p1, v6, Landroid/graphics/Point;->x:I

    :cond_5
    if-eqz v5, :cond_6

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->touchDownDiff:Landroid/graphics/Point;

    iget v6, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->frameLineCenter:I

    sub-int v6, p2, v6

    iput v6, p1, Landroid/graphics/Point;->y:I

    :cond_6
    if-eqz v4, :cond_7

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->touchDownDiff:Landroid/graphics/Point;

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v6

    iget v7, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->frameLineCenter:I

    sub-int/2addr v6, v7

    sub-int/2addr p2, v6

    iput p2, p1, Landroid/graphics/Point;->y:I

    :cond_7
    if-nez v3, :cond_9

    if-nez v0, :cond_9

    if-nez v5, :cond_9

    if-eqz v4, :cond_8

    goto :goto_4

    :cond_8
    move v1, v2

    :cond_9
    :goto_4
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "beginResizeIfPointInRegion - "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1
.end method

.method private final getCorrectedTouchPosition(Landroid/view/MotionEvent;)Landroid/graphics/Point;
    .locals 3

    if-nez p1, :cond_0

    new-instance p0, Landroid/graphics/Point;

    invoke-direct {p0}, Landroid/graphics/Point;-><init>()V

    return-object p0

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [I

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    check-cast p0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationInWindow([I)V

    :cond_2
    new-instance p0, Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    invoke-static {v1}, Ltm/a;->m0(F)I

    move-result v1

    const/4 v2, 0x0

    aget v2, v0, v2

    sub-int/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    invoke-static {p1}, Ltm/a;->m0(F)I

    move-result p1

    const/4 v2, 0x1

    aget v0, v0, v2

    sub-int/2addr p1, v0

    invoke-direct {p0, v1, p1}, Landroid/graphics/Point;-><init>(II)V

    return-object p0
.end method

.method private final getDefaultInset()Landroid/graphics/Rect;
    .locals 5

    new-instance v0, Landroid/graphics/Rect;

    iget v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->backgroundPadding:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getDefaultPadding()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->backgroundPadding:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getDefaultPadding()Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->top:I

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->backgroundPadding:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getDefaultPadding()Landroid/graphics/Rect;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Rect;->right:I

    sub-int/2addr v3, v4

    iget v4, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->backgroundPadding:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getDefaultPadding()Landroid/graphics/Rect;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v4, p0

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method private final getDefaultPadding()Landroid/graphics/Rect;
    .locals 4

    sget-object v0, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->Companion:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$Companion;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "context"

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, p0, v3, v1, v2}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$Companion;->getDefaultWidgetPadding$default(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil$Companion;Landroid/content/Context;FILjava/lang/Object;)Landroid/graphics/Rect;

    move-result-object p0

    return-object p0
.end method

.method private final getSaLogging()Lcom/honeyspace/common/log/SALogging;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->saLogging$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    return-object p0
.end method

.method private final getWidgetRemainedSpan(FI)I
    .locals 1

    const/4 p0, 0x0

    const/4 v0, 0x1

    if-ltz p2, :cond_0

    const p2, 0x3f28f5c3    # 0.66f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_2

    goto :goto_0

    :cond_0
    const p2, 0x3eae147a    # 0.33999997f

    cmpg-float p1, p1, p2

    if-gez p1, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    move p0, v0

    :cond_2
    :goto_1
    return p0
.end method

.method private final handleTouchDown(Landroid/graphics/Point;)Z
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->touchDownDiff:Landroid/graphics/Point;

    const/4 v1, 0x0

    iput v1, v0, Landroid/graphics/Point;->x:I

    iput v1, v0, Landroid/graphics/Point;->y:I

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->getHitRect(Landroid/graphics/Rect;)V

    iget v2, p1, Landroid/graphics/Point;->x:I

    iget v3, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p1, Landroid/graphics/Point;->x:I

    invoke-virtual {p0}, Landroid/view/View;->getX()F

    move-result v2

    float-to-int v2, v2

    sub-int/2addr v0, v2

    iget p1, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {p0}, Landroid/view/View;->getY()F

    move-result v2

    float-to-int v2, v2

    sub-int/2addr p1, v2

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->beginResizeIfPointInRegion(II)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1
.end method

.method private final initViews()V
    .locals 8

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$color;->app_widget_resize_frame_color:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getColorStateList(ILandroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    sget v3, Lcom/honeyspace/ui/common/R$id;->widget_resize_left_handle:I

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    sget v3, Lcom/honeyspace/ui/common/R$id;->widget_resize_top_handle:I

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v1, v5

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    sget v3, Lcom/honeyspace/ui/common/R$id;->widget_resize_right_handle:I

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const/4 v6, 0x2

    aput-object v3, v1, v6

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    sget v3, Lcom/honeyspace/ui/common/R$id;->widget_resize_bottom_handle:I

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const/4 v7, 0x3

    aput-object v3, v1, v7

    sget v1, Lcom/honeyspace/ui/common/R$id;->widget_resize_frame:I

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-string v3, "findViewById(R.id.widget_resize_frame)"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->edgeFrame:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getForegroundTintList()Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->edgeFrame:Landroid/view/View;

    if-eqz v1, :cond_4

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    aget-object v1, v1, v4

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    :goto_0
    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    aget-object v1, v1, v5

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    :goto_1
    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    aget-object v1, v1, v6

    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    :goto_2
    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    aget-object p0, p0, v7

    if-nez p0, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    goto :goto_3

    :cond_4
    const-string p0, "edgeFrame"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    :goto_3
    return-void
.end method

.method private final insertDismissEventLog(Ljava/lang/String;)V
    .locals 10

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "103"

    const-string v3, "1034"

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x2

    new-array v7, v7, [Lmm/f;

    new-instance v8, Lmm/f;

    const-string v9, "det"

    invoke-direct {v8, v9, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x0

    aput-object v8, v7, p1

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz p0, :cond_1

    instance-of p0, p0, Landroid/appwidget/AppWidgetHostView;

    if-eqz p0, :cond_0

    const-string p0, "1"

    goto :goto_0

    :cond_0
    const-string p0, "2"

    :goto_0
    new-instance p1, Lmm/f;

    const-string v8, "type"

    invoke-direct {p1, v8, p0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x1

    aput-object p1, v7, p0

    invoke-static {v7}, Lnm/u;->v0([Lmm/f;)Ljava/util/LinkedHashMap;

    move-result-object v7

    const/16 v8, 0x18

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :cond_1
    const-string p0, "spannableView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final insertOnFrameCreationEventLog()V
    .locals 10

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "103"

    const-string v3, "1033"

    const-wide/16 v4, 0x0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz p0, :cond_1

    instance-of p0, p0, Landroid/appwidget/AppWidgetHostView;

    if-eqz p0, :cond_0

    const-string p0, "1"

    goto :goto_0

    :cond_0
    const-string p0, "2"

    :goto_0
    move-object v6, p0

    const/4 v7, 0x0

    const/16 v8, 0x28

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :cond_1
    const-string p0, "spannableView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final insertOnResizeEventLog()V
    .locals 10

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "102"

    const-string v3, "1048"

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    new-array v7, v7, [Lmm/f;

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz p0, :cond_1

    instance-of p0, p0, Landroid/appwidget/AppWidgetHostView;

    if-eqz p0, :cond_0

    const-string p0, "1"

    goto :goto_0

    :cond_0
    const-string p0, "2"

    :goto_0
    new-instance v8, Lmm/f;

    const-string v9, "det"

    invoke-direct {v8, v9, p0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p0, 0x0

    aput-object v8, v7, p0

    invoke-static {v7}, Lnm/u;->v0([Lmm/f;)Ljava/util/LinkedHashMap;

    move-result-object v7

    const/16 v8, 0x18

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :cond_1
    const-string p0, "spannableView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final isInResizeThreshold(F)Z
    .locals 0

    const p0, 0x3eae147a    # 0.33999997f

    cmpg-float p0, p1, p0

    if-ltz p0, :cond_1

    const p0, 0x3f28f5c3    # 0.66f

    cmpl-float p0, p1, p0

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private final prepareForResize(Landroid/graphics/Point;)Z
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->touchDownCoordinate:Landroid/graphics/Point;

    iget v1, p1, Landroid/graphics/Point;->x:I

    iput v1, v0, Landroid/graphics/Point;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    iput p1, v0, Landroid/graphics/Point;->y:I

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->viewRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/view/View;->getX()F

    move-result v0

    float-to-int v0, v0

    iput v0, p1, Landroid/graphics/Rect;->left:I

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->viewRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/view/View;->getY()F

    move-result v0

    float-to-int v0, v0

    iput v0, p1, Landroid/graphics/Rect;->top:I

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->viewRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/view/View;->getX()F

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p1, Landroid/graphics/Rect;->right:I

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->viewRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/view/View;->getY()F

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    iget p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->currentDraggingHandle:I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->setDragHandlesVisibility()V

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    array-length p1, p0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p1, :cond_3

    aget-object v2, p0, v1

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move v2, v0

    :goto_1
    if-eqz v2, :cond_2

    move v0, v3

    goto :goto_2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return v0
.end method

.method private final requestDismiss(Ljava/lang/String;)V
    .locals 1

    const-string v0, "requestDismiss"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dismissRequestLambda:Lum/c;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private final resizeAndUpdateWidget(FLandroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;FLcom/honeyspace/ui/common/CellLayout$LayoutParams;Landroid/graphics/Point;)Z
    .locals 3

    iget v0, p2, Landroid/graphics/Point;->x:I

    iget v1, p2, Landroid/graphics/Point;->y:I

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isInResizeThreshold(F)Z

    move-result v2

    if-eqz v2, :cond_0

    iget v0, p3, Landroid/graphics/Point;->x:I

    iget v2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->cellWidth:I

    div-int/2addr v0, v2

    iget v2, p4, Landroid/graphics/Point;->x:I

    invoke-direct {p0, p1, v2}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getWidgetRemainedSpan(FI)I

    move-result p1

    add-int/2addr v0, p1

    :cond_0
    invoke-direct {p0, p5}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isInResizeThreshold(F)Z

    move-result p1

    if-eqz p1, :cond_1

    iget p1, p3, Landroid/graphics/Point;->y:I

    iget p3, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->cellHeight:I

    div-int/2addr p1, p3

    iget p3, p4, Landroid/graphics/Point;->y:I

    invoke-direct {p0, p5, p3}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getWidgetRemainedSpan(FI)I

    move-result p3

    add-int v1, p1, p3

    :cond_1
    iget p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->cellX:I

    const/4 p3, 0x0

    if-gt v0, p1, :cond_12

    iget p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->cellY:I

    if-gt v1, p1, :cond_12

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

    const/4 p4, 0x0

    const-string p5, "spannableView"

    if-eqz p1, :cond_11

    invoke-interface {p1}, Lcom/honeyspace/ui/common/widget/SpannableView;->getMinSpanX()I

    move-result p1

    if-lt v0, p1, :cond_12

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz p1, :cond_10

    invoke-interface {p1}, Lcom/honeyspace/ui/common/widget/SpannableView;->getMinSpanY()I

    move-result p1

    if-lt v1, p1, :cond_12

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz p1, :cond_f

    invoke-interface {p1}, Lcom/honeyspace/ui/common/widget/SpannableView;->getMaxSpanX()I

    move-result p1

    if-gt v0, p1, :cond_12

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz p1, :cond_e

    invoke-interface {p1}, Lcom/honeyspace/ui/common/widget/SpannableView;->getMaxSpanY()I

    move-result p1

    if-le v1, p1, :cond_2

    goto/16 :goto_7

    :cond_2
    invoke-virtual {p6}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellHSpan()I

    move-result p1

    const/4 p4, -0x1

    const/4 p5, 0x1

    if-eq p1, v0, :cond_7

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isRtl:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    const/4 v2, 0x2

    aget-object p1, p1, v2

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    aget-object p1, p1, p3

    :goto_0
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_4

    move p1, p5

    goto :goto_1

    :cond_4
    move p1, p3

    :goto_1
    if-eqz p1, :cond_6

    invoke-virtual {p6}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellHSpan()I

    move-result p1

    if-le v0, p1, :cond_5

    move p1, p4

    goto :goto_2

    :cond_5
    move p1, p5

    :goto_2
    iput p1, p7, Landroid/graphics/Point;->x:I

    :cond_6
    move p1, p5

    goto :goto_3

    :cond_7
    move p1, p3

    :goto_3
    invoke-virtual {p6}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellVSpan()I

    move-result v2

    if-eq v2, v1, :cond_b

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    aget-object p1, p1, p5

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_8

    move p1, p5

    goto :goto_4

    :cond_8
    move p1, p3

    :goto_4
    if-eqz p1, :cond_a

    invoke-virtual {p6}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellVSpan()I

    move-result p1

    if-le v1, p1, :cond_9

    goto :goto_5

    :cond_9
    move p4, p5

    :goto_5
    iput p4, p7, Landroid/graphics/Point;->y:I

    :cond_a
    move p1, p5

    :cond_b
    if-eqz p1, :cond_d

    invoke-virtual {p6}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result p1

    iget p4, p7, Landroid/graphics/Point;->x:I

    add-int/2addr p1, p4

    add-int/2addr p1, v0

    iget p4, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->cellX:I

    if-gt p1, p4, :cond_d

    invoke-virtual {p6}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result p1

    iget p4, p7, Landroid/graphics/Point;->x:I

    add-int/2addr p1, p4

    if-ltz p1, :cond_d

    invoke-virtual {p6}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result p1

    iget p4, p7, Landroid/graphics/Point;->y:I

    add-int/2addr p1, p4

    add-int/2addr p1, v1

    iget p0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->cellY:I

    if-gt p1, p0, :cond_d

    invoke-virtual {p6}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result p0

    iget p1, p7, Landroid/graphics/Point;->y:I

    add-int/2addr p0, p1

    if-gez p0, :cond_c

    goto :goto_6

    :cond_c
    iput v0, p2, Landroid/graphics/Point;->x:I

    iput v1, p2, Landroid/graphics/Point;->y:I

    return p5

    :cond_d
    :goto_6
    return p3

    :cond_e
    invoke-static {p5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p4

    :cond_f
    invoke-static {p5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p4

    :cond_10
    invoke-static {p5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p4

    :cond_11
    invoke-static {p5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p4

    :cond_12
    :goto_7
    return p3
.end method

.method private final resizeWidgetIfNeeded(Landroid/graphics/Point;Landroid/graphics/Point;)V
    .locals 15

    move-object v8, p0

    move-object/from16 v3, p1

    iget-object v0, v8, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

    const-string v9, "spannableView"

    const/4 v10, 0x0

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/honeyspace/ui/common/widget/SpannableView;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    move-object v11, v0

    goto :goto_0

    :cond_0
    move-object v11, v10

    :goto_0
    if-nez v11, :cond_1

    return-void

    :cond_1
    iget v0, v3, Landroid/graphics/Point;->x:I

    iget v1, v8, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->cellWidth:I

    rem-int/2addr v0, v1

    int-to-float v0, v0

    int-to-float v1, v1

    div-float v1, v0, v1

    iget v0, v3, Landroid/graphics/Point;->y:I

    iget v2, v8, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->cellHeight:I

    rem-int/2addr v0, v2

    int-to-float v0, v0

    int-to-float v2, v2

    div-float v5, v0, v2

    new-instance v12, Landroid/graphics/Point;

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellHSpan()I

    move-result v0

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellVSpan()I

    move-result v2

    invoke-direct {v12, v0, v2}, Landroid/graphics/Point;-><init>(II)V

    new-instance v13, Landroid/graphics/Point;

    const/4 v14, 0x0

    invoke-direct {v13, v14, v14}, Landroid/graphics/Point;-><init>(II)V

    move-object v0, p0

    move-object v2, v12

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object v6, v11

    move-object v7, v13

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->resizeAndUpdateWidget(FLandroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;FLcom/honeyspace/ui/common/CellLayout$LayoutParams;Landroid/graphics/Point;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, v8, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->widgetResizableFrameListener:Lcom/honeyspace/ui/common/widget/WidgetResizableFrameListener;

    if-eqz v0, :cond_5

    new-instance v1, Landroid/graphics/Point;

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v2

    iget v3, v13, Landroid/graphics/Point;->x:I

    add-int/2addr v2, v3

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v3

    iget v4, v13, Landroid/graphics/Point;->y:I

    add-int/2addr v3, v4

    invoke-direct {v1, v2, v3}, Landroid/graphics/Point;-><init>(II)V

    iget v2, v8, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->targetItemId:I

    invoke-interface {v0, v1, v12, v2, v14}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrameListener;->onWidgetResizeReordered(Landroid/graphics/Point;Landroid/graphics/Point;IZ)Z

    move-result v0

    if-eqz v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "resizeWidget span : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v8, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Lcom/honeyspace/ui/common/widget/SpannableView;->getView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0, v12, v13}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->applyToWidgetLayoutParams(Landroid/view/View;Landroid/graphics/Point;Landroid/graphics/Point;)V

    iget-object v0, v8, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lcom/honeyspace/ui/common/widget/SpannableView;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    iget-object v0, v8, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz v0, :cond_2

    iget v1, v12, Landroid/graphics/Point;->x:I

    iget v2, v12, Landroid/graphics/Point;->y:I

    new-instance v3, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame$resizeWidgetIfNeeded$1;

    invoke-direct {v3, p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame$resizeWidgetIfNeeded$1;-><init>(Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;)V

    invoke-interface {v0, v1, v2, v3}, Lcom/honeyspace/ui/common/widget/SpannableView;->updateWidgetSize(IILum/g;)V

    goto :goto_1

    :cond_2
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_3
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_4
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_5
    const-string v0, "widgetResizableFrameListener"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10

    :cond_6
    :goto_1
    return-void

    :cond_7
    invoke-static {v9}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v10
.end method

.method private final restoreDragHandlesVisibility()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    if-nez v4, :cond_0

    goto :goto_1

    :cond_0
    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isLocked:Z

    if-eqz v0, :cond_2

    return-void

    :cond_2
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isHorizontallyResizable:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    aget-object v0, v0, v2

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    if-nez v0, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_5
    :goto_3
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isVerticallyResizable:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    if-nez v0, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_4
    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    const/4 v0, 0x3

    aget-object p0, p0, v0

    if-nez p0, :cond_7

    goto :goto_5

    :cond_7
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_8
    :goto_5
    return-void
.end method

.method private final setDragHandleVisibility()V
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_6

    rem-int/lit8 v2, v1, 0x2

    if-nez v2, :cond_0

    iget-boolean v3, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isHorizontallyResizable:Z

    if-eqz v3, :cond_2

    :cond_0
    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    iget-boolean v2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isVerticallyResizable:Z

    if-eqz v2, :cond_2

    :cond_1
    iget-boolean v2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isLocked:Z

    if-eqz v2, :cond_4

    :cond_2
    iget-object v2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    aget-object v2, v2, v1

    if-nez v2, :cond_3

    goto :goto_1

    :cond_3
    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_4
    iget-object v2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    aget-object v2, v2, v1

    if-nez v2, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_6
    return-void
.end method

.method private final setDragHandlesVisibility()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    if-nez v4, :cond_0

    goto :goto_1

    :cond_0
    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isHorizontallyResizable:Z

    const/16 v1, 0x64

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->touchDownCoordinate:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    iget-object v3, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->viewRect:Landroid/graphics/Rect;

    iget v4, v3, Landroid/graphics/Rect;->left:I

    sub-int v4, v0, v4

    iget v5, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->handleTouchOffset:I

    if-ge v4, v5, :cond_3

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    aget-object v0, v0, v2

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    iput v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->currentDraggingHandle:I

    goto :goto_4

    :cond_3
    iget v3, v3, Landroid/graphics/Rect;->right:I

    sub-int/2addr v3, v0

    if-ge v3, v5, :cond_5

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    const/4 v3, 0x2

    aget-object v0, v0, v3

    if-nez v0, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_3
    iput v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->currentDraggingHandle:I

    :cond_5
    :goto_4
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isVerticallyResizable:Z

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->touchDownCoordinate:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    iget-object v3, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->viewRect:Landroid/graphics/Rect;

    iget v4, v3, Landroid/graphics/Rect;->top:I

    sub-int v4, v0, v4

    iget v5, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->handleTouchOffset:I

    if-ge v4, v5, :cond_7

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    const/4 v3, 0x1

    aget-object v0, v0, v3

    if-nez v0, :cond_6

    goto :goto_5

    :cond_6
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_5
    iput v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->currentDraggingHandle:I

    goto :goto_7

    :cond_7
    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v3, v0

    if-ge v3, v5, :cond_9

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    const/4 v3, 0x3

    aget-object v0, v0, v3

    if-nez v0, :cond_8

    goto :goto_6

    :cond_8
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_6
    iput v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->currentDraggingHandle:I

    :cond_9
    :goto_7
    return-void
.end method

.method private final setLayoutParamsForReady()V
    .locals 10

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/ui/common/widget/SpannableView;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    new-instance v9, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellHSpan()I

    move-result v4

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellVSpan()I

    move-result v5

    const/4 v6, 0x0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getDefaultInset()Landroid/graphics/Rect;

    move-result-object v7

    const/4 v8, 0x1

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;-><init>(IIIILcom/honeyspace/ui/common/widget/ResizeResult;Landroid/graphics/Rect;Z)V

    invoke-virtual {p0, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->setupLayoutParams()V

    return-void

    :cond_0
    const-string p0, "spannableView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final setWidgetAndFrame()V
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

    const/4 v1, 0x0

    const-string v2, "spannableView"

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lcom/honeyspace/ui/common/widget/SpannableView;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    if-nez v0, :cond_0

    const-string v0, "setWidgetAndFrame: returned by casting error"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->setLayoutParamsForReady()V

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/honeyspace/ui/common/widget/SpannableView;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    iget-object v2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->widgetResizableFrameListener:Lcom/honeyspace/ui/common/widget/WidgetResizableFrameListener;

    if-eqz v2, :cond_1

    new-instance v1, Landroid/graphics/Point;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v4

    invoke-direct {v1, v3, v4}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Landroid/graphics/Point;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellHSpan()I

    move-result v4

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellVSpan()I

    move-result v0

    invoke-direct {v3, v4, v0}, Landroid/graphics/Point;-><init>(II)V

    iget v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->targetItemId:I

    const/4 v4, 0x1

    invoke-interface {v2, v1, v3, v0, v4}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrameListener;->onWidgetResizeReordered(Landroid/graphics/Point;Landroid/graphics/Point;IZ)Z

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->restoreDragHandlesVisibility()V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void

    :cond_1
    const-string p0, "widgetResizableFrameListener"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method private final setupLayoutParams()V
    .locals 5

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_1

    iget v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->cellWidth:I

    iget v2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->cellHeight:I

    iget v3, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->cellX:I

    iget-boolean v4, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isRtl:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setup(IIIZ)V

    sget-object v2, Lmm/n;->a:Lmm/n;

    :cond_1
    if-nez v2, :cond_2

    const-string v0, "setupLayoutParams() - Not CellLayout.LayoutParams"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method private final visualizeResizingOnMove(Landroid/graphics/Point;)V
    .locals 8

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getInset()Landroid/graphics/Rect;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    const/4 v4, -0x1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->viewRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    iget v5, p1, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, v5

    iget v5, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->minimumFrameSize:I

    if-le v1, v5, :cond_5

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    iget v5, v0, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0}, Landroid/view/View;->getX()F

    move-result v6

    float-to-int v6, v6

    iget v7, p1, Landroid/graphics/Point;->x:I

    sub-int/2addr v6, v7

    iget v7, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->frameLineCenter:I

    add-int/2addr v6, v7

    add-int/2addr v6, v5

    iput v6, v0, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    iget v5, v5, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-le v1, v5, :cond_3

    goto :goto_2

    :cond_1
    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    const/4 v5, 0x2

    aget-object v1, v1, v5

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_2

    move v1, v3

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    if-eqz v1, :cond_5

    iget v1, p1, Landroid/graphics/Point;->x:I

    iget-object v5, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->viewRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v5

    iget v5, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->minimumFrameSize:I

    if-le v1, v5, :cond_5

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    iget v5, v0, Landroid/graphics/Rect;->right:I

    iget v6, p1, Landroid/graphics/Point;->x:I

    iget-object v7, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->viewRect:Landroid/graphics/Rect;

    iget v7, v7, Landroid/graphics/Rect;->right:I

    sub-int/2addr v6, v7

    iget v7, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->frameLineCenter:I

    add-int/2addr v6, v7

    add-int/2addr v6, v5

    iput v6, v0, Landroid/graphics/Rect;->right:I

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    iget v5, v5, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-le v1, v5, :cond_4

    :cond_3
    move v1, v3

    goto :goto_3

    :cond_4
    :goto_2
    move v1, v4

    goto :goto_3

    :cond_5
    move v1, v2

    :goto_3
    iget-object v5, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    aget-object v5, v5, v3

    if-eqz v5, :cond_6

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_6

    move v5, v3

    goto :goto_4

    :cond_6
    move v5, v2

    :goto_4
    if-eqz v5, :cond_7

    iget-object v5, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->viewRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    iget v6, p1, Landroid/graphics/Point;->y:I

    sub-int/2addr v5, v6

    iget v6, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->minimumFrameSize:I

    if-le v5, v6, :cond_b

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    iget v2, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Landroid/view/View;->getY()F

    move-result v6

    float-to-int v6, v6

    iget p1, p1, Landroid/graphics/Point;->y:I

    sub-int/2addr v6, p1

    iget p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->frameLineCenter:I

    add-int/2addr v6, p1

    add-int/2addr v6, v2

    iput v6, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-le v5, p1, :cond_9

    goto :goto_6

    :cond_7
    iget-object v5, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dragHandles:[Landroid/view/View;

    const/4 v6, 0x3

    aget-object v5, v5, v6

    if-eqz v5, :cond_8

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_8

    move v5, v3

    goto :goto_5

    :cond_8
    move v5, v2

    :goto_5
    if-eqz v5, :cond_b

    iget v5, p1, Landroid/graphics/Point;->y:I

    iget-object v6, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->viewRect:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->top:I

    sub-int/2addr v5, v6

    iget v6, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->minimumFrameSize:I

    if-le v5, v6, :cond_b

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    iget v2, v0, Landroid/graphics/Rect;->bottom:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    iget-object v6, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->viewRect:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p1, v6

    iget v6, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->frameLineCenter:I

    add-int/2addr p1, v6

    add-int/2addr p1, v2

    iput p1, v0, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-le v5, p1, :cond_a

    :cond_9
    move v2, v3

    goto :goto_7

    :cond_a
    :goto_6
    move v2, v4

    :cond_b
    :goto_7
    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->setupLayoutParams()V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getDefaultInset()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr p1, v0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getDefaultInset()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->right:I

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getDefaultInset()Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->top:I

    sub-int/2addr v0, v3

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getDefaultInset()Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v0, v3

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, p1, v0}, Landroid/graphics/Point;-><init>(II)V

    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    invoke-direct {p0, v3, p1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->resizeWidgetIfNeeded(Landroid/graphics/Point;Landroid/graphics/Point;)V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method


# virtual methods
.method public clearTouchOperation()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/touch/TouchController$DefaultImpls;->clearTouchOperation(Lcom/honeyspace/ui/common/touch/TouchController;)V

    return-void
.end method

.method public final dismiss$uicommon_release(Ljava/lang/String;)V
    .locals 1

    const-string v0, "reason"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dismiss"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->insertDismissEventLog(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->widgetResizableFrameListener:Lcom/honeyspace/ui/common/widget/WidgetResizableFrameListener;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrameListener;->onWidgetResizableFrameClosed()V

    return-void

    :cond_0
    const-string p0, "widgetResizableFrameListener"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getDismissRequestLambda$uicommon_release()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dismissRequestLambda:Lum/c;

    return-object p0
.end method

.method public final getOnDetachedFromWindowLambda$uicommon_release()Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/a;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->onDetachedFromWindowLambda:Lum/a;

    return-object p0
.end method

.method public final getQuickOptionUtil$uicommon_release()Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "quickOptionUtil"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getWidgetSizeUtil$uicommon_release()Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->widgetSizeUtil:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "widgetSizeUtil"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final isLocked$uicommon_release()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isLocked:Z

    return p0
.end method

.method public final isResizable$uicommon_release()Z
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isHorizontallyResizable:Z

    if-nez v0, :cond_1

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isVerticallyResizable:Z

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public final isResizeFrameExist$uicommon_release()Z
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isScrollableItemTouch(Landroid/graphics/PointF;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/touch/TouchController$DefaultImpls;->isScrollableItemTouch(Lcom/honeyspace/ui/common/touch/TouchController;Landroid/graphics/PointF;)Z

    move-result p0

    return p0
.end method

.method public isTouchOperation()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/touch/TouchController$DefaultImpls;->isTouchOperation(Lcom/honeyspace/ui/common/touch/TouchController;)Z

    move-result p0

    return p0
.end method

.method public onControllerInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getCorrectedTouchPosition(Landroid/view/MotionEvent;)Landroid/graphics/Point;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->handleTouchDown(Landroid/graphics/Point;)Z

    move-result v1

    if-eqz v1, :cond_1

    iput-boolean v2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isActiveResize:Z

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->insertOnResizeEventLog()V

    return v2

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eq p1, v2, :cond_2

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isActiveResize:Z

    return v2

    :cond_2
    const-string p1, "2"

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->requestDismiss(Ljava/lang/String;)V

    return v0
.end method

.method public onControllerTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_5

    if-eq v1, v0, :cond_2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    goto :goto_1

    :cond_1
    iget-boolean v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isActiveResize:Z

    if-eqz v1, :cond_6

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isLocked:Z

    if-nez v1, :cond_6

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getCorrectedTouchPosition(Landroid/view/MotionEvent;)Landroid/graphics/Point;

    move-result-object p1

    iget v1, p1, Landroid/graphics/Point;->x:I

    iget-object v2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->touchDownDiff:Landroid/graphics/Point;

    iget v3, v2, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, v3

    iput v1, p1, Landroid/graphics/Point;->x:I

    iget v1, p1, Landroid/graphics/Point;->y:I

    iget v2, v2, Landroid/graphics/Point;->y:I

    sub-int/2addr v1, v2

    iput v1, p1, Landroid/graphics/Point;->y:I

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->prepareForResize(Landroid/graphics/Point;)Z

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->visualizeResizingOnMove(Landroid/graphics/Point;)V

    goto :goto_1

    :cond_2
    iget-boolean p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isActiveResize:Z

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    iput-boolean v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isActiveResize:Z

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->setWidgetAndFrame()V

    goto :goto_0

    :cond_3
    iget-boolean p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isTouchDownExist:Z

    if-eqz p1, :cond_4

    const-string p1, "2"

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->requestDismiss(Ljava/lang/String;)V

    :cond_4
    :goto_0
    iput-boolean v1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isTouchDownExist:Z

    iput v2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->currentDraggingHandle:I

    goto :goto_1

    :cond_5
    iput-boolean v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isTouchDownExist:Z

    iput v2, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->currentDraggingHandle:I

    sget-object p1, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->getQuickOptionUtil$uicommon_release()Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->close()V

    :cond_6
    :goto_1
    return v0
.end method

.method public onDetachedFromWindow()V
    .locals 0

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->onDetachedFromWindowLambda:Lum/a;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final setDismissRequestLambda$uicommon_release(Lum/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->dismissRequestLambda:Lum/c;

    return-void
.end method

.method public final setLocked$uicommon_release(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isLocked:Z

    return-void
.end method

.method public final setOnDetachedFromWindowLambda$uicommon_release(Lum/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->onDetachedFromWindowLambda:Lum/a;

    return-void
.end method

.method public final setQuickOptionUtil$uicommon_release(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    return-void
.end method

.method public final setTargetSpannableView$uicommon_release(Lcom/honeyspace/ui/common/widget/SpannableView;)V
    .locals 1

    const-string v0, "spannableView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->spannableView:Lcom/honeyspace/ui/common/widget/SpannableView;

    move-object v0, p1

    check-cast v0, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v0}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->targetItemId:I

    iget v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->cellX:I

    invoke-interface {p1, v0}, Lcom/honeyspace/ui/common/widget/SpannableView;->isHorizontallyResizable(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isHorizontallyResizable:Z

    iget v0, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->cellY:I

    invoke-interface {p1, v0}, Lcom/honeyspace/ui/common/widget/SpannableView;->isVerticallyResizable(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isVerticallyResizable:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isActiveResize:Z

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->isTouchDownExist:Z

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->setDragHandleVisibility()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->setLayoutParamsForReady()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->insertOnFrameCreationEventLog()V

    return-void
.end method

.method public final setWidgetResizableFrameListener$uicommon_release(Lcom/honeyspace/ui/common/widget/WidgetResizableFrameListener;)V
    .locals 1

    const-string v0, "listener"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->widgetResizableFrameListener:Lcom/honeyspace/ui/common/widget/WidgetResizableFrameListener;

    return-void
.end method

.method public final setWidgetSizeUtil$uicommon_release(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetResizableFrame;->widgetSizeUtil:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    return-void
.end method
