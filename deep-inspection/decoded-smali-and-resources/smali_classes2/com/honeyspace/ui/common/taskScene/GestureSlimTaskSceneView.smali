.class public final Lcom/honeyspace/ui/common/taskScene/GestureSlimTaskSceneView;
.super Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;
.source "SourceFile"


# instance fields
.field private backgroundPaintColor:I

.field private final slimBackgroundColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 1
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;-><init>(Landroid/content/Context;)V

    .line 2
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/honeyspace/ui/common/R$color;->task_scene_slim_background_color:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/taskScene/GestureSlimTaskSceneView;->slimBackgroundColor:I

    .line 3
    iput p1, p0, Lcom/honeyspace/ui/common/taskScene/GestureSlimTaskSceneView;->backgroundPaintColor:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 4
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 5
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/honeyspace/ui/common/R$color;->task_scene_slim_background_color:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/taskScene/GestureSlimTaskSceneView;->slimBackgroundColor:I

    .line 6
    iput p1, p0, Lcom/honeyspace/ui/common/taskScene/GestureSlimTaskSceneView;->backgroundPaintColor:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 7
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/taskScene/GestureTaskSceneView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 8
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/honeyspace/ui/common/R$color;->task_scene_slim_background_color:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/taskScene/GestureSlimTaskSceneView;->slimBackgroundColor:I

    .line 9
    iput p1, p0, Lcom/honeyspace/ui/common/taskScene/GestureSlimTaskSceneView;->backgroundPaintColor:I

    return-void
.end method

.method private final mergeDestShrinkBgCropBounds(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;)V"
        }
    .end annotation

    new-instance p0, Landroid/graphics/RectF;

    invoke-direct {p0}, Landroid/graphics/RectF;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/RectF;

    invoke-virtual {p0, v1}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/RectF;

    invoke-virtual {v0, p0}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    goto :goto_1

    :cond_1
    return-void
.end method


# virtual methods
.method public getBackgroundPaintColor(Ljava/util/List;ZZ)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;ZZ)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string v0, "windowingModes"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, p2, p3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isFreeFormStyle(Ljava/util/List;ZZ)Z

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/honeyspace/ui/common/R$color;->task_scene_slim_background_color:I

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p3

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "resources"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, p3, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneViewKt;->backgroundColor(ZILandroid/content/res/Resources;)I

    move-result p2

    iput p2, p0, Lcom/honeyspace/ui/common/taskScene/GestureSlimTaskSceneView;->backgroundPaintColor:I

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 p3, 0x0

    :goto_0
    if-ge p3, p0, :cond_0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_0
    return-object p1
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

    iget v5, p0, Lcom/honeyspace/ui/common/taskScene/GestureSlimTaskSceneView;->slimBackgroundColor:I

    iget v6, p0, Lcom/honeyspace/ui/common/taskScene/GestureSlimTaskSceneView;->backgroundPaintColor:I

    invoke-virtual {v2, v3, v5, v6}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getColor(FII)I

    move-result v5

    invoke-static {v4, v5}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->setColor(Ljava/util/List;I)Ljava/util/List;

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

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getAlpha(F)I

    move-result v5

    invoke-static {v4, v5}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->setAlpha(Ljava/util/List;I)Ljava/util/List;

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

.method public setSceneData(Ljava/util/List;Lum/a;Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/taskScene/TaskSceneData;",
            ">;",
            "Lum/a;",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "thumbnailData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "drawingProgress"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewScaleEffect"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->setSceneData(Ljava/util/List;Lum/a;Lum/a;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getSceneStateInfo()Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getDestShrinkBgCropBounds()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskScene/GestureSlimTaskSceneView;->mergeDestShrinkBgCropBounds(Ljava/util/List;)V

    return-void
.end method
