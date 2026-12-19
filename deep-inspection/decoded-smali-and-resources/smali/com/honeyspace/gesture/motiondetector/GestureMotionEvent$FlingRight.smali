.class public final Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FlingRight"
.end annotation


# instance fields
.field private final event:Landroid/view/MotionEvent;

.field private final velocityX:F

.field private final velocityY:F


# direct methods
.method public constructor <init>(Landroid/view/MotionEvent;FF)V
    .locals 1

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->event:Landroid/view/MotionEvent;

    iput p2, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->velocityX:F

    iput p3, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->velocityY:F

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;Landroid/view/MotionEvent;FFILjava/lang/Object;)Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->event:Landroid/view/MotionEvent;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->velocityX:F

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget p3, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->velocityY:F

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->copy(Landroid/view/MotionEvent;FF)Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/view/MotionEvent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->event:Landroid/view/MotionEvent;

    return-object p0
.end method

.method public final component2()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->velocityX:F

    return p0
.end method

.method public final component3()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->velocityY:F

    return p0
.end method

.method public final copy(Landroid/view/MotionEvent;FF)Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;
    .locals 0

    const-string p0, "event"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;-><init>(Landroid/view/MotionEvent;FF)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;

    iget-object v1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->event:Landroid/view/MotionEvent;

    iget-object v3, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->event:Landroid/view/MotionEvent;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->velocityX:F

    iget v3, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->velocityX:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->velocityY:F

    iget p1, p1, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->velocityY:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getEvent()Landroid/view/MotionEvent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->event:Landroid/view/MotionEvent;

    return-object p0
.end method

.method public final getVelocityX()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->velocityX:F

    return p0
.end method

.method public final getVelocityY()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->velocityY:F

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->event:Landroid/view/MotionEvent;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->velocityX:F

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->velocityY:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->event:Landroid/view/MotionEvent;

    iget v1, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->velocityX:F

    iget p0, p0, Lcom/honeyspace/gesture/motiondetector/GestureMotionEvent$FlingRight;->velocityY:F

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "FlingRight(event="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", velocityX="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", velocityY="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
