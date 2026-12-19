.class public final Lcom/honeyspace/gesture/region/GoogleTouchRegion;
.super Lcom/honeyspace/gesture/region/AssistantTouchRegion;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/gesture/region/TouchRegion;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/region/GoogleTouchRegion$Companion;
    }
.end annotation


# static fields
.field public static final AMOUNT_INSENSITIVE_SCALE_HINT_OFF:F = 0.3f

.field public static final AMOUNT_INSENSITIVE_SCALE_HINT_ON:F = 0.5f

.field public static final Companion:Lcom/honeyspace/gesture/region/GoogleTouchRegion$Companion;


# instance fields
.field private final _disableQuickSwitchRegion:Landroid/graphics/RectF;

.field private final _insensitiveRegion:Landroid/graphics/RectF;

.field private final context:Landroid/content/Context;

.field private final naviMode:Lcom/honeyspace/sdk/NaviMode;

.field private final navigationRepository:Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;

.field private final navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

.field private final overlayWindow:Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;

.field private regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

.field private final tag:Ljava/lang/String;

.field private final taskChangerUseCase:Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

.field private touchRegionRectF:Landroid/graphics/RectF;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/region/GoogleTouchRegion$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/region/GoogleTouchRegion$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->Companion:Lcom/honeyspace/gesture/region/GoogleTouchRegion$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/utils/NavigationSizeSource;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "navigationSizeSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "navigationRepository"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskChangerUseCase"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/region/AssistantTouchRegion;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    iput-object p3, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->navigationRepository:Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;

    iput-object p4, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->overlayWindow:Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;

    iput-object p5, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->taskChangerUseCase:Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    const-string p1, "GoogleTouchRegion"

    iput-object p1, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->tag:Ljava/lang/String;

    sget-object p1, Lcom/honeyspace/sdk/NaviMode;->NO_BUTTON:Lcom/honeyspace/sdk/NaviMode;

    iput-object p1, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->naviMode:Lcom/honeyspace/sdk/NaviMode;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->touchRegionRectF:Landroid/graphics/RectF;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->_insensitiveRegion:Landroid/graphics/RectF;

    new-instance p1, Lcom/honeyspace/gesture/region/RegionPosition$BOTTOM;

    invoke-direct {p1}, Lcom/honeyspace/gesture/region/RegionPosition$BOTTOM;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->_disableQuickSwitchRegion:Landroid/graphics/RectF;

    return-void
.end method

.method private final addOverlayWindow()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->taskChangerUseCase:Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;->gestureOverlayWindowExpanded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->overlayWindow:Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->getTouchRegionRectF()Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->getTouchRegionRectF()Landroid/graphics/RectF;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result p0

    float-to-int p0, p0

    const/16 v2, 0x50

    invoke-interface {v0, v1, p0, v2}, Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;->addOverlayWindow(III)V

    :cond_1
    return-void
.end method

.method private final getAmountInsensitiveScale()F
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->gestureHintEnabled()Z

    move-result v0

    const v1, 0x3e99999a    # 0.3f

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->navigationRepository:Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;->getTransparentHint()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/high16 v1, 0x3f000000    # 0.5f

    :goto_0
    return v1
.end method

.method private final getInsensitiveHeight()F
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->getNavibarGestureBaseHeight()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-direct {p0}, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->getAmountInsensitiveScale()F

    move-result p0

    mul-float/2addr v0, p0

    return v0
.end method

.method private final getSoftNaviBarHeight()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/NavigationSizeSource;->getNavibarHeight()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    const/16 p0, 0x30

    :goto_0
    return p0
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->context:Landroid/content/Context;

    return-object p0
.end method

.method public getDisableQuickSwitchRegion()Landroid/graphics/RectF;
    .locals 1

    new-instance v0, Landroid/graphics/RectF;

    iget-object p0, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->_disableQuickSwitchRegion:Landroid/graphics/RectF;

    invoke-direct {v0, p0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    return-object v0
.end method

.method public getInsensitiveRegion()Landroid/graphics/RectF;
    .locals 1

    new-instance v0, Landroid/graphics/RectF;

    iget-object p0, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->_insensitiveRegion:Landroid/graphics/RectF;

    invoke-direct {v0, p0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    return-object v0
.end method

.method public getNaviMode()Lcom/honeyspace/sdk/NaviMode;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->naviMode:Lcom/honeyspace/sdk/NaviMode;

    return-object p0
.end method

.method public getRegionPosition()Lcom/honeyspace/gesture/region/RegionPosition;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    return-object p0
.end method

.method public getRegionType(FF)Lcom/honeyspace/gesture/region/RegionManager$RegionType;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->getRegionTypeIncludingAssistant(FF)Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    move-result-object p0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public getTouchRegionRectF()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->touchRegionRectF:Landroid/graphics/RectF;

    return-object p0
.end method

.method public setRegionPosition(Lcom/honeyspace/gesture/region/RegionPosition;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    return-void
.end method

.method public setTouchRegionRectF(Landroid/graphics/RectF;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->touchRegionRectF:Landroid/graphics/RectF;

    return-void
.end method

.method public updateRegion(Lcom/honeyspace/gesture/entity/DeviceState;)V
    .locals 6

    const-string v0, "deviceState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/DeviceState;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/DeviceState;->getNavigationBarHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->getTouchRegionRectF()Landroid/graphics/RectF;

    move-result-object v2

    iget v3, v0, Landroid/graphics/Point;->y:I

    sub-int v1, v3, v1

    int-to-float v1, v1

    iget v4, v0, Landroid/graphics/Point;->x:I

    int-to-float v4, v4

    int-to-float v3, v3

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v1, v4, v3}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v1, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->_insensitiveRegion:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    iget v3, v0, Landroid/graphics/Point;->y:I

    int-to-float v3, v3

    invoke-direct {p0}, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->getInsensitiveHeight()F

    move-result v4

    sub-float/2addr v3, v4

    invoke-virtual {v1, v5, v5, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v1, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->_disableQuickSwitchRegion:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    iget v0, v0, Landroid/graphics/Point;->y:I

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->getSoftNaviBarHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v0, v3

    invoke-virtual {v1, v5, v5, v2, v0}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->getTouchRegionRectF()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/honeyspace/gesture/region/AssistantTouchRegion;->updateAssistantRegion(Landroid/graphics/RectF;Lcom/honeyspace/gesture/entity/DeviceState;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->addOverlayWindow()V

    sget-object v0, Lcom/honeyspace/gesture/utils/DeadZoneHole;->Companion:Lcom/honeyspace/gesture/utils/DeadZoneHole$Companion;

    iget-object p0, p0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;->context:Landroid/content/Context;

    invoke-virtual {v0, p0, p1}, Lcom/honeyspace/gesture/utils/DeadZoneHole$Companion;->setDeadZoneHole(Landroid/content/Context;Lcom/honeyspace/gesture/entity/DeviceState;)V

    return-void
.end method
