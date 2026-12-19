.class public final Lcom/honeyspace/gesture/recentsanimation/LeashInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final _drawPosition:Landroid/graphics/RectF;

.field private animationProgress:F

.field private final contentInsets:Landroid/graphics/RectF;

.field private cornerRadius:F

.field private croppedInset:Landroid/graphics/RectF;

.field private fullScreenProgress:F

.field private final leashSize:Landroid/graphics/Point;

.field private listCroppedInset:Landroid/graphics/RectF;

.field private final localBounds:Landroid/graphics/RectF;

.field private stagePosition:I

.field private final startBounds:Landroid/graphics/RectF;

.field private windowBounds:Lcom/honeyspace/common/ui/window/WindowBounds;


# direct methods
.method public constructor <init>(Landroid/graphics/Point;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "leashSize"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->leashSize:Landroid/graphics/Point;

    .line 3
    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->asRectF(Landroid/graphics/Point;)Landroid/graphics/RectF;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->_drawPosition:Landroid/graphics/RectF;

    .line 4
    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->asRectF(Landroid/graphics/Point;)Landroid/graphics/RectF;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->localBounds:Landroid/graphics/RectF;

    .line 5
    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->asRectF(Landroid/graphics/Point;)Landroid/graphics/RectF;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->startBounds:Landroid/graphics/RectF;

    .line 6
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->contentInsets:Landroid/graphics/RectF;

    .line 7
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->croppedInset:Landroid/graphics/RectF;

    .line 8
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->listCroppedInset:Landroid/graphics/RectF;

    .line 9
    new-instance v1, Lcom/honeyspace/common/ui/window/WindowBounds;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x1fff

    const/16 v17, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v17}, Lcom/honeyspace/common/ui/window/WindowBounds;-><init>(Ljava/lang/String;Landroid/graphics/Rect;IILandroid/graphics/Rect;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Insets;Landroid/graphics/Point;Landroid/graphics/Point;Landroid/graphics/Point;ILkotlin/jvm/internal/f;)V

    iput-object v1, v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->windowBounds:Lcom/honeyspace/common/ui/window/WindowBounds;

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V
    .locals 2

    const-string v0, "info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    iget-object v0, p1, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->leashSize:Landroid/graphics/Point;

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;-><init>(Landroid/graphics/Point;)V

    .line 11
    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->_drawPosition:Landroid/graphics/RectF;

    iget-object v1, p1, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->_drawPosition:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 12
    iget p1, p1, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->cornerRadius:F

    iput p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->cornerRadius:F

    return-void
.end method

.method private final asRectF(Landroid/graphics/Point;)Landroid/graphics/RectF;
    .locals 2

    new-instance p0, Landroid/graphics/RectF;

    iget v0, p1, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    iget p1, p1, Landroid/graphics/Point;->y:I

    int-to-float p1, p1

    const/4 v1, 0x0

    invoke-direct {p0, v1, v1, v0, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p0
.end method

.method private final getDestRect()Landroid/graphics/RectF;
    .locals 9

    sget-object v0, Lcom/honeyspace/gesture/recentsanimation/StageType;->Companion:Lcom/honeyspace/gesture/recentsanimation/StageType$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/recentsanimation/StageType$Companion;->getSUPPORT_SPLIT_BACKGROUND()Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->stagePosition:I

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->windowBounds:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v1

    invoke-static {v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->toRectF(Landroid/graphics/Insets;)Landroid/graphics/RectF;

    move-result-object v1

    goto :goto_0

    :cond_0
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    :goto_0
    move-object v3, v1

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->windowBounds:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->windowBounds:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v1

    invoke-static {v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->toRectF(Landroid/graphics/Insets;)Landroid/graphics/RectF;

    move-result-object v4

    iget-object v5, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->startBounds:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getDrawPosition()Landroid/graphics/RectF;

    move-result-object v6

    iget v7, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->stagePosition:I

    iget v1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->fullScreenProgress:F

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float/2addr v8, v1

    iget p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->animationProgress:F

    mul-float/2addr v8, p0

    add-float p0, v8, v1

    move-object v1, v2

    move-object v2, v4

    move-object v4, v5

    move-object v5, v6

    move v6, v7

    move v7, p0

    invoke-virtual/range {v0 .. v7}, Lcom/honeyspace/gesture/recentsanimation/StageType$Companion;->getDestRectF(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;IF)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final asMatrix()Landroid/graphics/Matrix;
    .locals 3

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getSrcRect()Landroid/graphics/RectF;

    move-result-object v1

    invoke-direct {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getDestRect()Landroid/graphics/RectF;

    move-result-object p0

    sget-object v2, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v0, v1, p0, v2}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    const-class v2, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    invoke-static {v2, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    return v2

    :cond_2
    const-string v1, "null cannot be cast to non-null type com.honeyspace.gesture.recentsanimation.LeashInfo"

    invoke-static {p1, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->localBounds:Landroid/graphics/RectF;

    iget-object v3, p1, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->localBounds:Landroid/graphics/RectF;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getDrawPosition()Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getDrawPosition()Landroid/graphics/RectF;

    move-result-object v3

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->croppedInset:Landroid/graphics/RectF;

    iget-object v3, p1, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->croppedInset:Landroid/graphics/RectF;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->cornerRadius:F

    iget p1, p1, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->cornerRadius:F

    cmpg-float p0, p0, p1

    if-nez p0, :cond_6

    move p0, v0

    goto :goto_1

    :cond_6
    move p0, v2

    :goto_1
    if-nez p0, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getAnimationProgress()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->animationProgress:F

    return p0
.end method

.method public final getAvailableWindowBounds()Landroid/graphics/RectF;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->windowBounds:Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->toRectF(Landroid/graphics/Insets;)Landroid/graphics/RectF;

    move-result-object v0

    iget p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->fullScreenProgress:F

    invoke-static {v0, p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Landroid/graphics/RectF;F)Landroid/graphics/RectF;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public final getCornerRadius()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->cornerRadius:F

    return p0
.end method

.method public final getCroppedInset()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->croppedInset:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final getDrawPosition()Landroid/graphics/RectF;
    .locals 1

    new-instance v0, Landroid/graphics/RectF;

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->_drawPosition:Landroid/graphics/RectF;

    invoke-direct {v0, p0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    return-object v0
.end method

.method public final getFullScreenProgress()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->fullScreenProgress:F

    return p0
.end method

.method public final getListCroppedInset()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->listCroppedInset:Landroid/graphics/RectF;

    return-object p0
.end method

.method public final getSrcRect()Landroid/graphics/RectF;
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->listCroppedInset:Landroid/graphics/RectF;

    iget v1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->fullScreenProgress:F

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Landroid/graphics/RectF;F)Landroid/graphics/RectF;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->croppedInset:Landroid/graphics/RectF;

    invoke-static {v1, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->subtract(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v1

    iget v2, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->animationProgress:F

    invoke-static {v1, v2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Landroid/graphics/RectF;F)Landroid/graphics/RectF;

    move-result-object v1

    iget v2, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->animationProgress:F

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->add(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v0

    :goto_1
    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->localBounds:Landroid/graphics/RectF;

    invoke-static {p0, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->inset(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public final getStagePosition()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->stagePosition:I

    return p0
.end method

.method public final getStartBounds()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->startBounds:Landroid/graphics/RectF;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->localBounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getDrawPosition()Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/RectF;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->croppedInset:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->cornerRadius:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final setAnimationProgress(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->animationProgress:F

    return-void
.end method

.method public final setCornerRadius(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->cornerRadius:F

    return-void
.end method

.method public final setCroppedInset(Landroid/graphics/RectF;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->croppedInset:Landroid/graphics/RectF;

    return-void
.end method

.method public final setDrawPosition(Landroid/graphics/RectF;)V
    .locals 1

    const-string v0, "drawPosition"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->_drawPosition:Landroid/graphics/RectF;

    invoke-virtual {p0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    return-void
.end method

.method public final setFullScreenProgress(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->fullScreenProgress:F

    return-void
.end method

.method public final setInfo(Lcom/honeyspace/common/ui/window/WindowBounds;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;I)V
    .locals 1

    const-string v0, "windowBounds"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "localBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "startBounds"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentInsets"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->windowBounds:Lcom/honeyspace/common/ui/window/WindowBounds;

    iget-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->localBounds:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {p1, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->startBounds:Landroid/graphics/RectF;

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2, p3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->contentInsets:Landroid/graphics/RectF;

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2, p4}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iput p5, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->stagePosition:I

    return-void
.end method

.method public final setListCroppedInset(Landroid/graphics/RectF;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->listCroppedInset:Landroid/graphics/RectF;

    return-void
.end method

.method public final setStagePosition(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->stagePosition:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getSrcRect()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getDrawPosition()Landroid/graphics/RectF;

    move-result-object v1

    iget-object v2, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->croppedInset:Landroid/graphics/RectF;

    iget p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->cornerRadius:F

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "LeashInfo(srcRectF="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", drawPosition="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", croppedInset="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", cornerRadius="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
