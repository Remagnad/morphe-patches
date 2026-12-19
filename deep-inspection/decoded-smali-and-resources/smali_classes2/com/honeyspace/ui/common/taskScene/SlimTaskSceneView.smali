.class public final Lcom/honeyspace/ui/common/taskScene/SlimTaskSceneView;
.super Lcom/honeyspace/ui/common/taskScene/TaskSceneView;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 3
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private final createSceneStateInfo(Lcom/honeyspace/common/ui/window/WindowBounds;Lum/a;FLmm/f;)Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/ui/window/WindowBounds;",
            "Lum/a;",
            "F",
            "Lmm/f;",
            ")",
            "Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;"
        }
    .end annotation

    move-object/from16 v0, p4

    new-instance v1, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/SplitBounds;->getSceneRatio()Lcom/honeyspace/ui/common/util/PercentRatio;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getDividerRatio()Lcom/honeyspace/ui/common/util/PercentRatio;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;-><init>(Lcom/honeyspace/ui/common/util/PercentRatio;Lcom/honeyspace/ui/common/util/PercentRatio;)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "context"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result v3

    invoke-static {v2, v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->needSwapInfo(Landroid/content/Context;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->swap(Z)Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getTasks()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getWindowingMode(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->getDividerRatio()Lcom/honeyspace/ui/common/util/PercentRatio;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/util/SplitBounds;->getAppsStackedVertically()Z

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellPosition()I

    move-result v5

    move-object/from16 v6, p0

    invoke-virtual {v6, v2, v3, v4, v5}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getSceneType(Ljava/util/List;Lcom/honeyspace/ui/common/util/PercentRatio;ZI)Lcom/honeyspace/ui/common/taskScene/SceneType;

    move-result-object v2

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneCoordinate()Landroid/graphics/RectF;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v5

    invoke-interface {v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneCoordinate()Landroid/graphics/RectF;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-static {v3, v4, v5}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->setSize(Landroid/graphics/RectF;FF)Landroid/graphics/RectF;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getTasks()Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getWindowingMode(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->hasStage(Ljava/util/List;)Z

    move-result v4

    new-instance v5, Landroid/graphics/RectF;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v6

    invoke-static {v6}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->toRectF(Landroid/graphics/Insets;)Landroid/graphics/RectF;

    move-result-object v6

    invoke-static {v4, v1, v2, v5, v6}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getShrinkSceneBoundInfo(ZLcom/honeyspace/ui/common/taskScene/SceneBoundInfo;Lcom/honeyspace/ui/common/taskScene/SceneType;Landroid/graphics/RectF;Landroid/graphics/RectF;)Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->splitQuarter(Landroid/graphics/RectF;Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/honeyspace/ui/common/taskScene/SceneType;->getSplitRegion(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v1, 0x1

    new-array v2, v1, [Landroid/graphics/RectF;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v2}, Luh/a;->c([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v12

    new-array v2, v1, [Landroid/graphics/RectF;

    aput-object v3, v2, v4

    invoke-static {v2}, Luh/a;->c([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v13

    const/4 v14, 0x0

    new-array v1, v1, [[F

    const/16 v2, 0x8

    new-array v3, v2, [F

    move v15, v4

    :goto_0
    if-ge v15, v2, :cond_0

    aput p3, v3, v15

    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    :cond_0
    aput-object v3, v1, v4

    invoke-static {v1}, Luh/a;->c([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v16

    const/16 v17, 0x0

    iget-object v1, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v18

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v19

    const/16 v20, 0x127e

    const/16 v21, 0x0

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    move-object v4, v0

    move-object/from16 v15, p2

    invoke-direct/range {v4 .. v21}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Landroid/graphics/RectF;Lum/a;Ljava/util/List;FFFILkotlin/jvm/internal/f;)V

    return-object v0
.end method


# virtual methods
.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 5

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

    move-result-object p0

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getDestBgCropBounds(F)Ljava/util/List;

    move-result-object v4

    invoke-static {v4, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Ljava/util/List;Landroid/graphics/PointF;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;->getCornerRadii(F)Ljava/util/List;

    move-result-object v2

    invoke-static {p0, p1, v0, v2, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->drawPathWithRadii(Ljava/util/List;Landroid/graphics/Canvas;Ljava/util/List;Ljava/util/List;Landroid/graphics/Matrix;)V

    return-void
.end method

.method public setSceneData(Ljava/util/List;Lum/a;Lum/a;)V
    .locals 5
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

    const-string p1, "drawingProgress"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "viewScaleEffect"

    invoke-static {p3, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->setDrawingRatio(Lum/a;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getRecentStyleData()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneRadius()F

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneCoordinate()Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getShrinkCornerRadius(FLandroid/graphics/RectF;)Lum/a;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getDeviceRadius()F

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneFullyScale()Landroid/graphics/PointF;

    move-result-object v2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneCoordinate()Landroid/graphics/RectF;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getProgressRange(Landroid/graphics/PointF;Landroid/graphics/RectF;)Lmm/f;

    move-result-object p1

    invoke-direct {p0, p2, v0, v1, p1}, Lcom/honeyspace/ui/common/taskScene/SlimTaskSceneView;->createSceneStateInfo(Lcom/honeyspace/common/ui/window/WindowBounds;Lum/a;FLmm/f;)Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->setSceneStateInfo(Lcom/honeyspace/ui/common/taskScene/SceneStateInfo;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getBackgroundPaints()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    const/4 p2, 0x1

    new-array v0, p2, [Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, p2}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v2, Lcom/honeyspace/ui/common/R$color;->task_scene_slim_background_color:I

    const/4 v3, 0x0

    invoke-virtual {p2, v2, v3}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setColor(I)V

    sget-object p2, Lcom/honeyspace/ui/common/util/ColorMaker;->Companion:Lcom/honeyspace/ui/common/util/ColorMaker$Companion;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v4, Lcom/honeyspace/ui/common/R$color;->task_scene_color_filter:I

    invoke-virtual {v2, v4, v3}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getColorFilter()F

    move-result v3

    invoke-virtual {p2, v2, v3}, Lcom/honeyspace/ui/common/util/ColorMaker$Companion;->makeColorTintColorFilter(IF)Landroid/graphics/ColorFilter;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    const/4 p2, 0x0

    aput-object v1, v0, p2

    invoke-static {v0}, Luh/a;->c([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p0, p3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->setViewScaleEffect(Lum/a;)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
