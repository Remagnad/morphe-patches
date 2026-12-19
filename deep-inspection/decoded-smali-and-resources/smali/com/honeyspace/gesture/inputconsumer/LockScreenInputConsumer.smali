.class public final Lcom/honeyspace/gesture/inputconsumer/LockScreenInputConsumer;
.super Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
.source "SourceFile"


# instance fields
.field private final displaySize:Landroid/graphics/Point;

.field private isFling:Z

.field private final maxOffsetY:I

.field private final name:Ljava/lang/String;

.field private final topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Landroid/graphics/Point;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "topTaskUseCase"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displaySize"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/LockScreenInputConsumer;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    iput-object p3, p0, Lcom/honeyspace/gesture/inputconsumer/LockScreenInputConsumer;->displaySize:Landroid/graphics/Point;

    const-string p2, "LockScreenInputConsumer"

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/LockScreenInputConsumer;->name:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0702d8

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/gesture/inputconsumer/LockScreenInputConsumer;->maxOffsetY:I

    return-void
.end method

.method private final updateLeashTask(Landroid/view/MotionEvent;)Lcom/honeyspace/sdk/source/entity/LeashTask;
    .locals 13

    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/LockScreenInputConsumer;->displaySize:Landroid/graphics/Point;

    iget v2, v1, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v2, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v2, p0, Lcom/honeyspace/gesture/inputconsumer/LockScreenInputConsumer;->displaySize:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    sub-float/2addr p1, v2

    iget p0, p0, Lcom/honeyspace/gesture/inputconsumer/LockScreenInputConsumer;->maxOffsetY:I

    int-to-float p0, p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    invoke-virtual {v1, v3, p0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    new-instance p0, Lcom/honeyspace/sdk/source/entity/LeashTask;

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v0, v7}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v11, 0x20

    const/4 v12, 0x0

    move-object v4, p0

    invoke-direct/range {v4 .. v12}, Lcom/honeyspace/sdk/source/entity/LeashTask;-><init>(Landroid/view/View;FLandroid/graphics/Rect;FFZILkotlin/jvm/internal/f;)V

    return-object p0
.end method


# virtual methods
.method public final getDisplaySize()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/LockScreenInputConsumer;->displaySize:Landroid/graphics/Point;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/LockScreenInputConsumer;->name:Ljava/lang/String;

    return-object p0
.end method

.method public onGestureMotionEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)V
    .locals 2

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDown;

    if-eqz v0, :cond_0

    const-string p1, "onGestureMotionEvent, StartOnLockScreen"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p1

    new-instance v0, Lcom/honeyspace/gesture/entity/ActionEvent$StartOnLockScreen;

    iget-object v1, p0, Lcom/honeyspace/gesture/inputconsumer/LockScreenInputConsumer;->topTaskUseCase:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    invoke-virtual {v1}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->taskId()I

    move-result v1

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/LockScreenInputConsumer;->displaySize:Landroid/graphics/Point;

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/gesture/entity/ActionEvent$StartOnLockScreen;-><init>(ILandroid/graphics/Point;)V

    invoke-interface {p1, v0}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    goto :goto_0

    :cond_0
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/gesture/entity/ActionEvent$MoveOnLockScreen;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;->getEvent()Landroid/view/MotionEvent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/LockScreenInputConsumer;->updateLeashTask(Landroid/view/MotionEvent;)Lcom/honeyspace/sdk/source/entity/LeashTask;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/honeyspace/gesture/entity/ActionEvent$MoveOnLockScreen;-><init>(Lcom/honeyspace/sdk/source/entity/LeashTask;)V

    invoke-interface {v0, v1}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    goto :goto_0

    :cond_1
    instance-of v0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;

    if-eqz v0, :cond_2

    const-string p1, "onGestureMotionEvent, FlingUp"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/LockScreenInputConsumer;->isFling:Z

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p1

    new-instance v0, Lcom/honeyspace/gesture/entity/ActionEvent$FinishOnLockScreen;

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/LockScreenInputConsumer;->isFling:Z

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/entity/ActionEvent$FinishOnLockScreen;-><init>(Z)V

    invoke-interface {p1, v0}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    goto :goto_0

    :cond_2
    instance-of p1, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;

    if-eqz p1, :cond_3

    iget-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/LockScreenInputConsumer;->isFling:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onGestureMotionEvent, ActionUp, isFling = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/honeyspace/gesture/inputconsumer/LockScreenInputConsumer;->isFling:Z

    if-nez p1, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getAction()Lcom/honeyspace/gesture/session/ActionListener;

    move-result-object p1

    new-instance v0, Lcom/honeyspace/gesture/entity/ActionEvent$FinishOnLockScreen;

    iget-boolean p0, p0, Lcom/honeyspace/gesture/inputconsumer/LockScreenInputConsumer;->isFling:Z

    invoke-direct {v0, p0}, Lcom/honeyspace/gesture/entity/ActionEvent$FinishOnLockScreen;-><init>(Z)V

    invoke-interface {p1, v0}, Lcom/honeyspace/gesture/session/ActionListener;->onActionEvent(Lcom/honeyspace/gesture/entity/ActionEvent;)V

    :cond_3
    :goto_0
    return-void
.end method
