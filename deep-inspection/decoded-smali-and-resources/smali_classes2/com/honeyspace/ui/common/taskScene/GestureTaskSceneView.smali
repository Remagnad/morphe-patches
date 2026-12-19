.class public Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;
.super Lcom/honeyspace/ui/common/taskScene/TaskSceneView;
.source "SourceFile"


# instance fields
.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    .line 1
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;-><init>(Landroid/content/Context;)V

    const-string p1, "GestureTaskSceneView"

    .line 2
    iput-object p1, p0, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;->tag:Ljava/lang/String;

    .line 3
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getGesture()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p1

    .line 4
    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v0

    .line 5
    iget v1, v0, Landroid/graphics/Insets;->top:I

    iget v2, v0, Landroid/graphics/Insets;->bottom:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    .line 6
    iget v2, v0, Landroid/graphics/Insets;->left:I

    iget v3, v0, Landroid/graphics/Insets;->right:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    .line 7
    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    iget v4, v0, Landroid/graphics/Insets;->left:I

    int-to-float v4, v4

    div-float/2addr v2, v4

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v3, v2, v4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->divide(IFF)F

    move-result v2

    invoke-virtual {p0, v2}, Landroid/view/View;->setPivotX(F)V

    .line 8
    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    iget v0, v0, Landroid/graphics/Insets;->top:I

    int-to-float v0, v0

    div-float/2addr v1, v0

    invoke-static {p1, v1, v4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->divide(IFF)F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setPivotY(F)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 9
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "GestureTaskSceneView"

    .line 10
    iput-object p1, p0, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;->tag:Ljava/lang/String;

    .line 11
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getGesture()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p1

    .line 12
    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object p2

    .line 13
    iget v0, p2, Landroid/graphics/Insets;->top:I

    iget v1, p2, Landroid/graphics/Insets;->bottom:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    .line 14
    iget v1, p2, Landroid/graphics/Insets;->left:I

    iget v2, p2, Landroid/graphics/Insets;->right:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    .line 15
    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget v3, p2, Landroid/graphics/Insets;->left:I

    int-to-float v3, v3

    div-float/2addr v1, v3

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v2, v1, v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->divide(IFF)F

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/View;->setPivotX(F)V

    .line 16
    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    iget p2, p2, Landroid/graphics/Insets;->top:I

    int-to-float p2, p2

    div-float/2addr v0, p2

    invoke-static {p1, v0, v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->divide(IFF)F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setPivotY(F)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    .line 17
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p1, "GestureTaskSceneView"

    .line 18
    iput-object p1, p0, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;->tag:Ljava/lang/String;

    .line 19
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getGesture()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p1

    .line 20
    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object p2

    .line 21
    iget p3, p2, Landroid/graphics/Insets;->top:I

    iget v0, p2, Landroid/graphics/Insets;->bottom:I

    add-int/2addr p3, v0

    int-to-float p3, p3

    .line 22
    iget v0, p2, Landroid/graphics/Insets;->left:I

    iget v1, p2, Landroid/graphics/Insets;->right:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    .line 23
    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v2, p2, Landroid/graphics/Insets;->left:I

    int-to-float v2, v2

    div-float/2addr v0, v2

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v0, v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->divide(IFF)F

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setPivotX(F)V

    .line 24
    invoke-virtual {p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    iget p2, p2, Landroid/graphics/Insets;->top:I

    int-to-float p2, p2

    div-float/2addr p3, p2

    invoke-static {p1, p3, v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->divide(IFF)F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setPivotY(F)V

    return-void
.end method


# virtual methods
.method public getDestFullCropBoundsCompareRatio(Ljava/util/List;Landroid/graphics/RectF;Landroid/graphics/RectF;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Landroid/graphics/RectF;",
            "Landroid/graphics/RectF;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    const-string p0, "thumbnailSize"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "shrinkSceneSize"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "windowBound"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRatio(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getDestShrinkCropBoundsCompareRatio(Ljava/util/List;Landroid/graphics/RectF;Landroid/graphics/RectF;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Landroid/graphics/RectF;",
            "Landroid/graphics/RectF;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    const-string p0, "availThumbnailBounds"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "windowBound"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "shrinkSceneSize"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRatio(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-static {p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRatio(Landroid/graphics/RectF;)F

    move-result p1

    invoke-static {p3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRatio(Landroid/graphics/RectF;)F

    move-result p2

    div-float/2addr p1, p2

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Ljava/util/List;F)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getProgressRange(Landroid/graphics/PointF;Landroid/graphics/RectF;)Lmm/f;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/RectF;",
            ")",
            "Lmm/f;"
        }
    .end annotation

    const-string v0, "sceneFullyScale"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "sceneCoordinate"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRatio(Landroid/graphics/RectF;)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getMeasuredRatio(Landroid/view/View;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    new-instance p2, Lmm/f;

    invoke-direct {p2, p1, p0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p2
.end method

.method public getRecentStyleData()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getGesture()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    return-object p0
.end method

.method public getShrinkCornerRadius(FLandroid/graphics/RectF;)Lum/a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Landroid/graphics/RectF;",
            ")",
            "Lum/a;"
        }
    .end annotation

    const-string v0, "sceneCoordinate"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView$getShrinkCornerRadius$sceneRadiusFactor$1;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView$getShrinkCornerRadius$sceneRadiusFactor$1;-><init>(Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;Landroid/graphics/RectF;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;->getRecentStyleData()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    new-instance p0, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView$getShrinkCornerRadius$1$1;

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView$getShrinkCornerRadius$1$1;-><init>(FLum/a;)V

    return-object p0
.end method

.method public getShrinkSceneBound(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/PointF;)Landroid/graphics/RectF;
    .locals 0

    const-string p0, "windowBound"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "windowInsets"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "sceneSize"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "sceneScale"

    invoke-static {p4, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p3, p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public needStagePaints(Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;)Z
    .locals 0

    const-string p0, "sceneStateInfo"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getViewScaleEffect()Lum/a;

    move-result-object v0

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/PointF;

    iget v1, v0, Landroid/graphics/PointF;->x:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    if-nez v1, :cond_2

    iget v1, v0, Landroid/graphics/PointF;->y:F

    cmpg-float v1, v1, v2

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    if-eqz v3, :cond_3

    :cond_2
    new-instance v0, Landroid/graphics/PointF;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    :cond_3
    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getRecoverMatrix(Landroid/graphics/PointF;)Landroid/graphics/Matrix;

    move-result-object v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getSceneStateInfo()Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    move-result-object v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getDrawingRatio()Lum/a;

    move-result-object v3

    invoke-interface {v3}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getBackgroundPaints()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getDestBgCropBounds(F)Ljava/util/List;

    move-result-object v5

    invoke-static {v5, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Ljava/util/List;Landroid/graphics/PointF;)Ljava/util/List;

    move-result-object v5

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getCornerRadii(F)Ljava/util/List;

    move-result-object v6

    invoke-static {v4, p1, v5, v6, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->drawPathWithRadii(Ljava/util/List;Landroid/graphics/Canvas;Ljava/util/List;Ljava/util/List;Landroid/graphics/Matrix;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getForegroundPaints()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getPositionMatrix(F)Ljava/util/List;

    move-result-object v5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getRotateMatrix()Ljava/util/List;

    move-result-object p0

    invoke-static {v4, v5, p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->setLocalMatrix(Ljava/util/List;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getDestCropBounds(F)Ljava/util/List;

    move-result-object v4

    invoke-static {v4, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Ljava/util/List;Landroid/graphics/PointF;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getCornerRadii(F)Ljava/util/List;

    move-result-object v2

    invoke-static {p0, p1, v0, v2, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->drawPathWithRadii(Ljava/util/List;Landroid/graphics/Canvas;Ljava/util/List;Ljava/util/List;Landroid/graphics/Matrix;)V

    return-void
.end method
