.class public final Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;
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
    name = "StartTaskMoveAnimation"
.end annotation


# instance fields
.field private final actionDownRunningTaskId:I

.field private final displaySize:Landroid/graphics/Point;

.field private final downPos:Landroid/graphics/PointF;

.field private final extraTouchSlop:I

.field private final motionEvent:Landroid/view/MotionEvent;

.field private final taskId:I


# direct methods
.method public constructor <init>(ILandroid/graphics/Point;Landroid/view/MotionEvent;Landroid/graphics/PointF;II)V
    .locals 1

    const-string v0, "displaySize"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "motionEvent"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "downPos"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->taskId:I

    .line 3
    iput-object p2, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->displaySize:Landroid/graphics/Point;

    .line 4
    iput-object p3, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    .line 5
    iput-object p4, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->downPos:Landroid/graphics/PointF;

    .line 6
    iput p5, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->actionDownRunningTaskId:I

    .line 7
    iput p6, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->extraTouchSlop:I

    return-void
.end method

.method public synthetic constructor <init>(ILandroid/graphics/Point;Landroid/view/MotionEvent;Landroid/graphics/PointF;IIILkotlin/jvm/internal/f;)V
    .locals 7

    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_0

    const/4 p6, 0x0

    :cond_0
    move v6, p6

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    .line 8
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;-><init>(ILandroid/graphics/Point;Landroid/view/MotionEvent;Landroid/graphics/PointF;II)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;ILandroid/graphics/Point;Landroid/view/MotionEvent;Landroid/graphics/PointF;IIILjava/lang/Object;)Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget p1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->taskId:I

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->displaySize:Landroid/graphics/Point;

    :cond_1
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->downPos:Landroid/graphics/PointF;

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->actionDownRunningTaskId:I

    :cond_4
    move v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget p6, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->extraTouchSlop:I

    :cond_5
    move v3, p6

    move-object p2, p0

    move p3, p1

    move-object p4, p8

    move-object p5, v0

    move-object p6, v1

    move p7, v2

    move p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->copy(ILandroid/graphics/Point;Landroid/view/MotionEvent;Landroid/graphics/PointF;II)Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->taskId:I

    return p0
.end method

.method public final component2()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->displaySize:Landroid/graphics/Point;

    return-object p0
.end method

.method public final component3()Landroid/view/MotionEvent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    return-object p0
.end method

.method public final component4()Landroid/graphics/PointF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->downPos:Landroid/graphics/PointF;

    return-object p0
.end method

.method public final component5()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->actionDownRunningTaskId:I

    return p0
.end method

.method public final component6()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->extraTouchSlop:I

    return p0
.end method

.method public final copy(ILandroid/graphics/Point;Landroid/view/MotionEvent;Landroid/graphics/PointF;II)Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;
    .locals 7

    const-string p0, "displaySize"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "motionEvent"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "downPos"

    invoke-static {p4, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;-><init>(ILandroid/graphics/Point;Landroid/view/MotionEvent;Landroid/graphics/PointF;II)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;

    iget v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->taskId:I

    iget v3, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->taskId:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->displaySize:Landroid/graphics/Point;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->displaySize:Landroid/graphics/Point;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->downPos:Landroid/graphics/PointF;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->downPos:Landroid/graphics/PointF;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->actionDownRunningTaskId:I

    iget v3, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->actionDownRunningTaskId:I

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->extraTouchSlop:I

    iget p1, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->extraTouchSlop:I

    if-eq p0, p1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getActionDownRunningTaskId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->actionDownRunningTaskId:I

    return p0
.end method

.method public final getDisplaySize()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->displaySize:Landroid/graphics/Point;

    return-object p0
.end method

.method public final getDownPos()Landroid/graphics/PointF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->downPos:Landroid/graphics/PointF;

    return-object p0
.end method

.method public final getExtraTouchSlop()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->extraTouchSlop:I

    return p0
.end method

.method public final getMotionEvent()Landroid/view/MotionEvent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    return-object p0
.end method

.method public final getTaskId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->taskId:I

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->taskId:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->displaySize:Landroid/graphics/Point;

    invoke-virtual {v1}, Landroid/graphics/Point;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->downPos:Landroid/graphics/PointF;

    invoke-virtual {v1}, Landroid/graphics/PointF;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget v0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->actionDownRunningTaskId:I

    const/16 v2, 0x1f

    invoke-static {v0, v1, v2}, Li4/e;->e(III)I

    move-result v0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->extraTouchSlop:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget v0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->taskId:I

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->displaySize:Landroid/graphics/Point;

    iget-object v2, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    iget-object v3, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->downPos:Landroid/graphics/PointF;

    iget v4, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->actionDownRunningTaskId:I

    iget p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartTaskMoveAnimation;->extraTouchSlop:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "StartTaskMoveAnimation(taskId="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", displaySize="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", motionEvent="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", downPos="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", actionDownRunningTaskId="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", extraTouchSlop="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
