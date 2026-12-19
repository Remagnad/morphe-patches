.class public final Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/gesture/region/TouchRegion;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final context:Landroid/content/Context;

.field private extraDisplayInfo:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

.field private final naviMode:Lcom/honeyspace/sdk/NaviMode;

.field private regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

.field private final systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

.field private final tag:Ljava/lang/String;

.field private touchRegionRectF:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemGestureUseCase"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "extraDisplayInfo"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    iput-object p3, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->extraDisplayInfo:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    const-string p1, "ExtraDisplayTouchRegion"

    iput-object p1, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->tag:Ljava/lang/String;

    sget-object p1, Lcom/honeyspace/sdk/NaviMode;->NO_BUTTON:Lcom/honeyspace/sdk/NaviMode;

    iput-object p1, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->naviMode:Lcom/honeyspace/sdk/NaviMode;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->touchRegionRectF:Landroid/graphics/RectF;

    new-instance p1, Lcom/honeyspace/gesture/region/RegionPosition$BOTTOM;

    invoke-direct {p1}, Lcom/honeyspace/gesture/region/RegionPosition$BOTTOM;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    return-void
.end method

.method private final isBackRegion(F)Z
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isDefaultKeyOrder()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->isRight(F)Z

    move-result p0

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->isLeft(F)Z

    move-result p0

    :goto_0
    return p0
.end method

.method private final isLeft(F)Z
    .locals 5

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_LARGE_EXTRA_DISPLAY()Z

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->extraDisplayInfo:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->getRotation()I

    move-result v0

    const/4 v4, 0x2

    if-eq v0, v2, :cond_4

    if-eq v0, v4, :cond_2

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->getTouchRegionRectF()Landroid/graphics/RectF;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p0

    const/4 v0, 0x4

    int-to-float v0, v0

    div-float/2addr p0, v0

    cmpg-float p0, p1, p0

    if-gez p0, :cond_3

    goto :goto_2

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->getTouchRegionRectF()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->extraDisplayInfo:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result p0

    goto :goto_0

    :cond_1
    move p0, v3

    :goto_0
    int-to-float p0, p0

    add-float/2addr v0, p0

    int-to-float p0, v4

    div-float/2addr v0, p0

    cmpg-float p0, p1, v0

    if-gez p0, :cond_3

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->getTouchRegionRectF()Landroid/graphics/RectF;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p0

    int-to-float v0, v4

    div-float/2addr p0, v0

    cmpg-float p0, p1, p0

    if-gez p0, :cond_3

    goto :goto_2

    :cond_3
    move v2, v3

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->getTouchRegionRectF()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->extraDisplayInfo:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result p0

    goto :goto_1

    :cond_5
    move p0, v3

    :goto_1
    int-to-float p0, p0

    sub-float/2addr v0, p0

    int-to-float p0, v4

    div-float/2addr v0, p0

    cmpg-float p0, p1, v0

    if-gez p0, :cond_3

    :goto_2
    return v2

    :cond_6
    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->getTouchRegionRectF()Landroid/graphics/RectF;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p0

    int-to-float v0, v1

    div-float/2addr p0, v0

    cmpg-float p0, p1, p0

    if-gez p0, :cond_7

    goto :goto_3

    :cond_7
    move v2, v3

    :goto_3
    return v2
.end method

.method private final isRight(F)Z
    .locals 5

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_LARGE_EXTRA_DISPLAY()Z

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->extraDisplayInfo:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->getRotation()I

    move-result v0

    if-eq v0, v2, :cond_4

    if-eq v0, v3, :cond_2

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->getTouchRegionRectF()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v1, 0x4

    int-to-float v1, v1

    div-float/2addr v0, v1

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->getTouchRegionRectF()Landroid/graphics/RectF;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p0

    int-to-float v0, v3

    div-float/2addr p0, v0

    cmpg-float p0, p1, p0

    if-gez p0, :cond_3

    goto :goto_2

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->getTouchRegionRectF()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->extraDisplayInfo:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result p0

    goto :goto_0

    :cond_1
    move p0, v4

    :goto_0
    int-to-float p0, p0

    add-float/2addr v0, p0

    int-to-float p0, v3

    div-float/2addr v0, p0

    cmpl-float p0, p1, v0

    if-ltz p0, :cond_3

    goto :goto_2

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->getTouchRegionRectF()Landroid/graphics/RectF;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p0

    int-to-float v0, v3

    div-float/2addr p0, v0

    cmpl-float p0, p1, p0

    if-ltz p0, :cond_3

    goto :goto_2

    :cond_3
    move v2, v4

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->getTouchRegionRectF()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->extraDisplayInfo:Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result p0

    goto :goto_1

    :cond_5
    move p0, v4

    :goto_1
    int-to-float p0, p0

    sub-float/2addr v0, p0

    int-to-float p0, v3

    div-float/2addr v0, p0

    cmpl-float p0, p1, v0

    if-ltz p0, :cond_3

    :goto_2
    return v2

    :cond_6
    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->getTouchRegionRectF()Landroid/graphics/RectF;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p0

    int-to-float v0, v1

    div-float/2addr p0, v0

    int-to-float v0, v3

    mul-float/2addr p0, v0

    cmpl-float p0, p1, p0

    if-ltz p0, :cond_7

    goto :goto_3

    :cond_7
    move v2, v4

    :goto_3
    return v2
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->context:Landroid/content/Context;

    return-object p0
.end method

.method public getDisableQuickSwitchRegion()Landroid/graphics/RectF;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/region/TouchRegion$DefaultImpls;->getDisableQuickSwitchRegion(Lcom/honeyspace/gesture/region/TouchRegion;)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public getInsensitiveRegion()Landroid/graphics/RectF;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/gesture/region/TouchRegion$DefaultImpls;->getInsensitiveRegion(Lcom/honeyspace/gesture/region/TouchRegion;)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public getNaviMode()Lcom/honeyspace/sdk/NaviMode;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->naviMode:Lcom/honeyspace/sdk/NaviMode;

    return-object p0
.end method

.method public getRegionPosition()Lcom/honeyspace/gesture/region/RegionPosition;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    return-object p0
.end method

.method public getRegionType(FF)Lcom/honeyspace/gesture/region/RegionManager$RegionType;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->isBackRegion(F)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->BACK:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->HOME:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    :goto_0
    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public getTouchRegionRectF()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->touchRegionRectF:Landroid/graphics/RectF;

    return-object p0
.end method

.method public setRegionPosition(Lcom/honeyspace/gesture/region/RegionPosition;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    return-void
.end method

.method public setTouchRegionRectF(Landroid/graphics/RectF;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->touchRegionRectF:Landroid/graphics/RectF;

    return-void
.end method

.method public updateRegion(Lcom/honeyspace/gesture/entity/DeviceState;)V
    .locals 3

    const-string v0, "deviceState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/DeviceState;->getExtraDisplayInfo()Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/DeviceState;->getNavigationBarHeight()I

    move-result p1

    iget-object v1, p0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0701e1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;->getTouchRegionRectF()Landroid/graphics/RectF;

    move-result-object p0

    iget v1, v0, Landroid/graphics/Point;->y:I

    sub-int p1, v1, p1

    int-to-float p1, p1

    iget v0, v0, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, p1, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method
