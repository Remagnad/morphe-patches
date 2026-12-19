.class public final Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/gesture/motiondetector/MotionPauseListener;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;,
        Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;

.field public static final DEGREE_180:I = 0xb4

.field public static final MOTION_PAUSE_MIN_DEGREE:I = 0xf

.field public static final VELOCITY_UNIT:I = 0x3e8


# instance fields
.field private _flingThreshold:F

.field private displacement:Lmm/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmm/f;"
        }
    .end annotation
.end field

.field private final eventCallback:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private final gestureDetector:Landroid/view/GestureDetector;

.field private motionPauseDetector:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

.field private final motionPauseMinDisplacement:I

.field private final regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

.field private scrollState:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

.field private startX:F

.field private startY:F

.field private final tag:Ljava/lang/String;

.field private final taskbarSize:I

.field private final taskbarTouchSlop:I

.field private final touchSlop:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->Companion:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/gesture/region/RegionPosition;ILum/c;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/honeyspace/gesture/region/RegionPosition;",
            "I",
            "Lum/c;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "regionPosition"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "eventCallback"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    .line 2
    iput-object p2, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    .line 3
    iput p3, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->taskbarSize:I

    .line 4
    iput-object p4, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->eventCallback:Lum/c;

    const-string p4, "GestureMotionDetector"

    .line 5
    iput-object p4, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->tag:Ljava/lang/String;

    .line 6
    new-instance p4, Landroid/view/GestureDetector;

    invoke-direct {p4, p1, p0}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p4, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->gestureDetector:Landroid/view/GestureDetector;

    .line 7
    new-instance p4, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    const/4 v0, 0x0

    .line 8
    instance-of p2, p2, Lcom/honeyspace/gesture/region/RegionPosition$BOTTOM;

    .line 9
    invoke-direct {p4, p1, v0, p0, p2}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;-><init>(Landroid/content/Context;ZLcom/honeyspace/gesture/motiondetector/MotionPauseListener;Z)V

    iput-object p4, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->motionPauseDetector:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    .line 10
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->touchSlop:I

    if-nez p3, :cond_0

    .line 11
    sget-object p3, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->Companion:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;

    invoke-virtual {p3, p1, p2}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;->extraTouchSlop(Landroid/content/Context;I)I

    move-result p3

    .line 12
    :cond_0
    iput p3, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->taskbarTouchSlop:I

    .line 13
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f070406

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->motionPauseMinDisplacement:I

    .line 14
    sget-object p2, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->Companion:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;

    invoke-virtual {p2, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$Companion;->flingThreshold(Landroid/content/Context;)F

    move-result p1

    iput p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->_flingThreshold:F

    const/4 p1, 0x0

    .line 15
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    .line 16
    new-instance p3, Lmm/f;

    invoke-direct {p3, p2, p1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 17
    iput-object p3, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->displacement:Lmm/f;

    .line 18
    sget-object p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;->IDLE:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    iput-object p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->scrollState:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/gesture/region/RegionPosition;ILum/c;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/honeyspace/gesture/region/RegionPosition;",
            "I",
            "Lum/c;",
            "Z)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "regionPosition"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "eventCallback"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;-><init>(Landroid/content/Context;Lcom/honeyspace/gesture/region/RegionPosition;ILum/c;)V

    .line 20
    new-instance p3, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    .line 21
    instance-of p2, p2, Lcom/honeyspace/gesture/region/RegionPosition$BOTTOM;

    .line 22
    invoke-direct {p3, p1, p5, p0, p2}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;-><init>(Landroid/content/Context;ZLcom/honeyspace/gesture/motiondetector/MotionPauseListener;Z)V

    iput-object p3, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->motionPauseDetector:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    return-void
.end method

.method private final disallowPause()Z
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->displacement:Lmm/f;

    iget-object v0, v0, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->motionPauseMinDisplacement:I

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->displacement:Lmm/f;

    iget-object v0, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->displacement:Lmm/f;

    iget-object v1, v1, Lmm/f;->h:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->getAngle(FF)F

    move-result p0

    const/high16 v0, 0x41700000    # 15.0f

    cmpg-float p0, p0, v0

    if-gez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private final displacement(Landroid/view/MotionEvent;)Lmm/f;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/MotionEvent;",
            ")",
            "Lmm/f;"
        }
    .end annotation

    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    instance-of v1, v0, Lcom/honeyspace/gesture/region/RegionPosition$LEFT;

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    instance-of v0, v0, Lcom/honeyspace/gesture/region/RegionPosition$RIGHT;

    :goto_0
    if-eqz v0, :cond_1

    new-instance v0, Lmm/f;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v2, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->startY:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->startX:F

    sub-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance v0, Lmm/f;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget v2, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->startX:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->startY:F

    sub-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_1
    return-object v0
.end method

.method private final flingEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    instance-of v0, p0, Lcom/honeyspace/gesture/region/RegionPosition$LEFT;

    if-eqz v0, :cond_3

    instance-of p0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingLeft;

    if-eqz p0, :cond_0

    new-instance p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingDown;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingLeft;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingLeft;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingLeft;->getVelocityX()F

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingLeft;->getVelocityY()F

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingDown;-><init>(Landroid/view/MotionEvent;FF)V

    :goto_0
    move-object p1, p0

    goto/16 :goto_1

    :cond_0
    instance-of p0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;

    if-eqz p0, :cond_1

    new-instance p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->getVelocityX()F

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->getVelocityY()F

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;-><init>(Landroid/view/MotionEvent;FF)V

    goto :goto_0

    :cond_1
    instance-of p0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingDown;

    if-eqz p0, :cond_2

    new-instance p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingDown;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingDown;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingDown;->getVelocityX()F

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingDown;->getVelocityY()F

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;-><init>(Landroid/view/MotionEvent;FF)V

    goto :goto_0

    :cond_2
    instance-of p0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;

    if-eqz p0, :cond_7

    new-instance p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingLeft;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;->getVelocityX()F

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;->getVelocityY()F

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingLeft;-><init>(Landroid/view/MotionEvent;FF)V

    goto :goto_0

    :cond_3
    instance-of p0, p0, Lcom/honeyspace/gesture/region/RegionPosition$RIGHT;

    if-eqz p0, :cond_7

    instance-of p0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingLeft;

    if-eqz p0, :cond_4

    new-instance p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingLeft;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingLeft;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingLeft;->getVelocityX()F

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingLeft;->getVelocityY()F

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;-><init>(Landroid/view/MotionEvent;FF)V

    goto :goto_0

    :cond_4
    instance-of p0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;

    if-eqz p0, :cond_5

    new-instance p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingDown;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->getVelocityX()F

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->getVelocityY()F

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingDown;-><init>(Landroid/view/MotionEvent;FF)V

    goto :goto_0

    :cond_5
    instance-of p0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingDown;

    if-eqz p0, :cond_6

    new-instance p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingLeft;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingDown;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingDown;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingDown;->getVelocityX()F

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingDown;->getVelocityY()F

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingLeft;-><init>(Landroid/view/MotionEvent;FF)V

    goto/16 :goto_0

    :cond_6
    instance-of p0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;

    if-eqz p0, :cond_7

    new-instance p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;->getVelocityX()F

    move-result v1

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;->getVelocityY()F

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;-><init>(Landroid/view/MotionEvent;FF)V

    goto/16 :goto_0

    :cond_7
    :goto_1
    return-object p1
.end method

.method private final getAngle(FF)F
    .locals 2

    float-to-double v0, p2

    float-to-double p1, p1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p1

    double-to-float p1, p1

    float-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide p1

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->roundToSafeZero(D)D

    move-result-wide p0

    const/16 p2, 0xb4

    int-to-double v0, p2

    sub-double/2addr v0, p0

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method private final isHorizontalSwipe(F)Z
    .locals 4

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    instance-of p0, p0, Lcom/honeyspace/gesture/region/RegionPosition$BOTTOM;

    const/4 v0, 0x1

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    if-eqz p0, :cond_0

    float-to-double p0, p1

    cmpg-double v1, v1, p0

    if-gtz v1, :cond_1

    const-wide/high16 v1, 0x4034000000000000L    # 20.0

    cmpg-double p0, p0, v1

    if-gtz p0, :cond_1

    goto :goto_0

    :cond_0
    float-to-double p0, p1

    cmpg-double v1, v1, p0

    if-gtz v1, :cond_1

    const-wide v1, 0x4051800000000000L    # 70.0

    cmpg-double p0, p0, v1

    if-gtz p0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    return v0
.end method

.method private final roundToSafeZero(D)D
    .locals 2

    const/16 p0, 0xa

    int-to-double v0, p0

    mul-double/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->rint(D)D

    move-result-wide p0

    div-double/2addr p0, v0

    return-wide p0
.end method

.method private final scrollEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    instance-of v0, p0, Lcom/honeyspace/gesture/region/RegionPosition$LEFT;

    if-eqz v0, :cond_3

    instance-of p0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;

    if-eqz p0, :cond_0

    new-instance p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeDown;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;->getAngle()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeDown;-><init>(Landroid/view/MotionEvent;F)V

    :goto_0
    move-object p1, p0

    goto/16 :goto_1

    :cond_0
    instance-of p0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;

    if-eqz p0, :cond_1

    new-instance p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;->getAngle()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;-><init>(Landroid/view/MotionEvent;F)V

    goto :goto_0

    :cond_1
    instance-of p0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeDown;

    if-eqz p0, :cond_2

    new-instance p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeDown;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeDown;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeDown;->getAngle()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;-><init>(Landroid/view/MotionEvent;F)V

    goto :goto_0

    :cond_2
    instance-of p0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;

    if-eqz p0, :cond_7

    new-instance p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;->getAngle()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;-><init>(Landroid/view/MotionEvent;F)V

    goto :goto_0

    :cond_3
    instance-of p0, p0, Lcom/honeyspace/gesture/region/RegionPosition$RIGHT;

    if-eqz p0, :cond_7

    instance-of p0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;

    if-eqz p0, :cond_4

    new-instance p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;->getAngle()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;-><init>(Landroid/view/MotionEvent;F)V

    goto :goto_0

    :cond_4
    instance-of p0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;

    if-eqz p0, :cond_5

    new-instance p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeDown;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;->getAngle()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeDown;-><init>(Landroid/view/MotionEvent;F)V

    goto :goto_0

    :cond_5
    instance-of p0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeDown;

    if-eqz p0, :cond_6

    new-instance p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeDown;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeDown;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeDown;->getAngle()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;-><init>(Landroid/view/MotionEvent;F)V

    goto :goto_0

    :cond_6
    instance-of p0, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;

    if-eqz p0, :cond_7

    new-instance p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;

    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;->getEvent()Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;->getAngle()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;-><init>(Landroid/view/MotionEvent;F)V

    goto/16 :goto_0

    :cond_7
    :goto_1
    return-object p1
.end method


# virtual methods
.method public final getRegionPosition()Lcom/honeyspace/gesture/region/RegionPosition;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->regionPosition:Lcom/honeyspace/gesture/region/RegionPosition;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 1

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onDown"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;->IDLE:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    iput-object v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->scrollState:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->startX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->startY:F

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->eventCallback:Lum/c;

    new-instance v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDown;

    invoke-direct {v0, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDown;-><init>(Landroid/view/MotionEvent;)V

    invoke-interface {p0, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 5

    const-string v0, "event2"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    sub-float/2addr v0, v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    goto :goto_1

    :cond_1
    move p1, v1

    :goto_1
    sub-float/2addr v2, p1

    const/16 p1, 0x3e8

    int-to-float p1, p1

    div-float v3, p3, p1

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    iget v4, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->_flingThreshold:F

    cmpg-float v3, v3, v4

    if-gez v3, :cond_2

    div-float p1, p4, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v3, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->_flingThreshold:F

    cmpg-float p1, p1, v3

    if-gez p1, :cond_2

    const-string p1, "onFling, is not satisfied gesture fling threshold"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_2
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float p1, p1, v3

    if-lez p1, :cond_5

    cmpl-float p1, v0, v1

    if-gtz p1, :cond_4

    cmpl-float p1, p3, v1

    if-lez p1, :cond_3

    goto :goto_2

    :cond_3
    iget-object p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->eventCallback:Lum/c;

    new-instance v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingLeft;

    invoke-direct {v0, p2, p3, p4}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingLeft;-><init>(Landroid/view/MotionEvent;FF)V

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->flingEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;

    move-result-object p0

    invoke-interface {p1, p0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_4
    :goto_2
    iget-object p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->eventCallback:Lum/c;

    new-instance v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;

    invoke-direct {v0, p2, p3, p4}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;-><init>(Landroid/view/MotionEvent;FF)V

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->flingEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;

    move-result-object p0

    invoke-interface {p1, p0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_5
    cmpl-float p1, v2, v1

    if-gtz p1, :cond_7

    cmpl-float p1, p4, v1

    if-lez p1, :cond_6

    goto :goto_3

    :cond_6
    iget-object p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->eventCallback:Lum/c;

    new-instance v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;

    invoke-direct {v0, p2, p3, p4}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingUp;-><init>(Landroid/view/MotionEvent;FF)V

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->flingEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;

    move-result-object p0

    invoke-interface {p1, p0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_7
    :goto_3
    iget-object p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->eventCallback:Lum/c;

    new-instance v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingDown;

    invoke-direct {v0, p2, p3, p4}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingDown;-><init>(Landroid/view/MotionEvent;FF)V

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->flingEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;

    move-result-object p0

    invoke-interface {p1, p0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_4
    const/4 p0, 0x1

    return p0
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 1

    const-string v0, "e"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "onLongPress"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->eventCallback:Lum/c;

    new-instance p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$LongPress;

    invoke-direct {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$LongPress;-><init>()V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onMotionPauseChanged(Landroid/view/MotionEvent;Z)V
    .locals 2

    const-string v0, "ev"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1, p2}, Lcom/honeyspace/gesture/motiondetector/MotionPauseListener$DefaultImpls;->onMotionPauseChanged(Lcom/honeyspace/gesture/motiondetector/MotionPauseListener;Landroid/view/MotionEvent;Z)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onMotionPauseChanged, isPaused = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->eventCallback:Lum/c;

    new-instance v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$MotionPause;

    invoke-direct {v0, p1, p2}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$MotionPause;-><init>(Landroid/view/MotionEvent;Z)V

    invoke-interface {p0, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onMotionPauseDetected()V
    .locals 1

    const-string v0, "onMotionPauseDetected"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 4

    const-string p1, "event2"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->displacement(Landroid/view/MotionEvent;)Lmm/f;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->displacement:Lmm/f;

    iget-object p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->scrollState:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    sget-object p3, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;->IDLE:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    const/4 p4, 0x0

    if-eq p1, p3, :cond_0

    const-string p1, "onScroll, ACTION_DRAG"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->eventCallback:Lum/c;

    new-instance p3, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;

    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->displacement:Lmm/f;

    iget-object v0, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->displacement:Lmm/f;

    iget-object p0, p0, Lmm/f;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    invoke-direct {p3, p2, v0, p0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDrag;-><init>(Landroid/view/MotionEvent;FF)V

    invoke-interface {p1, p3}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return p4

    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget p3, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->startX:F

    sub-float/2addr p1, p3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p3

    iget v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->startY:F

    sub-float/2addr p3, v0

    invoke-direct {p0, p1, p3}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->getAngle(FF)F

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onScroll, angle = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->isHorizontalSwipe(F)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p3

    iget v1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->touchSlop:I

    int-to-float v1, v1

    cmpl-float p3, p3, v1

    if-lez p3, :cond_5

    cmpl-float p1, p1, v3

    if-lez p1, :cond_1

    iget-object p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->eventCallback:Lum/c;

    new-instance p3, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;

    invoke-direct {p3, p2, v0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeRight;-><init>(Landroid/view/MotionEvent;F)V

    invoke-direct {p0, p3}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->scrollEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;

    move-result-object p2

    invoke-interface {p1, p2}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->eventCallback:Lum/c;

    new-instance p3, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;

    invoke-direct {p3, p2, v0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeLeft;-><init>(Landroid/view/MotionEvent;F)V

    invoke-direct {p0, p3}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->scrollEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;

    move-result-object p2

    invoke-interface {p1, p2}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    sget-object p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;->DRAGGING:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    iput-object p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->scrollState:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    return v2

    :cond_2
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->taskbarTouchSlop:I

    int-to-float v1, v1

    cmpl-float p1, p1, v1

    if-lez p1, :cond_4

    cmpl-float p1, p3, v3

    if-lez p1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->eventCallback:Lum/c;

    new-instance p3, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeDown;

    invoke-direct {p3, p2, v0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeDown;-><init>(Landroid/view/MotionEvent;F)V

    invoke-direct {p0, p3}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->scrollEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;

    move-result-object p2

    invoke-interface {p1, p2}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_3
    iget-object p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->eventCallback:Lum/c;

    new-instance p3, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;

    invoke-direct {p3, p2, v0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SwipeUp;-><init>(Landroid/view/MotionEvent;F)V

    invoke-direct {p0, p3}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->scrollEvent(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;)Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;

    move-result-object p2

    invoke-interface {p1, p2}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    sget-object p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;->DRAGGING:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    iput-object p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->scrollState:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    return v2

    :cond_4
    iget-object p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->eventCallback:Lum/c;

    new-instance p3, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDragInTaskbar;

    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->displacement:Lmm/f;

    iget-object v0, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->displacement:Lmm/f;

    iget-object p0, p0, Lmm/f;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    invoke-direct {p3, p2, v0, p0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionDragInTaskbar;-><init>(Landroid/view/MotionEvent;FF)V

    invoke-interface {p1, p3}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    return p4
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 1

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "onSingleTapUp"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->eventCallback:Lum/c;

    new-instance p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SingleTapUp;

    invoke-direct {p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$SingleTapUp;-><init>()V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)V
    .locals 4

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "onTouchEvent, ACTION_CANCEL"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;->SETTLING:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    iput-object v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->scrollState:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->motionPauseDetector:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->clear()V

    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->eventCallback:Lum/c;

    new-instance v1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionCancel;

    invoke-direct {v1, p1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionCancel;-><init>(Landroid/view/MotionEvent;)V

    invoke-interface {v0, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    const-string v0, "onTouchEvent, ACTION_UP"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;->SETTLING:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    iput-object v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->scrollState:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->motionPauseDetector:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->getXVelocity(I)F

    move-result v0

    iget-object v2, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->motionPauseDetector:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    invoke-virtual {v2, v1}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->getYVelocity(I)F

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->motionPauseDetector:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    invoke-virtual {v2}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->clear()V

    iget-object v2, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->eventCallback:Lum/c;

    new-instance v3, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;

    invoke-direct {v3, p1, v0, v1}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$ActionUp;-><init>(Landroid/view/MotionEvent;FF)V

    invoke-interface {v2, v3}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->scrollState:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    sget-object v1, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;->DRAGGING:Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector$ScrollState;

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->motionPauseDetector:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    invoke-direct {p0}, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->disallowPause()Z

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->setDisallowPause(Landroid/view/MotionEvent;Z)V

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionDetector;->motionPauseDetector:Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/motiondetector/MotionPauseDetector;->addPosition(Landroid/view/MotionEvent;)V

    :cond_2
    return-void
.end method
