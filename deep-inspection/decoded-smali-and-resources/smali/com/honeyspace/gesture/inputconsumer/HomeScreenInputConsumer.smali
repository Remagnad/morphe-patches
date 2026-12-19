.class public final Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;
.super Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer$Companion;

.field private static final QUICK_SWITCH_DISPLAY_SCALE_THRESHOLD:F = 0.9f


# instance fields
.field private final context:Landroid/content/Context;

.field private final displaySize:Landroid/graphics/Point;

.field private final downPos:Landroid/graphics/PointF;

.field private dragMotionPaused:Z

.field private final enableGestureHomeVibration:Z

.field private final flingThreshold:F

.field private final homeTaskId:I

.field private final isAlreadyStartedQuickSwitch:Z

.field private final isDisableQuickSwitch:Z

.field private final isRTL:Z

.field private final isSpayRegion:Z

.field private motionPaused:Z

.field private final name:Ljava/lang/String;

.field private final possibleHomeQuickSwitch:Z

.field private final regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

.field private startHomeQuickSwitch:Z

.field private final vibrator:Lcom/honeyspace/gesture/utils/Vibrator;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->Companion:Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/graphics/Point;ZIZZLcom/honeyspace/gesture/region/RegionPosition;Lcom/honeyspace/gesture/utils/Vibrator;ZZ)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displaySize"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "regionPosition"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "vibrator"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->context:Landroid/content/Context;

    .line 4
    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->displaySize:Landroid/graphics/Point;

    .line 5
    iput-boolean p3, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->isDisableQuickSwitch:Z

    .line 6
    iput p4, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->homeTaskId:I

    .line 7
    iput-boolean p5, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->isSpayRegion:Z

    .line 8
    iput-boolean p6, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->possibleHomeQuickSwitch:Z

    .line 9
    iput-object p7, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    .line 10
    iput-object p8, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    .line 11
    iput-boolean p9, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->enableGestureHomeVibration:Z

    .line 12
    iput-boolean p10, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->isAlreadyStartedQuickSwitch:Z

    const-string p2, "HomeScreenInputConsumer"

    .line 13
    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->name:Ljava/lang/String;

    .line 14
    iput-boolean p10, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->startHomeQuickSwitch:Z

    .line 15
    new-instance p2, Landroid/graphics/PointF;

    invoke-direct {p2}, Landroid/graphics/PointF;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->downPos:Landroid/graphics/PointF;

    .line 16
    sget-object p2, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->Companion:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;

    invoke-virtual {p2, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;->flingThreshold(Landroid/content/Context;)F

    move-result p2

    iput p2, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->flingThreshold:F

    .line 17
    invoke-static {p1}, Landroid/support/v4/media/e;->i(Landroid/content/Context;)I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 18
    :goto_0
    iput-boolean p2, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->isRTL:Z

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/graphics/Point;ZIZZLcom/honeyspace/gesture/region/RegionPosition;Lcom/honeyspace/gesture/utils/Vibrator;ZZILkotlin/jvm/internal/f;)V
    .locals 12

    move/from16 v0, p11

    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    move v11, v0

    goto :goto_0

    :cond_0
    move/from16 v11, p10

    :goto_0
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    .line 1
    invoke-direct/range {v1 .. v11}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;-><init>(Landroid/content/Context;Landroid/graphics/Point;ZIZZLcom/honeyspace/gesture/region/RegionPosition;Lcom/honeyspace/gesture/utils/Vibrator;ZZ)V

    return-void
.end method

.method private final getDistanceFromDownPosX(F)F
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->isRTL:Z

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->downPos:Landroid/graphics/PointF;

    iget p0, p0, Landroid/graphics/PointF;->x:F

    if-eqz v0, :cond_0

    sub-float/2addr p0, p1

    goto :goto_0

    :cond_0
    sub-float p0, p1, p0

    :goto_0
    return p0
.end method

.method private final getMaxVelocity(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;)F
    .locals 2

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getVelocityX()F

    move-result p0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getVelocityY()F

    move-result p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    move p0, p1

    :goto_0
    return p0
.end method

.method private final getSystemController()Lcom/honeyspace/sdk/HoneySystemController;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->context:Landroid/content/Context;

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

.method private final isDisappearAction(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;)Z
    .locals 3

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->getDistanceFromDownPosX(F)F

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->displaySize:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    int-to-float v1, v1

    const/high16 v2, 0x40800000    # 4.0f

    div-float/2addr v1, v2

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->getMaxVelocity(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;)F

    move-result p1

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->isFlingLeftOrUp(F)Z

    move-result p0

    return p0
.end method

.method private final isFlingLeftOrUp(F)Z
    .locals 1

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->flingThreshold:F

    cmpl-float p0, p1, p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isFlingRightOrDown(F)Z
    .locals 1

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->flingThreshold:F

    cmpl-float p0, p1, p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isFlingUp(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;)Z
    .locals 2

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getVelocityX()F

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getVelocityY()F

    move-result p1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->flingThreshold:F

    cmpl-float p0, p1, p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isFollowingActionDown(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)Z
    .locals 0

    instance-of p1, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDown;

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->isAlreadyStartedQuickSwitch:Z

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->isDisableQuickSwitch:Z

    if-nez p1, :cond_0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->possibleHomeQuickSwitch:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isQuickSwitchAction(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;)Z
    .locals 3

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->getMaxVelocity(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;)F

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    instance-of v2, v1, Lcom/honeyspace/gesture/region/RegionPosition$LEFT;

    if-eqz v2, :cond_0

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->isFlingRightOrDown(F)Z

    move-result p0

    return p0

    :cond_0
    instance-of v1, v1, Lcom/honeyspace/gesture/region/RegionPosition$RIGHT;

    if-eqz v1, :cond_1

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->isFlingLeftOrUp(F)Z

    move-result p0

    return p0

    :cond_1
    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->isFlingUp(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    return v2

    :cond_2
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->flingThreshold:F

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->displaySize:Landroid/graphics/Point;

    iget p0, p0, Landroid/graphics/Point;->y:I

    int-to-float p0, p0

    const v0, 0x3f666666    # 0.9f

    mul-float/2addr p0, v0

    cmpl-float p0, p1, p0

    if-lez p0, :cond_4

    :cond_3
    const/4 v2, 0x1

    :cond_4
    return v2
.end method

.method private final onHomeQuickSwitchGestureMotionEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)V
    .locals 4

    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionCancel;

    if-eqz v0, :cond_0

    const-string p1, "ActionCancel received. Will Disappear TaskListView."

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p1

    new-instance v0, Lcom/honeyspace/gesture/entity/ActionEvent$DisappearHomeQuickSwitch;

    invoke-direct {v0}, Lcom/honeyspace/gesture/entity/ActionEvent$DisappearHomeQuickSwitch;-><init>()V

    invoke-interface {p1, v0}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p0

    new-instance p1, Lcom/honeyspace/gesture/entity/ActionEvent$FinishTaskMoveAnimation;

    invoke-direct {p1}, Lcom/honeyspace/gesture/entity/ActionEvent$FinishTaskMoveAnimation;-><init>()V

    invoke-interface {p0, p1}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    goto/16 :goto_1

    :cond_0
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$MotionPause;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iput-boolean v1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->dragMotionPaused:Z

    goto/16 :goto_1

    :cond_1
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p0

    new-instance v0, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;-><init>(Landroid/view/MotionEvent;)V

    invoke-interface {p0, v0}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    goto/16 :goto_1

    :cond_2
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;

    if-eqz v0, :cond_6

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->isQuickSwitchAction(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "Request Home QuickSwitch LaunchTask."

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p0

    new-instance v0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getVelocityX()F

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    const/4 v2, 0x0

    invoke-direct {v0, v1, p1, v2}, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;-><init>(FLandroid/view/MotionEvent;Z)V

    invoke-interface {p0, v0}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    return-void

    :cond_3
    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->isDisappearAction(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p1

    new-instance v0, Lcom/honeyspace/gesture/entity/ActionEvent$DisappearHomeQuickSwitch;

    invoke-direct {v0}, Lcom/honeyspace/gesture/entity/ActionEvent$DisappearHomeQuickSwitch;-><init>()V

    invoke-interface {p1, v0}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    const-string p1, "Should cancel Recents entering."

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    iget-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->dragMotionPaused:Z

    if-eqz p1, :cond_5

    const-string p1, "Home Quick switch will go to Recents"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p1

    new-instance v0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;

    iget v2, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->homeTaskId:I

    iget-object v3, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->displaySize:Landroid/graphics/Point;

    invoke-direct {v0, v2, v3}, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;-><init>(ILandroid/graphics/Point;)V

    invoke-interface {p1, v0}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p1

    new-instance v0, Lcom/honeyspace/gesture/entity/ActionEvent$RequestTaskViewPosition;

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/entity/ActionEvent$RequestTaskViewPosition;-><init>(Z)V

    invoke-interface {p1, v0}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    goto :goto_0

    :cond_5
    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p1

    new-instance v0, Lcom/honeyspace/gesture/entity/ActionEvent$DisappearHomeQuickSwitch;

    invoke-direct {v0}, Lcom/honeyspace/gesture/entity/ActionEvent$DisappearHomeQuickSwitch;-><init>()V

    invoke-interface {p1, v0}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    const-string p1, "Disappear TaskList With animation when Home quick switch."

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p0

    new-instance p1, Lcom/honeyspace/gesture/entity/ActionEvent$FinishTaskMoveAnimation;

    invoke-direct {p1}, Lcom/honeyspace/gesture/entity/ActionEvent$FinishTaskMoveAnimation;-><init>()V

    invoke-interface {p0, p1}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    :cond_6
    :goto_1
    return-void
.end method

.method private final startQuickSwitch(Landroid/view/MotionEvent;)V
    .locals 4

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->possibleHomeQuickSwitch:Z

    if-nez v0, :cond_0

    const-string p1, "possibleHomeQuickSwitch false"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->isDisableQuickSwitch:Z

    if-eqz v0, :cond_1

    const-string p1, "isDisableQuickSwitch false"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setActivated(Z)V

    iput-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->startHomeQuickSwitch:Z

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;

    iget-object v2, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->displaySize:Landroid/graphics/Point;

    iget-object v3, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->downPos:Landroid/graphics/PointF;

    invoke-direct {v1, v2, p1, v3}, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;-><init>(Landroid/graphics/Point;Landroid/view/MotionEvent;Landroid/graphics/PointF;)V

    invoke-interface {v0, v1}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p0

    new-instance v0, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1}, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;-><init>(ZLandroid/view/MotionEvent;)V

    invoke-interface {p0, v0}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    return-void
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getDisplaySize()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->displaySize:Landroid/graphics/Point;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->name:Ljava/lang/String;

    return-object p0
.end method

.method public onGestureMotionEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)V
    .locals 4

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->isFollowingActionDown(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDown;

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->downPos:Landroid/graphics/PointF;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDown;->getEvent()Landroid/view/MotionEvent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDown;->getEvent()Landroid/view/MotionEvent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/PointF;->set(FF)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object v0

    new-instance v2, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDown;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    iget-object v3, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->downPos:Landroid/graphics/PointF;

    invoke-direct {v2, p1, v3}, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;-><init>(Landroid/view/MotionEvent;Landroid/graphics/PointF;)V

    invoke-interface {v0, v2}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    invoke-virtual {p0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setActivated(Z)V

    iput-boolean v1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->startHomeQuickSwitch:Z

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->startHomeQuickSwitch:Z

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->onHomeQuickSwitchGestureMotionEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)V

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getCancelByActivated()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p1, "onGestureMotionEvent return by activated"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_2
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDown;

    if-eqz v0, :cond_3

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->downPos:Landroid/graphics/PointF;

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

    goto/16 :goto_0

    :cond_3
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;

    const/4 v2, 0x0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getActivated()Z

    move-result p1

    if-eqz p1, :cond_c

    iget-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->motionPaused:Z

    if-nez p1, :cond_c

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneySystemController;->setCancelAnimationDelegate()V

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->getSystemController()Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->APP_LAUNCH:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    invoke-interface {p1, v0}, Lcom/honeyspace/sdk/HoneySystemController;->isRunning(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->enableGestureHomeVibration:Z

    if-eqz p1, :cond_5

    :cond_4
    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    sget-object v0, Lcom/honeyspace/gesture/utils/Vibrator;->Companion:Lcom/honeyspace/gesture/utils/Vibrator$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/utils/Vibrator$Companion;->getVIBRATION_COMMON_V()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/gesture/utils/Vibrator;->vibrate(I)V

    :cond_5
    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getSettledAction()Lcom/honeyspace/gesture/session/SettledListener;

    move-result-object p0

    new-instance p1, Lcom/honeyspace/gesture/entity/SettledEvent$KeyPressEvent;

    const/4 v0, 0x3

    invoke-direct {p1, v0, v2}, Lcom/honeyspace/gesture/entity/SettledEvent$KeyPressEvent;-><init>(II)V

    invoke-interface {p0, p1}, Lcom/honeyspace/gesture/session/SettledListener;->onSettledEvent(Lcom/honeyspace/gesture/entity/SettledEvent;)V

    goto :goto_0

    :cond_6
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$MotionPause;

    if-eqz v0, :cond_7

    iput-boolean v1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->motionPaused:Z

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->vibrator:Lcom/honeyspace/gesture/utils/Vibrator;

    sget-object v0, Lcom/honeyspace/gesture/utils/Vibrator;->Companion:Lcom/honeyspace/gesture/utils/Vibrator$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/utils/Vibrator$Companion;->getVIBRATION_COMMON_W()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/gesture/utils/Vibrator;->vibrate(I)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getSettledAction()Lcom/honeyspace/gesture/session/SettledListener;

    move-result-object p0

    new-instance p1, Lcom/honeyspace/gesture/entity/SettledEvent$KeyPressEvent;

    const/16 v0, 0xbb

    invoke-direct {p1, v0, v2}, Lcom/honeyspace/gesture/entity/SettledEvent$KeyPressEvent;-><init>(II)V

    invoke-interface {p0, p1}, Lcom/honeyspace/gesture/session/SettledListener;->onSettledEvent(Lcom/honeyspace/gesture/entity/SettledEvent;)V

    goto :goto_0

    :cond_7
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;

    if-eqz v0, :cond_8

    iget-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->isSpayRegion:Z

    if-nez p1, :cond_c

    invoke-virtual {p0, v1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setActivated(Z)V

    goto :goto_0

    :cond_8
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->isRTL:Z

    if-eqz v0, :cond_9

    return-void

    :cond_9
    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->startQuickSwitch(Landroid/view/MotionEvent;)V

    goto :goto_0

    :cond_a
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->isRTL:Z

    if-nez v0, :cond_b

    return-void

    :cond_b
    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/HomeScreenInputConsumer;->startQuickSwitch(Landroid/view/MotionEvent;)V

    :cond_c
    :goto_0
    return-void
.end method
