.class public final Lcom/honeyspace/gesture/region/NoGestureTouchRegion;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/gesture/region/TouchRegion;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final context:Landroid/content/Context;

.field private final naviMode:Lcom/honeyspace/sdk/NaviMode;

.field private regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

.field private final tag:Ljava/lang/String;

.field private touchRegionRectF:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/NoGestureTouchRegion;->context:Landroid/content/Context;

    const-string p1, "NoGestureTouchRegion"

    iput-object p1, p0, Lcom/honeyspace/gesture/region/NoGestureTouchRegion;->tag:Ljava/lang/String;

    sget-object p1, Lcom/honeyspace/sdk/NaviMode;->THREE_BUTTON:Lcom/honeyspace/sdk/NaviMode;

    iput-object p1, p0, Lcom/honeyspace/gesture/region/NoGestureTouchRegion;->naviMode:Lcom/honeyspace/sdk/NaviMode;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/NoGestureTouchRegion;->touchRegionRectF:Landroid/graphics/RectF;

    new-instance p1, Lcom/honeyspace/gesture/region/RegionPosition$BOTTOM;

    invoke-direct {p1}, Lcom/honeyspace/gesture/region/RegionPosition$BOTTOM;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/NoGestureTouchRegion;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    return-void
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/NoGestureTouchRegion;->context:Landroid/content/Context;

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

    iget-object p0, p0, Lcom/honeyspace/gesture/region/NoGestureTouchRegion;->naviMode:Lcom/honeyspace/sdk/NaviMode;

    return-object p0
.end method

.method public getRegionPosition()Lcom/honeyspace/gesture/region/RegionPosition;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/NoGestureTouchRegion;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    return-object p0
.end method

.method public getRegionType(FF)Lcom/honeyspace/gesture/region/RegionManager$RegionType;
    .locals 0

    sget-object p0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->NONE:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/NoGestureTouchRegion;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public getTouchRegionRectF()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/NoGestureTouchRegion;->touchRegionRectF:Landroid/graphics/RectF;

    return-object p0
.end method

.method public setRegionPosition(Lcom/honeyspace/gesture/region/RegionPosition;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/NoGestureTouchRegion;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    return-void
.end method

.method public setTouchRegionRectF(Landroid/graphics/RectF;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/NoGestureTouchRegion;->touchRegionRectF:Landroid/graphics/RectF;

    return-void
.end method

.method public updateRegion(Lcom/honeyspace/gesture/entity/DeviceState;)V
    .locals 1

    const-string v0, "deviceState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p1, Lcom/honeyspace/gesture/utils/DeadZoneHole;->Companion:Lcom/honeyspace/gesture/utils/DeadZoneHole$Companion;

    iget-object p0, p0, Lcom/honeyspace/gesture/region/NoGestureTouchRegion;->context:Landroid/content/Context;

    invoke-virtual {p1, p0}, Lcom/honeyspace/gesture/utils/DeadZoneHole$Companion;->resetDeadZoneHole(Landroid/content/Context;)V

    return-void
.end method
