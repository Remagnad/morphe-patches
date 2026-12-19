.class public final Lcom/honeyspace/gesture/recentsanimation/StageType$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/recentsanimation/StageType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/StageType$Companion;-><init>()V

    return-void
.end method

.method private final getDrawPositionRatio(FLandroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/PointF;
    .locals 1

    invoke-static {p3, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Landroid/graphics/RectF;F)Landroid/graphics/RectF;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p0

    new-instance p1, Landroid/graphics/PointF;

    invoke-virtual {p4}, Landroid/graphics/RectF;->width()F

    move-result p2

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p3

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p2, p3, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->divide(FFF)F

    move-result p2

    invoke-virtual {p4}, Landroid/graphics/RectF;->height()F

    move-result p3

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result p0

    invoke-static {p3, p0, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->divide(FFF)F

    move-result p0

    invoke-direct {p1, p2, p0}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p1
.end method

.method private final getTaskSize(FLandroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/PointF;)Landroid/graphics/RectF;
    .locals 0

    invoke-static {p3, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Landroid/graphics/RectF;F)Landroid/graphics/RectF;

    move-result-object p0

    invoke-static {p4, p2, p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->removeWindowInsets(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p0

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p2

    iget p3, p5, Landroid/graphics/PointF;->x:F

    mul-float/2addr p2, p3

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result p0

    iget p3, p5, Landroid/graphics/PointF;->y:F

    mul-float/2addr p0, p3

    invoke-static {p1, p2, p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->setSize(Landroid/graphics/RectF;FF)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final getDestRectF(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;IF)Landroid/graphics/RectF;
    .locals 7

    const-string v0, "windowBounds"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowInsets"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "stageInsets"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "startBounds"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "drawPosition"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p7, p1, p2, p5}, Lcom/honeyspace/gesture/recentsanimation/StageType$Companion;->getDrawPositionRatio(FLandroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/PointF;

    move-result-object v0

    move-object v1, p0

    move v2, p7

    move-object v3, p1

    move-object v4, p2

    move-object v5, p4

    move-object v6, v0

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/gesture/recentsanimation/StageType$Companion;->getTaskSize(FLandroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/PointF;)Landroid/graphics/RectF;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    sub-float/2addr p1, p7

    invoke-static {p3, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Landroid/graphics/RectF;F)Landroid/graphics/RectF;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Landroid/graphics/RectF;Landroid/graphics/PointF;)Landroid/graphics/RectF;

    move-result-object p1

    invoke-static {p5, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p1

    const/16 p2, 0x20

    if-eq p6, p2, :cond_2

    const/16 p2, 0x30

    if-eq p6, p2, :cond_1

    const/16 p2, 0x40

    if-eq p6, p2, :cond_2

    const/16 p2, 0x48

    if-eq p6, p2, :cond_0

    const/16 p2, 0x60

    if-eq p6, p2, :cond_2

    new-instance p2, Landroid/graphics/RectF;

    iget p3, p1, Landroid/graphics/RectF;->left:F

    iget p4, p1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p5

    add-float/2addr p5, p3

    iget p1, p1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result p0

    add-float/2addr p0, p1

    invoke-direct {p2, p3, p4, p5, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_0

    :cond_0
    new-instance p2, Landroid/graphics/RectF;

    iget p3, p1, Landroid/graphics/RectF;->left:F

    iget p4, p1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result p5

    sub-float/2addr p4, p5

    iget p5, p1, Landroid/graphics/RectF;->left:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p0

    add-float/2addr p0, p5

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p2, p3, p4, p0, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_0

    :cond_1
    new-instance p2, Landroid/graphics/RectF;

    iget p3, p1, Landroid/graphics/RectF;->right:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p4

    sub-float/2addr p3, p4

    iget p4, p1, Landroid/graphics/RectF;->top:F

    iget p1, p1, Landroid/graphics/RectF;->right:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result p0

    add-float/2addr p0, p4

    invoke-direct {p2, p3, p4, p1, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    goto :goto_0

    :cond_2
    new-instance p2, Landroid/graphics/RectF;

    iget p3, p1, Landroid/graphics/RectF;->right:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p4

    sub-float/2addr p3, p4

    iget p4, p1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result p0

    sub-float/2addr p4, p0

    iget p0, p1, Landroid/graphics/RectF;->right:F

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p2, p3, p4, p0, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    :goto_0
    return-object p2
.end method

.method public final getSUPPORT_SPLIT_BACKGROUND()Z
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/recentsanimation/StageType;->access$getSUPPORT_SPLIT_BACKGROUND$cp()Z

    move-result p0

    return p0
.end method
