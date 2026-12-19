.class public final Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$Companion;
    }
.end annotation


# static fields
.field private static final BOTTOM_AMOUNT_RESIST_FACTOR:F = 0.65f

.field public static final Companion:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$Companion;

.field private static final INVALID_PROGRESS:F = 0.0f

.field private static final LINEAR_MIN_SCALE:F = 0.6f

.field private static final RESIST_MIN_SCALE:F = 0.4f

.field private static final SCREEN_HEIGHT_PIVOT_Y_RATIO:F = 0.25f


# instance fields
.field private final context:Landroid/content/Context;

.field private currentScale:F

.field private final fullDisplaySize:Landroid/graphics/Point;

.field private fullScreenProgress:F

.field private final listCornerRadiusRange:Lmm/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmm/f;"
        }
    .end annotation
.end field

.field private final styler$delegate:Lmm/d;

.field private final topDrawnRect:Landroid/graphics/RectF;

.field private final windowContext$delegate:Lmm/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->Companion:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sessionScope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->context:Landroid/content/Context;

    new-instance p1, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$windowContext$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$windowContext$2;-><init>(Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->windowContext$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$styler$2;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$styler$2;-><init>(Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;Lkotlinx/coroutines/CoroutineScope;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->styler$delegate:Lmm/d;

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getGesture()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getDeviceRadius()F

    move-result p2

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getListSceneRadius()F

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getListSceneScale()Landroid/graphics/PointF;

    move-result-object p1

    iget p1, p1, Landroid/graphics/PointF;->x:F

    div-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    new-instance v0, Lmm/f;

    invoke-direct {v0, p2, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->listCornerRadiusRange:Lmm/f;

    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->fullDisplaySize:Landroid/graphics/Point;

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->currentScale:F

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->topDrawnRect:Landroid/graphics/RectF;

    return-void
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getWindowContext(Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;)Landroid/content/Context;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getWindowContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method private final calculateLeashTargetRect(Landroid/graphics/RectF;FLcom/honeyspace/common/ui/window/WindowBounds;)Landroid/graphics/RectF;
    .locals 2

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p0

    invoke-virtual {p3}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v0, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->divide(FIF)F

    move-result p0

    invoke-virtual {p3}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object p3

    invoke-static {p3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->toRectF(Landroid/graphics/Insets;)Landroid/graphics/RectF;

    move-result-object p3

    invoke-static {p3, p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Landroid/graphics/RectF;F)Landroid/graphics/RectF;

    move-result-object p2

    invoke-static {p2, p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Landroid/graphics/RectF;F)Landroid/graphics/RectF;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method private final getBottomAmount(F)F
    .locals 7

    sget-object v0, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    const/4 v2, 0x0

    const/4 v4, 0x0

    const p0, 0x3f266666    # 0.65f

    mul-float v5, p1, p0

    new-instance v6, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v6}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    move v1, p1

    move v3, p1

    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapToRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result p0

    return p0
.end method

.method private final getCornerRadiusRange()Lmm/f;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lmm/f;"
        }
    .end annotation

    iget-object v0, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->listCornerRadiusRange:Lmm/f;

    iget v1, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->fullScreenProgress:F

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->progress(Lmm/f;F)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getGesture()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneRadius()F

    move-result v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneScale()Landroid/graphics/PointF;

    move-result-object p0

    iget p0, p0, Landroid/graphics/PointF;->x:F

    div-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    new-instance v1, Lmm/f;

    invoke-direct {v1, v0, p0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1
.end method

.method private final getCurrentScale(FF)F
    .locals 8

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->fullDisplaySize:Landroid/graphics/Point;

    iget p0, p0, Landroid/graphics/Point;->y:I

    int-to-float v0, p0

    add-float/2addr p1, p2

    sub-float/2addr v0, p1

    int-to-float p0, p0

    div-float/2addr v0, p0

    const/4 p0, 0x0

    cmpg-float p1, v0, p0

    if-gez p1, :cond_0

    move v2, p0

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    const p0, 0x3f19999a    # 0.6f

    cmpl-float p0, v2, p0

    if-lez p0, :cond_1

    const/high16 p0, 0x3f800000    # 1.0f

    invoke-static {v2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    goto :goto_1

    :cond_1
    sget-object v1, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    const v3, 0x3f19999a    # 0.6f

    const/4 v4, 0x0

    const v5, 0x3f19999a    # 0.6f

    const v6, 0x3ecccccd    # 0.4f

    new-instance v7, Landroid/view/animation/DecelerateInterpolator;

    const/high16 p0, 0x40000000    # 2.0f

    invoke-direct {v7, p0}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual/range {v1 .. v7}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapToRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result p0

    :goto_1
    return p0
.end method

.method private final getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->styler$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    return-object p0
.end method

.method private final getTopPositionWithResistVerticalMoveAmount(F)F
    .locals 8

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->fullDisplaySize:Landroid/graphics/Point;

    iget p0, p0, Landroid/graphics/Point;->y:I

    int-to-float p0, p0

    const/high16 v0, 0x3e800000    # 0.25f

    mul-float/2addr p0, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p0, v0

    cmpl-float v1, p1, p0

    if-ltz v1, :cond_0

    sub-float v2, p1, p0

    sget-object v1, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    const/4 v3, 0x0

    const/4 v5, 0x0

    neg-float p1, p0

    div-float v6, p1, v0

    new-instance v7, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v7}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    move v4, p0

    invoke-virtual/range {v1 .. v7}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapToRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result p1

    add-float/2addr p1, p0

    :cond_0
    return p1
.end method

.method private final getWindowContext()Landroid/content/Context;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->windowContext$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-windowContext>(...)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/content/Context;

    return-object p0
.end method

.method private final progress(Lmm/f;F)F
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmm/f;",
            "F)F"
        }
    .end annotation

    iget-object p0, p1, Lmm/f;->e:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    iget-object v0, p1, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    iget-object p1, p1, Lmm/f;->e:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    sub-float/2addr v0, p1

    mul-float/2addr v0, p2

    add-float/2addr v0, p0

    return v0
.end method


# virtual methods
.method public final calculateTopRect(Landroid/graphics/PointF;)Lmm/f;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/PointF;",
            ")",
            "Lmm/f;"
        }
    .end annotation

    const-string v0, "displacement"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p1, Landroid/graphics/PointF;->y:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3e800000    # 0.25f

    mul-float/2addr v1, v0

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getBottomAmount(F)F

    move-result v0

    invoke-direct {p0, v1, v0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getCurrentScale(FF)F

    move-result v0

    iput v0, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->currentScale:F

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getGesture()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getListSceneScale()Landroid/graphics/PointF;

    move-result-object v0

    iget v0, v0, Landroid/graphics/PointF;->x:F

    sget-object v2, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    iget v3, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->currentScale:F

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3, v4, v0}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->progress(FFF)F

    move-result v0

    iget-object v2, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->fullDisplaySize:Landroid/graphics/Point;

    iget v3, v2, Landroid/graphics/Point;->x:I

    int-to-float v4, v3

    iget v5, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->currentScale:F

    mul-float/2addr v4, v5

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    mul-float/2addr v2, v5

    int-to-float v3, v3

    sub-float/2addr v3, v4

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v3, v6

    iget p1, p1, Landroid/graphics/PointF;->x:F

    mul-float/2addr p1, v5

    add-float/2addr p1, v3

    add-float/2addr v4, p1

    invoke-direct {p0, v1}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getTopPositionWithResistVerticalMoveAmount(F)F

    move-result v1

    add-float/2addr v2, v1

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3, p1, v1, v4, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getGesture()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p1

    invoke-direct {p0, v3, v0, p1}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->calculateLeashTargetRect(Landroid/graphics/RectF;FLcom/honeyspace/common/ui/window/WindowBounds;)Landroid/graphics/RectF;

    move-result-object p0

    new-instance p1, Lmm/f;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v3, v0}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p0, v1}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    invoke-direct {p1, v0, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method public final getCurrentCornerRadius(FF)F
    .locals 4

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move p1, p2

    :goto_1
    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    if-eqz v1, :cond_3

    iget-object p2, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->listCornerRadiusRange:Lmm/f;

    goto :goto_3

    :cond_3
    invoke-direct {p0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getCornerRadiusRange()Lmm/f;

    move-result-object p2

    :goto_3
    invoke-direct {p0, p2, p1}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->progress(Lmm/f;F)F

    move-result p0

    return p0
.end method

.method public final getFullDisplaySize()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->fullDisplaySize:Landroid/graphics/Point;

    return-object p0
.end method

.method public final getFullScreenProgress()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->fullScreenProgress:F

    return p0
.end method

.method public final getTopDrawnRect()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->topDrawnRect:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final setFullscreenProgress(Landroid/graphics/Rect;)V
    .locals 3

    const-string v0, "topRect"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->getStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getGesture()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    sget-object v1, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getListSceneSize()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {v1, p1, v2, v0}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->progress(FFF)F

    move-result p1

    iput p1, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->fullScreenProgress:F

    return-void
.end method
