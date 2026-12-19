.class public final Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/gesture/entity/ActionEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/entity/ActionEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "StartHomeTaskMoveAnimation"
.end annotation


# instance fields
.field private final displaySize:Landroid/graphics/Point;

.field private final downPos:Landroid/graphics/PointF;

.field private final motionEvent:Landroid/view/MotionEvent;


# direct methods
.method public constructor <init>(Landroid/graphics/Point;Landroid/view/MotionEvent;Landroid/graphics/PointF;)V
    .locals 1

    const-string v0, "displaySize"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "motionEvent"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "downPos"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->displaySize:Landroid/graphics/Point;

    iput-object p2, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    iput-object p3, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->downPos:Landroid/graphics/PointF;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;Landroid/graphics/Point;Landroid/view/MotionEvent;Landroid/graphics/PointF;ILjava/lang/Object;)Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->displaySize:Landroid/graphics/Point;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->downPos:Landroid/graphics/PointF;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->copy(Landroid/graphics/Point;Landroid/view/MotionEvent;Landroid/graphics/PointF;)Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->displaySize:Landroid/graphics/Point;

    return-object p0
.end method

.method public final component2()Landroid/view/MotionEvent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    return-object p0
.end method

.method public final component3()Landroid/graphics/PointF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->downPos:Landroid/graphics/PointF;

    return-object p0
.end method

.method public final copy(Landroid/graphics/Point;Landroid/view/MotionEvent;Landroid/graphics/PointF;)Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;
    .locals 0

    const-string p0, "displaySize"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "motionEvent"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "downPos"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;-><init>(Landroid/graphics/Point;Landroid/view/MotionEvent;Landroid/graphics/PointF;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->displaySize:Landroid/graphics/Point;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->displaySize:Landroid/graphics/Point;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->downPos:Landroid/graphics/PointF;

    iget-object p1, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->downPos:Landroid/graphics/PointF;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getDisplaySize()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->displaySize:Landroid/graphics/Point;

    return-object p0
.end method

.method public final getDownPos()Landroid/graphics/PointF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->downPos:Landroid/graphics/PointF;

    return-object p0
.end method

.method public final getMotionEvent()Landroid/view/MotionEvent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->displaySize:Landroid/graphics/Point;

    invoke-virtual {v0}, Landroid/graphics/Point;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->downPos:Landroid/graphics/PointF;

    invoke-virtual {p0}, Landroid/graphics/PointF;->hashCode()I

    move-result p0

    add-int/2addr p0, v1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->displaySize:Landroid/graphics/Point;

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeTaskMoveAnimation;->downPos:Landroid/graphics/PointF;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "StartHomeTaskMoveAnimation(displaySize="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", motionEvent="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", downPos="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
