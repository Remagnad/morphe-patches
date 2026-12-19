.class public final Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$Companion;
    }
.end annotation


# static fields
.field public static final ANIMATION_DURATION_MS:J = 0x64L

.field public static final CORNER_RADIUS_SIZE:F = 42.0f

.field public static final Companion:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$Companion;

.field public static final FLING_ANIMATION_DURATION_MS:J = 0x1c2L

.field private static final FLING_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

.field private static final INTERPOLATOR:Landroid/view/animation/AccelerateInterpolator;

.field public static final MAX_FLING_SCALE_DOWN_HALF_SIZE:F = 0.1f

.field public static final MAX_FLING_SCALE_DOWN_SIZE:F = 0.2f

.field public static final MAX_SCALE_DOWN_HALF_SIZE:F = 0.075f

.field public static final MAX_SCALE_DOWN_SIZE:F = 0.15f

.field public static final MIN_PROGRESS_GESTURE:F = 0.3f

.field private static final STATE_ANIMATION_ENDED:I

.field private static final STATE_ANIMATION_INITIALIZED:I

.field private static final STATE_ANIMATION_STARTED:I

.field private static final STATE_NAMES:[Ljava/lang/String;

.field public static final SUB_HOME_CLASS_NAME:Ljava/lang/String; = "com.android.systemui.subscreen.SubHomeActivity"

.field public static final SUB_HOME_PACKAGE_NAME:Ljava/lang/String; = "com.android.systemui"


# instance fields
.field private appTargets:[Landroid/view/RemoteAnimationTarget;

.field private final context:Landroid/content/Context;

.field private final deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

.field private final downPos:Landroid/graphics/PointF;

.field private finish:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final gestureMotionDetector:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;

.field private final inputMonitor:Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

.field private final isSGestureNaviMode:Z

.field private final isTopSubHomeTask:Z

.field private final keyInjector:Lcom/honeyspace/gesture/keyinject/KeyInjector;

.field private lastProgress:F

.field private final pendingIntent:Landroid/app/PendingIntent;

.field private progress:F

.field private final recentTasks:Lg5/d;

.field private recentsAnimationController:Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;

.field private final regionManager:Lcom/honeyspace/gesture/region/RegionManager;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private startSubHome:Z

.field private stateCallbacks:Lcom/honeyspace/gesture/utils/MultiStateCallback;

.field private final swipeUpDistance:I

.field private final tag:Ljava/lang/String;

.field private final vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

.field private final windowCropRect:Landroid/graphics/Rect;


# direct methods
.method public static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->Companion:Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$Companion;

    new-instance v1, Landroid/view/animation/PathInterpolator;

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const v4, 0x3e6147ae    # 0.22f

    const/high16 v5, 0x3e800000    # 0.25f

    invoke-direct {v1, v4, v5, v2, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v1, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->FLING_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    sput-object v1, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->INTERPOLATOR:Landroid/view/animation/AccelerateInterpolator;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    sput-object v1, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->STATE_NAMES:[Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "STATE_ANIMATION_INITIALIZED"

    invoke-static {v0, v1, v2}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$Companion;->access$getFlagForIndex(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$Companion;ILjava/lang/String;)I

    move-result v1

    sput v1, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->STATE_ANIMATION_INITIALIZED:I

    const/4 v1, 0x1

    const-string v2, "STATE_ANIMATION_STARTED"

    invoke-static {v0, v1, v2}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$Companion;->access$getFlagForIndex(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$Companion;ILjava/lang/String;)I

    move-result v1

    sput v1, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->STATE_ANIMATION_STARTED:I

    const/4 v1, 0x2

    const-string v2, "STATE_ANIMATION_ENDED"

    invoke-static {v0, v1, v2}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$Companion;->access$getFlagForIndex(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$Companion;ILjava/lang/String;)I

    move-result v0

    sput v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->STATE_ANIMATION_ENDED:I

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;Lcom/honeyspace/gesture/entity/DeviceState;Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;Lcom/honeyspace/gesture/keyinject/KeyInjector;Lcom/honeyspace/gesture/utils/Vibrator;Lg5/d;)V
    .locals 12
    .param p2    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param

    move-object v0, p0

    move-object v1, p1

    move-object v8, p2

    move-object/from16 v2, p4

    move-object/from16 v9, p6

    move-object/from16 v3, p7

    move-object/from16 v4, p8

    move-object/from16 v5, p9

    move-object/from16 v6, p10

    const-string v7, "scope"

    invoke-static {p1, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "context"

    invoke-static {p2, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "topTaskUseCase"

    move-object v10, p3

    invoke-static {p3, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "regionManager"

    invoke-static {v2, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "systemGestureUseCase"

    move-object/from16 v11, p5

    invoke-static {v11, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "deviceState"

    invoke-static {v9, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "inputMonitor"

    invoke-static {v3, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "keyInjector"

    invoke-static {v4, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "vibrator"

    invoke-static {v5, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "recentTasks"

    invoke-static {v6, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object v8, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->context:Landroid/content/Context;

    iput-object v2, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    iput-object v9, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    iput-object v3, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->inputMonitor:Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    iput-object v4, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->keyInjector:Lcom/honeyspace/gesture/keyinject/KeyInjector;

    iput-object v5, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    iput-object v6, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->recentTasks:Lg5/d;

    const-string v3, "ExtraDisplayInputHandler"

    iput-object v3, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->tag:Ljava/lang/String;

    invoke-virtual/range {p5 .. p5}, Lcom/honeyspace/gesture/usecase/SystemGestureUseCase;->isNavbarGone()Z

    move-result v3

    const/4 v11, 0x0

    if-nez v3, :cond_0

    invoke-virtual/range {p6 .. p6}, Lcom/honeyspace/gesture/entity/DeviceState;->getNaviMode()Lcom/honeyspace/sdk/NaviMode;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/sdk/NaviMode;->S_GESTURE:Lcom/honeyspace/sdk/NaviMode;

    if-ne v3, v4, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move v3, v11

    :goto_0
    iput-boolean v3, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->isSGestureNaviMode:Z

    invoke-virtual {p3}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isSubHomeTask()Z

    move-result v3

    iput-boolean v3, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->isTopSubHomeTask:Z

    new-instance v10, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;

    invoke-interface/range {p4 .. p4}, Lcom/honeyspace/gesture/region/RegionManager;->getRegionPosition()Lcom/honeyspace/gesture/region/RegionPosition;

    move-result-object v4

    const/4 v5, 0x0

    new-instance v6, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$gestureMotionDetector$1;

    invoke-direct {v6, p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$gestureMotionDetector$1;-><init>(Ljava/lang/Object;)V

    const/4 v7, 0x0

    move-object v2, v10

    move-object v3, p2

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;-><init>(Landroid/content/Context;Lcom/honeyspace/gesture/region/RegionPosition;ILum/c;Z)V

    iput-object v10, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->gestureMotionDetector:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0701e2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->swipeUpDistance:I

    new-instance v2, Lcom/android/systemui/shared/condition/d;

    const/4 v3, 0x4

    invoke-direct {v2, v3, p0}, Lcom/android/systemui/shared/condition/d;-><init>(ILjava/lang/Object;)V

    iput-object v2, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->finish:Ljava/util/function/Consumer;

    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2}, Landroid/graphics/PointF;-><init>()V

    iput-object v2, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->downPos:Landroid/graphics/PointF;

    new-instance v2, Lcom/honeyspace/gesture/utils/MultiStateCallback;

    sget-object v3, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->STATE_NAMES:[Ljava/lang/String;

    invoke-direct {v2, v3, p1}, Lcom/honeyspace/gesture/utils/MultiStateCallback;-><init>([Ljava/lang/String;Lkotlinx/coroutines/CoroutineScope;)V

    iput-object v2, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->stateCallbacks:Lcom/honeyspace/gesture/utils/MultiStateCallback;

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "com.android.systemui"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const v2, 0x3000008

    invoke-static {p2, v11, v1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    const-string v2, "getActivity(\n           \u2026LL_IN_COMPONENT\n        )"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->pendingIntent:Landroid/app/PendingIntent;

    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual/range {p6 .. p6}, Lcom/honeyspace/gesture/entity/DeviceState;->getExtraDisplayInfo()Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Point;->x:I

    invoke-virtual/range {p6 .. p6}, Lcom/honeyspace/gesture/entity/DeviceState;->getExtraDisplayInfo()Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Point;->y:I

    invoke-direct {v1, v11, v11, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v1, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->windowCropRect:Landroid/graphics/Rect;

    iget-object v1, v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->stateCallbacks:Lcom/honeyspace/gesture/utils/MultiStateCallback;

    sget v2, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->STATE_ANIMATION_STARTED:I

    sget v3, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->STATE_ANIMATION_ENDED:I

    or-int/2addr v2, v3

    new-instance v3, Landroidx/activity/b;

    const/16 v4, 0xe

    invoke-direct {v3, v4, p0}, Landroidx/activity/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v2, v3}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->runOnceAtState(ILjava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->endSubHomeGestureTransition()V

    return-void
.end method

.method public static final synthetic access$getAppTargets$p(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;)[Landroid/view/RemoteAnimationTarget;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->appTargets:[Landroid/view/RemoteAnimationTarget;

    return-object p0
.end method

.method public static final synthetic access$getFLING_INTERPOLATOR$cp()Landroid/view/animation/PathInterpolator;
    .locals 1

    sget-object v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->FLING_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    return-object v0
.end method

.method public static final synthetic access$getINTERPOLATOR$cp()Landroid/view/animation/AccelerateInterpolator;
    .locals 1

    sget-object v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->INTERPOLATOR:Landroid/view/animation/AccelerateInterpolator;

    return-object v0
.end method

.method public static final synthetic access$getSTATE_ANIMATION_ENDED$cp()I
    .locals 1

    sget v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->STATE_ANIMATION_ENDED:I

    return v0
.end method

.method public static final synthetic access$getSTATE_ANIMATION_INITIALIZED$cp()I
    .locals 1

    sget v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->STATE_ANIMATION_INITIALIZED:I

    return v0
.end method

.method public static final synthetic access$getSTATE_ANIMATION_STARTED$cp()I
    .locals 1

    sget v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->STATE_ANIMATION_STARTED:I

    return v0
.end method

.method public static final synthetic access$getSTATE_NAMES$cp()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->STATE_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getStateCallbacks$p(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;)Lcom/honeyspace/gesture/utils/MultiStateCallback;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->stateCallbacks:Lcom/honeyspace/gesture/utils/MultiStateCallback;

    return-object p0
.end method

.method public static final synthetic access$setAppTargets$p(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;[Landroid/view/RemoteAnimationTarget;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->appTargets:[Landroid/view/RemoteAnimationTarget;

    return-void
.end method

.method public static final synthetic access$setRecentsAnimationController$p(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->recentsAnimationController:Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;

    return-void
.end method

.method public static final synthetic access$startSubHomeActivity(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->startSubHomeActivity()V

    return-void
.end method

.method private final apply(Landroid/graphics/Matrix;F)V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->appTargets:[Landroid/view/RemoteAnimationTarget;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lcom/honeyspace/transition/utils/SurfaceTransaction;

    invoke-direct {v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;-><init>()V

    iget-object v1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->appTargets:[Landroid/view/RemoteAnimationTarget;

    if-eqz v1, :cond_2

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    iget-object v5, v4, Landroid/view/RemoteAnimationTarget;->leash:Landroid/view/SurfaceControl;

    const-string v6, "target.leash"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v5

    iget-object v4, v4, Landroid/view/RemoteAnimationTarget;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v4}, Landroid/app/WindowConfiguration;->getActivityType()I

    move-result v4

    const/4 v6, 0x2

    if-ne v4, v6, :cond_1

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v4, p2

    invoke-virtual {v5, v4}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    goto :goto_1

    :cond_1
    invoke-virtual {v5, p1}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setMatrix(Landroid/graphics/Matrix;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v4

    iget-object v5, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->windowCropRect:Landroid/graphics/Rect;

    invoke-virtual {v4, v5}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setWindowCrop(Landroid/graphics/Rect;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v4

    invoke-virtual {v4, p2}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setAlpha(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    move-result-object v4

    const/high16 v5, 0x42280000    # 42.0f

    invoke-virtual {v4, v5}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;->setCornerRadius(F)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lcom/honeyspace/transition/utils/SurfaceTransaction;->getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;->apply()V

    return-void
.end method

.method public static synthetic b(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;Landroid/animation/ValueAnimator;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->finishTouchTracking$lambda$6$lambda$4(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;Landroid/animation/ValueAnimator;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public static synthetic c(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;Ljava/lang/Boolean;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->finish$lambda$0(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;Ljava/lang/Boolean;)V

    return-void
.end method

.method private final closeSystemWindow(Ljava/lang/String;)V
    .locals 7

    iget-boolean v0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->isSGestureNaviMode:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "closeSystemWindow, "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$closeSystemWindow$1;

    const/4 p0, 0x0

    invoke-direct {v4, p1, p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$closeSystemWindow$1;-><init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static synthetic d(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;Landroid/animation/ValueAnimator;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->finishTouchTracking$lambda$3$lambda$1(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;Landroid/animation/ValueAnimator;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method private final endSubHomeGestureTransition()V
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->startSubHome:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "endSubHomeGestureTransition, starSubHome="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->recentsAnimationController:Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->startSubHome:Z

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lcom/android/systemui/shared/system/RecentsAnimationControllerCompat;->finish(ZZ)V

    :cond_0
    return-void
.end method

.method private static final finish$lambda$0(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;Ljava/lang/Boolean;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "isFling"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->finish:Ljava/util/function/Consumer;

    iget-object v0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->stateCallbacks:Lcom/honeyspace/gesture/utils/MultiStateCallback;

    sget v1, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->STATE_ANIMATION_INITIALIZED:I

    invoke-virtual {v0, v1}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->hasState(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->finishTouchTracking(Z)V

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->getKeyCode()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->injectKey(IZ)V

    return-void
.end method

.method private final finishTouchTracking(Z)V
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "finishTouchTracking, isFling="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const-string v0, "homekey"

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->closeSystemWindow(Ljava/lang/String;)V

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->vibrate(I)V

    :cond_0
    iget v0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->progress:F

    iput v0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->lastProgress:F

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-eqz p1, :cond_1

    new-array p1, v2, [F

    fill-array-data p1, :array_0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    const-wide/16 v2, 0x1c2

    invoke-virtual {p1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    sget-object v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->FLING_INTERPOLATOR:Landroid/view/animation/PathInterpolator;

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v0, Lcom/honeyspace/gesture/extradisplaygesture/a;

    invoke-direct {v0, p0, p1, v1}, Lcom/honeyspace/gesture/extradisplaygesture/a;-><init>(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;Landroid/animation/ValueAnimator;I)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$finishTouchTracking$lambda$3$$inlined$doOnEnd$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$finishTouchTracking$lambda$3$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;)V

    invoke-virtual {p1, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :cond_1
    new-array p1, v2, [F

    aput v0, p1, v1

    const/4 v0, 0x0

    const/4 v1, 0x1

    aput v0, p1, v1

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    const-wide/16 v2, 0x64

    invoke-virtual {p1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    sget-object v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->INTERPOLATOR:Landroid/view/animation/AccelerateInterpolator;

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v0, Lcom/honeyspace/gesture/extradisplaygesture/a;

    invoke-direct {v0, p0, p1, v1}, Lcom/honeyspace/gesture/extradisplaygesture/a;-><init>(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;Landroid/animation/ValueAnimator;I)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$finishTouchTracking$lambda$6$$inlined$doOnEnd$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$finishTouchTracking$lambda$6$$inlined$doOnEnd$1;-><init>(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;)V

    invoke-virtual {p1, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private static final finishTouchTracking$lambda$3$lambda$1(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;Landroid/animation/ValueAnimator;Landroid/animation/ValueAnimator;)V
    .locals 0

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {p1, p2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->progress:F

    invoke-direct {p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->updateFlingAnimatedTarget()V

    return-void
.end method

.method private static final finishTouchTracking$lambda$6$lambda$4(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;Landroid/animation/ValueAnimator;Landroid/animation/ValueAnimator;)V
    .locals 0

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type kotlin.Float"

    invoke-static {p1, p2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->progress:F

    invoke-direct {p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->updateTarget()V

    return-void
.end method

.method private final getKeyCode()I
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->isSGestureNaviMode:Z

    const/4 v1, 0x3

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->regionManager:Lcom/honeyspace/gesture/region/RegionManager;

    iget-object p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->downPos:Landroid/graphics/PointF;

    iget v2, p0, Landroid/graphics/PointF;->x:F

    iget p0, p0, Landroid/graphics/PointF;->y:F

    invoke-interface {v0, v2, p0}, Lcom/honeyspace/gesture/region/RegionManager;->getRegionType(FF)Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->BACK:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    if-ne p0, v0, :cond_1

    const/4 v1, 0x4

    :cond_1
    return v1
.end method

.method private final injectKey(IZ)V
    .locals 4

    iget-boolean v0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->isSGestureNaviMode:Z

    iget-boolean v1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->isTopSubHomeTask:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "injectKey, keyCode="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", isSGestureNaviMode="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isTopSubHomeTask="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isFling="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-nez p2, :cond_0

    return-void

    :cond_0
    const-string p2, "homekey"

    invoke-direct {p0, p2}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->closeSystemWindow(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->vibrate(I)V

    iget-boolean p2, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->isSGestureNaviMode:Z

    if-nez p2, :cond_1

    iget-boolean p2, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->isTopSubHomeTask:Z

    if-eqz p2, :cond_1

    return-void

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->keyInjector:Lcom/honeyspace/gesture/keyinject/KeyInjector;

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getCurrentUserId()I

    move-result p2

    const/4 v0, 0x1

    invoke-interface {p0, p1, p2, v0}, Lcom/honeyspace/gesture/keyinject/KeyInjector;->injectKey(III)V

    return-void
.end method

.method private final pilferPointers()V
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->isSGestureNaviMode:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->isTopSubHomeTask:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "recentapps"

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->closeSystemWindow(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->inputMonitor:Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;

    invoke-interface {p0}, Lcom/honeyspace/gesture/inputproxy/InputMonitorProxy;->pilferPointers()V

    return-void
.end method

.method private final startSubHomeActivity()V
    .locals 5

    const-string v0, "startSubHomeActivity"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    iget-object v2, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->context:Landroid/content/Context;

    invoke-direct {p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->subHomeIntent()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    const/4 v4, 0x0

    invoke-static {v4}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v4

    invoke-static {v2, v3, v0, v4}, Lcom/android/systemui/shared/launcher/ContextUtils;->startActivityAsUser(Landroid/content/Context;Landroid/content/Intent;Landroid/os/Bundle;Landroid/os/UserHandle;)V

    iput-boolean v1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->startSubHome:Z

    return-void
.end method

.method private final startSubHomeGestureTransition()V
    .locals 7

    iget-boolean v0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->isSGestureNaviMode:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->isTopSubHomeTask:Z

    if-nez v0, :cond_1

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_LARGE_EXTRA_DISPLAY()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "startSubHomeGestureTransition"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$startSubHomeGestureTransition$runner$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler$startSubHomeGestureTransition$runner$1;-><init>(Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;)V

    move-object v6, v0

    check-cast v6, Landroid/view/IRecentsAnimationRunner;

    :try_start_0
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    invoke-static {v0}, Lcom/android/systemui/shared/launcher/ActivityOptionsCompat;->setTransientLaunch(Landroid/app/ActivityOptions;)Landroid/app/ActivityOptions;

    iget-object v1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->recentTasks:Lg5/d;

    iget-object v2, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->pendingIntent:Landroid/app/PendingIntent;

    invoke-direct {p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->subHomeIntent()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v4

    iget-object v0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/systemui/shared/launcher/ContextCompat;->getIApplicationThread(Landroid/content/Context;)Landroid/app/IApplicationThread;

    move-result-object v5

    invoke-interface/range {v1 .. v6}, Lg5/d;->S(Landroid/app/PendingIntent;Landroid/content/Intent;Landroid/os/Bundle;Landroid/app/IApplicationThread;Landroid/view/IRecentsAnimationRunner;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->stateCallbacks:Lcom/honeyspace/gesture/utils/MultiStateCallback;

    sget v0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->STATE_ANIMATION_INITIALIZED:I

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/utils/MultiStateCallback;->setState(I)V

    return-void

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startSubHomeGestureTransition, "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void
.end method

.method private final subHomeIntent()Landroid/content/Intent;
    .locals 3

    new-instance p0, Landroid/content/Intent;

    const-string v0, "android.intent.action.MAIN"

    invoke-direct {p0, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "android.intent.category.SECONDARY_HOME"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    const-string v0, "com.android.systemui"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.android.systemui.subscreen.SubHomeActivity"

    invoke-direct {v1, v0, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p0

    const/high16 v0, 0x10010000

    invoke-virtual {p0, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object p0

    const-string v0, "Intent(Intent.ACTION_MAI\u2026AG_ACTIVITY_NO_ANIMATION)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final updateFlingAnimatedTarget()V
    .locals 5

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iget v1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->lastProgress:F

    const v2, 0x3e4ccccd    # 0.2f

    mul-float v3, v1, v2

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v3, v4, v3

    mul-float/2addr v1, v2

    sub-float v1, v4, v1

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    iget v1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->lastProgress:F

    iget-object v2, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/entity/DeviceState;->getExtraDisplayInfo()Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    mul-float/2addr v1, v2

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v1, v2

    iget v2, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->progress:F

    sub-float v2, v4, v2

    iget v3, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->swipeUpDistance:I

    int-to-float v3, v3

    mul-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget v1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->progress:F

    const/4 v2, 0x2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    sub-float/2addr v1, v4

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->apply(Landroid/graphics/Matrix;F)V

    return-void
.end method

.method private final updateTarget()V
    .locals 6

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iget v1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->progress:F

    const v2, 0x3e19999a    # 0.15f

    mul-float v3, v1, v2

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v3, v4, v3

    mul-float/2addr v1, v2

    sub-float v1, v4, v1

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    iget v1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->progress:F

    iget-object v2, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/entity/DeviceState;->getExtraDisplayInfo()Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    mul-float/2addr v1, v2

    const v2, 0x3d99999a    # 0.075f

    mul-float/2addr v1, v2

    iget v3, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->progress:F

    iget-object v5, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    invoke-virtual {v5}, Lcom/honeyspace/gesture/entity/DeviceState;->getExtraDisplayInfo()Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v5

    iget v5, v5, Landroid/graphics/Point;->y:I

    int-to-float v5, v5

    mul-float/2addr v3, v5

    mul-float/2addr v3, v2

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    invoke-direct {p0, v0, v4}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->apply(Landroid/graphics/Matrix;F)V

    return-void
.end method

.method private final vibrate(I)V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    sget-object p1, Lcom/honeyspace/gesture/utils/Vibrator;->Companion:Lcom/honeyspace/gesture/utils/Vibrator$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/utils/Vibrator$Companion;->getVIBRATION_COMMON_V()I

    move-result p1

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/honeyspace/gesture/utils/Vibrator;->Companion:Lcom/honeyspace/gesture/utils/Vibrator$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/utils/Vibrator$Companion;->getVIBRATION_COMMON_W()I

    move-result p1

    :goto_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/utils/Vibrator;->vibrate(I)V

    return-void
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final onGestureMotionEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)V
    .locals 2

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onGestureMotionEvent, event="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDown;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->downPos:Landroid/graphics/PointF;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDown;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDown;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDown;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0, v0, p1}, Landroid/graphics/PointF;->set(FF)V

    goto :goto_2

    :cond_0
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->pilferPointers()V

    invoke-direct {p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->startSubHomeGestureTransition()V

    goto :goto_2

    :cond_1
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;

    if-eqz v0, :cond_2

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;->getDistanceY()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->swipeUpDistance:I

    int-to-float v0, v0

    div-float/2addr p1, v0

    iput p1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->progress:F

    invoke-direct {p0}, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->updateTarget()V

    goto :goto_2

    :cond_2
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;

    if-eqz v0, :cond_3

    iget-object p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->finish:Ljava/util/function/Consumer;

    if-eqz p0, :cond_6

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    move p1, v1

    goto :goto_0

    :cond_4
    instance-of p1, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionCancel;

    :goto_0
    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->finish:Ljava/util/function/Consumer;

    if-eqz p1, :cond_6

    iget p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->progress:F

    const v0, 0x3e99999a    # 0.3f

    cmpl-float p0, p0, v0

    if-ltz p0, :cond_5

    goto :goto_1

    :cond_5
    const/4 v1, 0x0

    :goto_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_6
    :goto_2
    return-void
.end method

.method public final onMotionEvent(Landroid/view/MotionEvent;)V
    .locals 1

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/extradisplaygesture/ExtraDisplayInputHandler;->gestureMotionDetector:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->onTouchEvent(Landroid/view/MotionEvent;)V

    return-void
.end method
