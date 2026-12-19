.class public final Lcom/honeyspace/gesture/region/RegionManagerImpl;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/gesture/region/RegionManager;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/region/RegionManagerImpl$WhenMappings;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

.field private final navigationRepository:Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;

.field private final navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

.field private overlayWindow:Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;

.field private final overviewEventSource:Lcom/honeyspace/sdk/source/OverviewEventSource;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

.field private final tag:Ljava/lang/String;

.field private final taskChangerUseCase:Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

.field private touchRegion:Lcom/honeyspace/gesture/region/TouchRegion;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/sdk/source/OverviewEventSource;Lcom/honeyspace/common/utils/NavigationSizeSource;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;)V
    .locals 6
    .param p2    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemGestureUseCase"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "overviewEventSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "navigationSizeSource"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "navigationRepository"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskChangerUseCase"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->context:Landroid/content/Context;

    iput-object p3, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    iput-object p4, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->overviewEventSource:Lcom/honeyspace/sdk/source/OverviewEventSource;

    iput-object p5, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    iput-object p6, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->navigationRepository:Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;

    iput-object p7, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->taskChangerUseCase:Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    const-string p3, "RegionManagerImpl"

    iput-object p3, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->tag:Ljava/lang/String;

    new-instance p3, Lcom/honeyspace/gesture/region/NoGestureTouchRegion;

    invoke-direct {p3, p2}, Lcom/honeyspace/gesture/region/NoGestureTouchRegion;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->touchRegion:Lcom/honeyspace/gesture/region/TouchRegion;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/region/RegionManagerImpl$1;

    const/4 p2, 0x0

    invoke-direct {v3, p0, p2}, Lcom/honeyspace/gesture/region/RegionManagerImpl$1;-><init>(Lcom/honeyspace/gesture/region/RegionManagerImpl;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$getOverviewEventSource$p(Lcom/honeyspace/gesture/region/RegionManagerImpl;)Lcom/honeyspace/sdk/source/OverviewEventSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->overviewEventSource:Lcom/honeyspace/sdk/source/OverviewEventSource;

    return-object p0
.end method

.method public static final synthetic access$updateOverlayWindow(Lcom/honeyspace/gesture/region/RegionManagerImpl;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/region/RegionManagerImpl;->updateOverlayWindow()V

    return-void
.end method

.method private final changeTouchRegion()V
    .locals 14

    iget-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->touchRegion:Lcom/honeyspace/gesture/region/TouchRegion;

    iget-object v1, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    const-string v2, "deviceState"

    const/4 v3, 0x0

    if-eqz v1, :cond_b

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "changeTouchRegion() called with: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " to "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/DeviceState;->getDisplayId()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    iget-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/DeviceState;->getExtraDisplayInfo()Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->getFoldState()I

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/DeviceState;->getExtraDisplayInfo()Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->getFoldState()I

    move-result v0

    if-ne v0, v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/DeviceState;->getNaviMode()Lcom/honeyspace/sdk/NaviMode;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/gesture/region/RegionManagerImpl$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v2, v0

    const-string v2, "overlayWindow"

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    new-instance v0, Lcom/honeyspace/gesture/region/NoGestureTouchRegion;

    iget-object v1, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/region/NoGestureTouchRegion;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/honeyspace/gesture/region/SamsungTouchRegion;

    iget-object v1, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->context:Landroid/content/Context;

    iget-object v4, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->overlayWindow:Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;

    if-eqz v4, :cond_2

    iget-object v5, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    iget-object v6, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->taskChangerUseCase:Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    iget-object v7, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    move-object v2, v0

    move-object v3, v1

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/gesture/region/SamsungTouchRegion;-><init>(Landroid/content/Context;Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;Lcom/honeyspace/common/utils/NavigationSizeSource;)V

    goto :goto_0

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_3
    new-instance v0, Lcom/honeyspace/gesture/region/GoogleTouchRegion;

    iget-object v9, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->context:Landroid/content/Context;

    iget-object v10, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    iget-object v11, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->navigationRepository:Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;

    iget-object v12, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->overlayWindow:Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;

    if-eqz v12, :cond_4

    iget-object v13, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->taskChangerUseCase:Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    move-object v8, v0

    invoke-direct/range {v8 .. v13}, Lcom/honeyspace/gesture/region/GoogleTouchRegion;-><init>(Landroid/content/Context;Lcom/honeyspace/common/utils/NavigationSizeSource;Lcom/honeyspace/gesture/repository/navigation/NavigationRepository;Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;)V

    :goto_0
    iput-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->touchRegion:Lcom/honeyspace/gesture/region/TouchRegion;

    return-void

    :cond_4
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_5
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_6
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_7
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_8
    :goto_1
    new-instance v0, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;

    iget-object v1, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->context:Landroid/content/Context;

    iget-object v4, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    iget-object v5, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    if-eqz v5, :cond_9

    invoke-virtual {v5}, Lcom/honeyspace/gesture/entity/DeviceState;->getExtraDisplayInfo()Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    move-result-object v2

    invoke-direct {v0, v1, v4, v2}, Lcom/honeyspace/gesture/region/ExtraDisplayTouchRegion;-><init>(Landroid/content/Context;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;)V

    iput-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->touchRegion:Lcom/honeyspace/gesture/region/TouchRegion;

    return-void

    :cond_9
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_a
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_b
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method

.method private final supportOverlayWindow()Z
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/DeviceState;->getNaviMode()Lcom/honeyspace/sdk/NaviMode;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/NaviMode;->S_GESTURE:Lcom/honeyspace/sdk/NaviMode;

    if-eq v0, v1, :cond_1

    iget-object p0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->taskChangerUseCase:Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;->gestureOverlayWindowExpanded()Z

    move-result p0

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

    :cond_2
    const-string p0, "deviceState"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final updateOverlayWindow()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/gesture/region/RegionManagerImpl;->supportOverlayWindow()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->overlayWindow:Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;->updateOverlayWindow()V

    goto :goto_0

    :cond_0
    const-string p0, "overlayWindow"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public contains(FF)Z
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/RegionManagerImpl;->getRegion()Landroid/graphics/RectF;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p0

    return p0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->context:Landroid/content/Context;

    return-object p0
.end method

.method public getDisableQuickSwitchRegion()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->touchRegion:Lcom/honeyspace/gesture/region/TouchRegion;

    invoke-interface {p0}, Lcom/honeyspace/gesture/region/TouchRegion;->getDisableQuickSwitchRegion()Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public getInsensitiveRegion()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->touchRegion:Lcom/honeyspace/gesture/region/TouchRegion;

    invoke-interface {p0}, Lcom/honeyspace/gesture/region/TouchRegion;->getInsensitiveRegion()Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public getRegion()Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->touchRegion:Lcom/honeyspace/gesture/region/TouchRegion;

    invoke-interface {p0}, Lcom/honeyspace/gesture/region/TouchRegion;->getTouchRegionRectF()Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public getRegionPosition()Lcom/honeyspace/gesture/region/RegionPosition;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->touchRegion:Lcom/honeyspace/gesture/region/TouchRegion;

    invoke-interface {p0}, Lcom/honeyspace/gesture/region/TouchRegion;->getRegionPosition()Lcom/honeyspace/gesture/region/RegionPosition;

    move-result-object p0

    return-object p0
.end method

.method public getRegionType(FF)Lcom/honeyspace/gesture/region/RegionManager$RegionType;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->touchRegion:Lcom/honeyspace/gesture/region/TouchRegion;

    invoke-interface {v0, p1, p2}, Lcom/honeyspace/gesture/region/TouchRegion;->getRegionType(FF)Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    move-result-object v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getRegionType() called with: x = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ", y = "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ", type="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v0
.end method

.method public getRegionType(FFI)Lcom/honeyspace/gesture/region/RegionManager$RegionType;
    .locals 5

    .line 3
    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/RegionManagerImpl;->getRegion()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    int-to-float v1, p3

    sub-float/2addr v0, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    .line 4
    new-instance v2, Landroid/graphics/RectF;

    .line 5
    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/RegionManagerImpl;->getRegion()Landroid/graphics/RectF;

    move-result-object v3

    iget v3, v3, Landroid/graphics/RectF;->top:F

    add-float/2addr v1, v0

    .line 6
    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/RegionManagerImpl;->getRegion()Landroid/graphics/RectF;

    move-result-object v4

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    .line 7
    invoke-direct {v2, v0, v3, v1, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    if-eqz p3, :cond_0

    .line 8
    invoke-virtual {v2, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p3

    if-eqz p3, :cond_0

    sget-object p3, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->SPAY:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    goto :goto_0

    .line 9
    :cond_0
    iget-object p3, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->touchRegion:Lcom/honeyspace/gesture/region/TouchRegion;

    invoke-interface {p3, p1, p2}, Lcom/honeyspace/gesture/region/TouchRegion;->getRegionType(FF)Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    move-result-object p3

    .line 10
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getRegionType called with: x = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ", y = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ", type="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object p3
.end method

.method public final getScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public resetSwipeRegion(Lcom/honeyspace/gesture/entity/DeviceState;)V
    .locals 3

    const-string v0, "deviceState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    iget-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->overlayWindow:Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;

    if-nez v0, :cond_0

    new-instance v0, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory;

    iget-object v1, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->systemGestureUseCase:Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory;-><init>(Landroid/content/Context;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/overlaywindow/OverlayWindowFactory;->create(I)Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->overlayWindow:Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/gesture/region/RegionManagerImpl;->changeTouchRegion()V

    iget-object v0, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->touchRegion:Lcom/honeyspace/gesture/region/TouchRegion;

    invoke-interface {v0, p1}, Lcom/honeyspace/gesture/region/TouchRegion;->updateRegion(Lcom/honeyspace/gesture/entity/DeviceState;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/region/RegionManagerImpl;->supportOverlayWindow()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/honeyspace/gesture/region/RegionManagerImpl;->overlayWindow:Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;->removeOverlayWindow()V

    goto :goto_0

    :cond_1
    const-string p0, "overlayWindow"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/RegionManagerImpl;->getRegion()Landroid/graphics/RectF;

    move-result-object p1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/region/RegionManagerImpl;->getInsensitiveRegion()Landroid/graphics/RectF;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "resetSwipeRegion. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method
