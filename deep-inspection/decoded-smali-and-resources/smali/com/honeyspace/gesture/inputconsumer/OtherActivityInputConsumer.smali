.class public final Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;
.super Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$Companion;

.field public static final QUICK_SWITCH_DISPLAY_THRESHOLD:F = 0.9f


# instance fields
.field private _motionPaused:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final actionDownRunningTaskId:I

.field private final context:Landroid/content/Context;

.field private final deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

.field private final downPos:Landroid/graphics/PointF;

.field private final enableGestureHomeVibration:Z

.field private final extraTouchSlop:I

.field private flingDown:Z

.field private final flingThreshold:F

.field private flingUp:Z

.field private final insensitiveRegion:Landroid/graphics/RectF;

.field private final isCreatedOverlayWindow:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final isDeferredDown$delegate:Lmm/d;

.field private final isDisableQuickSwitch:Z

.field private isFinishTaskMoveAnimation:Z

.field private final isInDeferredRegion$delegate:Lmm/d;

.field private isStartTaskMoveAnimation:Z

.field private longPress:Z

.field private final motionEvent:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;",
            ">;"
        }
    .end annotation
.end field

.field private multiTouched:Z

.field private final name:Ljava/lang/String;

.field private final regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private singleTapUp:Z

.field private final systemDeferredDown:Z

.field private final topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

.field private vibrator:Lcom/honeyspace/gesture/utils/Vibrator;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$Companion;

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/entity/DeviceState;IZLcom/honeyspace/gesture/utils/Vibrator;ZLcom/honeyspace/gesture/region/RegionPosition;Landroid/graphics/RectF;Lum/a;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroid/content/Context;",
            "Lcom/honeyspace/gesture/usecase/TopTaskUseCase;",
            "Lcom/honeyspace/gesture/entity/DeviceState;",
            "IZ",
            "Lcom/honeyspace/gesture/utils/Vibrator;",
            "Z",
            "Lcom/honeyspace/gesture/region/RegionPosition;",
            "Landroid/graphics/RectF;",
            "Lum/a;",
            "Z)V"
        }
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "topTaskUseCase"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceState"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "vibrator"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "regionPosition"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "insensitiveRegion"

    invoke-static {p10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "isCreatedOverlayWindow"

    invoke-static {p11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->context:Landroid/content/Context;

    iput-object p3, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    iput-object p4, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    iput p5, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->actionDownRunningTaskId:I

    iput-boolean p6, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isDisableQuickSwitch:Z

    iput-object p7, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    iput-boolean p8, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->systemDeferredDown:Z

    iput-object p9, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    iput-object p10, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->insensitiveRegion:Landroid/graphics/RectF;

    iput-object p11, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isCreatedOverlayWindow:Lum/a;

    iput-boolean p12, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->enableGestureHomeVibration:Z

    const-string p1, "OtherActivityInputConsumer"

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->name:Ljava/lang/String;

    const/4 p1, 0x0

    const/4 p3, 0x0

    const/4 p4, 0x7

    invoke-static {p1, p1, p3, p4, p3}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p4

    iput-object p4, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->motionEvent:Lkotlinx/coroutines/flow/MutableSharedFlow;

    new-instance p4, Landroid/graphics/PointF;

    invoke-direct {p4}, Landroid/graphics/PointF;-><init>()V

    iput-object p4, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->downPos:Landroid/graphics/PointF;

    sget-object p4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p4}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p4

    iput-object p4, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->_motionPaused:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance p4, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$isDeferredDown$2;

    invoke-direct {p4, p0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$isDeferredDown$2;-><init>(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)V

    invoke-static {p4}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p4

    iput-object p4, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isDeferredDown$delegate:Lmm/d;

    new-instance p4, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$isInDeferredRegion$2;

    invoke-direct {p4, p0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$isInDeferredRegion$2;-><init>(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)V

    invoke-static {p4}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p4

    iput-object p4, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isInDeferredRegion$delegate:Lmm/d;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getInputConsumerScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object p5

    const/4 p6, 0x0

    const/4 p7, 0x0

    new-instance p8, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$1;

    invoke-direct {p8, p0, p3}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$1;-><init>(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Lkotlin/coroutines/Continuation;)V

    const/4 p9, 0x3

    const/4 p10, 0x0

    invoke-static/range {p5 .. p10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    sget-object p4, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->Companion:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;

    invoke-virtual {p4, p2}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;->flingThreshold(Landroid/content/Context;)F

    move-result p5

    iput p5, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->flingThreshold:F

    const/4 p5, 0x2

    invoke-static {p4, p2, p1, p5, p3}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;->extraTouchSlop$default(Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;Landroid/content/Context;IILjava/lang/Object;)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->extraTouchSlop:I

    return-void
.end method

.method public static final synthetic access$activate(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->activate()V

    return-void
.end method

.method public static final synthetic access$closeSystemWindows(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->closeSystemWindows(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$getDownPos$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Landroid/graphics/PointF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->downPos:Landroid/graphics/PointF;

    return-object p0
.end method

.method public static final synthetic access$getEnableGestureHomeVibration$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->enableGestureHomeVibration:Z

    return p0
.end method

.method public static final synthetic access$getExtraTouchSlop$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->extraTouchSlop:I

    return p0
.end method

.method public static final synthetic access$getFlingDown$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->flingDown:Z

    return p0
.end method

.method public static final synthetic access$getFlingUp$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->flingUp:Z

    return p0
.end method

.method public static final synthetic access$getInsensitiveRegion$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->insensitiveRegion:Landroid/graphics/RectF;

    return-object p0
.end method

.method public static final synthetic access$getLongPress$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->longPress:Z

    return p0
.end method

.method public static final synthetic access$getMotionEvent$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->motionEvent:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public static final synthetic access$getMultiTouched$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->multiTouched:Z

    return p0
.end method

.method public static final synthetic access$getQuickSwitchVelocity(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;FF)F
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->getQuickSwitchVelocity(FF)F

    move-result p0

    return p0
.end method

.method public static final synthetic access$getSingleTapUp$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->singleTapUp:Z

    return p0
.end method

.method public static final synthetic access$getSystemController(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Lcom/honeyspace/sdk/HoneySystemController;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getSystemDeferredDown$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->systemDeferredDown:Z

    return p0
.end method

.method public static final synthetic access$get_motionPaused$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->_motionPaused:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$isDeferredDown(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isDeferredDown()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$isDisableQuickSwitch$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isDisableQuickSwitch:Z

    return p0
.end method

.method public static final synthetic access$isInDeferredRegion(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isInDeferredRegion()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$isNotActivatedWhenOverlayWindowExist(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isNotActivatedWhenOverlayWindowExist()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$isQuickSwitchAction(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Landroid/view/MotionEvent;FF)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isQuickSwitchAction(Landroid/view/MotionEvent;FF)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$isStartTaskMoveAnimation$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isStartTaskMoveAnimation:Z

    return p0
.end method

.method public static final synthetic access$moveRecentsAnimation(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Landroid/view/MotionEvent;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->moveRecentsAnimation(Landroid/view/MotionEvent;)V

    return-void
.end method

.method public static final synthetic access$setFlingDown$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->flingDown:Z

    return-void
.end method

.method public static final synthetic access$setFlingUp$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->flingUp:Z

    return-void
.end method

.method public static final synthetic access$setLongPress$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->longPress:Z

    return-void
.end method

.method public static final synthetic access$setSingleTapUp$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->singleTapUp:Z

    return-void
.end method

.method public static final synthetic access$startTaskMoveAnimation(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Landroid/view/MotionEvent;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->startTaskMoveAnimation(Landroid/view/MotionEvent;I)V

    return-void
.end method

.method private final actionStartTaskMoveAnimation(Landroid/view/MotionEvent;I)V
    .locals 9

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object v0

    new-instance v8, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;

    iget-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->taskId()I

    move-result v2

    iget-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/entity/DeviceState;->getDisplaySize()Landroid/graphics/Point;

    move-result-object v3

    iget-object v5, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->downPos:Landroid/graphics/PointF;

    iget v6, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->actionDownRunningTaskId:I

    move-object v1, v8

    move-object v4, p1

    move v7, p2

    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;-><init>(ILandroid/graphics/Point;Landroid/view/MotionEvent;Landroid/graphics/PointF;II)V

    invoke-interface {v0, v8}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    return-void
.end method

.method private final activate()V
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getActivated()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setActivated(Z)V

    const-string v0, "recentapps"

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->closeSystemWindows(Ljava/lang/String;)V

    return-void
.end method

.method private final closeSystemWindows(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getSettledAction()Lcom/honeyspace/gesture/session/SettledListener;

    move-result-object p0

    new-instance v0, Lcom/honeyspace/gesture/entity/SettledEvent$CloseSystemWindowEvent;

    invoke-direct {v0, p1}, Lcom/honeyspace/gesture/entity/SettledEvent$CloseSystemWindowEvent;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Lcom/honeyspace/gesture/session/SettledListener;->onSettledEvent(Lcom/honeyspace/gesture/entity/SettledEvent;)V

    return-void
.end method

.method private final getQuickSwitchVelocity(FF)F
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    instance-of v0, p0, Lcom/honeyspace/gesture/region/RegionPosition$RIGHT;

    if-eqz v0, :cond_0

    const/high16 p0, -0x40800000    # -1.0f

    mul-float p1, p2, p0

    goto :goto_0

    :cond_0
    instance-of p0, p0, Lcom/honeyspace/gesture/region/RegionPosition$LEFT;

    if-eqz p0, :cond_1

    move p1, p2

    :cond_1
    :goto_0
    return p1
.end method

.method private final getSystemController()Lcom/honeyspace/sdk/HoneySystemController;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->context:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getHoneySystemController$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p0

    return-object p0
.end method

.method private final isDeferredDown()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isDeferredDown$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private final isFlingHorizontal(F)Z
    .locals 0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->flingThreshold:F

    cmpl-float p0, p1, p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isFlingUp(F)Z
    .locals 1

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->flingThreshold:F

    cmpl-float p0, p1, p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isInDeferredRegion()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isInDeferredRegion$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private final isNotActivatedWhenOverlayWindowExist()Z
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isStartTaskMoveAnimation:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getActivated()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isCreatedOverlayWindow:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isQuickSwitchAction(Landroid/view/MotionEvent;FF)Z
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->singleTapUp:Z

    const/4 v1, 0x0

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->flingUp:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->longPress:Z

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->multiTouched:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    instance-of v0, v0, Lcom/honeyspace/gesture/region/RegionPosition$BOTTOM;

    if-eqz v0, :cond_4

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    invoke-direct {p0, p3}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isFlingUp(F)Z

    move-result p3

    if-eqz p3, :cond_1

    return v1

    :cond_1
    invoke-direct {p0, p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isFlingHorizontal(F)Z

    move-result p2

    if-nez p2, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/entity/DeviceState;->getDisplaySize()Landroid/graphics/Point;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Point;->y:I

    int-to-float p0, p0

    const p2, 0x3f666666    # 0.9f

    mul-float/2addr p0, p2

    cmpl-float p0, p1, p0

    if-lez p0, :cond_3

    :cond_2
    const/4 v1, 0x1

    :cond_3
    return v1

    :cond_4
    invoke-direct {p0, p3}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isFlingHorizontal(F)Z

    move-result p0

    return p0

    :cond_5
    :goto_0
    return v1
.end method

.method private final moveRecentsAnimation(Landroid/view/MotionEvent;)V
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p0

    new-instance v0, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;

    invoke-direct {v0, p1}, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;-><init>(Landroid/view/MotionEvent;)V

    invoke-interface {p0, v0}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    return-void
.end method

.method private final startCollect()V
    .locals 6

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getInputConsumerScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$startCollect$1;-><init>(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final startTaskMoveAnimation(Landroid/view/MotionEvent;I)V
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isStartTaskMoveAnimation:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "startTaskMoveAnimation"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isStartTaskMoveAnimation:Z

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->actionStartTaskMoveAnimation(Landroid/view/MotionEvent;I)V

    return-void
.end method

.method public static synthetic startTaskMoveAnimation$default(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Landroid/view/MotionEvent;IILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->startTaskMoveAnimation(Landroid/view/MotionEvent;I)V

    return-void
.end method


# virtual methods
.method public finishTaskMoveAnimation()V
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isFinishTaskMoveAnimation:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isStartTaskMoveAnimation:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "finishTaskMoveAnimation"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isFinishTaskMoveAnimation:Z

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p0

    new-instance v0, Lcom/honeyspace/gesture/entity/ActionEvent$FinishTaskMoveAnimation;

    invoke-direct {v0}, Lcom/honeyspace/gesture/entity/ActionEvent$FinishTaskMoveAnimation;-><init>()V

    invoke-interface {p0, v0}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getDeviceState()Lcom/honeyspace/gesture/entity/DeviceState;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->deviceState:Lcom/honeyspace/gesture/entity/DeviceState;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->name:Ljava/lang/String;

    return-object p0
.end method

.method public final getScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public final getVibrator()Lcom/honeyspace/gesture/utils/Vibrator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    return-object p0
.end method

.method public onGestureMotionEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)V
    .locals 7

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getCancelByActivated()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getInputConsumerScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$onGestureMotionEvent$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$onGestureMotionEvent$1;-><init>(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public onMotionEvent(Landroid/view/MotionEvent;)V
    .locals 5

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const-string v0, "multi touched"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->multiTouched:Z

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->finishTaskMoveAnimation()V

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->downPos:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isDeferredDown()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->systemDeferredDown:Z

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getUseKeyInject()Z

    move-result v1

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->isInDeferredRegion()Z

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "deferred: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->startTaskMoveAnimation$default(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;Landroid/view/MotionEvent;IILjava/lang/Object;)V

    :goto_0
    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->startCollect()V

    :goto_1
    invoke-super {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->onMotionEvent(Landroid/view/MotionEvent;)V

    return-void
.end method

.method public final setVibrator(Lcom/honeyspace/gesture/utils/Vibrator;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    return-void
.end method
