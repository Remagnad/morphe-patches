.class public final Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;
.super Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/gesture/motiondetector/MotionPauseListener;


# instance fields
.field private final downPos:Landroid/graphics/PointF;

.field private final motionPauseDetector:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

.field private final motionPauseMinDisplacement:I

.field private final name:Ljava/lang/String;

.field private final regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/gesture/region/RegionPosition;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "regionPosition"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    const-string v0, "ScreenPinnedInputConsumer"

    iput-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;->name:Ljava/lang/String;

    new-instance v0, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    const/4 v1, 0x1

    instance-of p2, p2, Lcom/honeyspace/gesture/region/RegionPosition$BOTTOM;

    invoke-direct {v0, p1, v1, p0, p2}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;-><init>(Landroid/content/Context;ZLcom/honeyspace/gesture/motiondetector/MotionPauseListener;Z)V

    iput-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;->motionPauseDetector:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f070406

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;->motionPauseMinDisplacement:I

    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;->downPos:Landroid/graphics/PointF;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;->name:Ljava/lang/String;

    return-object p0
.end method

.method public final getRegionPosition()Lcom/honeyspace/gesture/region/RegionPosition;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    return-object p0
.end method

.method public onMotionEvent(Landroid/view/MotionEvent;)V
    .locals 5

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;->motionPauseDetector:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    iget-object v2, p0, Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    instance-of v2, v2, Lcom/honeyspace/gesture/region/RegionPosition$BOTTOM;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;->downPos:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    sub-float/2addr v2, v4

    iget v4, p0, Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;->motionPauseMinDisplacement:I

    int-to-float v4, v4

    cmpg-float v2, v2, v4

    if-gez v2, :cond_2

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;->downPos:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    sub-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v4, p0, Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;->motionPauseMinDisplacement:I

    int-to-float v4, v4

    cmpg-float v2, v2, v4

    if-gez v2, :cond_2

    goto :goto_0

    :cond_2
    move v1, v3

    :goto_0
    invoke-virtual {v0, p1, v1}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->setDisallowPause(Landroid/view/MotionEvent;Z)V

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;->motionPauseDetector:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    invoke-virtual {v0, p1}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->addPosition(Landroid/view/MotionEvent;)V

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;->motionPauseDetector:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->clear()V

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/ScreenPinnedInputConsumer;->downPos:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    :goto_1
    invoke-super {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->onMotionEvent(Landroid/view/MotionEvent;)V

    return-void
.end method

.method public onMotionPauseChanged(Landroid/view/MotionEvent;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/gesture/motiondetector/MotionPauseListener$DefaultImpls;->onMotionPauseChanged(Lcom/honeyspace/gesture/motiondetector/MotionPauseListener;Landroid/view/MotionEvent;Z)V

    return-void
.end method

.method public onMotionPauseDetected()V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->setActivated(Z)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getSettledAction()Lcom/honeyspace/gesture/session/SettledListener;

    move-result-object p0

    new-instance v0, Lcom/honeyspace/gesture/entity/SettledEvent$StopScreenPinningEvent;

    invoke-direct {v0}, Lcom/honeyspace/gesture/entity/SettledEvent$StopScreenPinningEvent;-><init>()V

    invoke-interface {p0, v0}, Lcom/honeyspace/gesture/session/SettledListener;->onSettledEvent(Lcom/honeyspace/gesture/entity/SettledEvent;)V

    return-void
.end method
