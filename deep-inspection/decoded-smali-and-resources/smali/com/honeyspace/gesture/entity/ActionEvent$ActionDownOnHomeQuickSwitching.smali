.class public final Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;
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
    name = "ActionDownOnHomeQuickSwitching"
.end annotation


# instance fields
.field private final downPos:Landroid/graphics/PointF;

.field private final motionEvent:Landroid/view/MotionEvent;


# direct methods
.method public constructor <init>(Landroid/view/MotionEvent;Landroid/graphics/PointF;)V
    .locals 1

    const-string v0, "motionEvent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "downPos"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->motionEvent:Landroid/view/MotionEvent;

    iput-object p2, p0, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->downPos:Landroid/graphics/PointF;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;Landroid/view/MotionEvent;Landroid/graphics/PointF;ILjava/lang/Object;)Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->motionEvent:Landroid/view/MotionEvent;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->downPos:Landroid/graphics/PointF;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->copy(Landroid/view/MotionEvent;Landroid/graphics/PointF;)Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/view/MotionEvent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->motionEvent:Landroid/view/MotionEvent;

    return-object p0
.end method

.method public final component2()Landroid/graphics/PointF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->downPos:Landroid/graphics/PointF;

    return-object p0
.end method

.method public final copy(Landroid/view/MotionEvent;Landroid/graphics/PointF;)Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;
    .locals 0

    const-string p0, "motionEvent"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "downPos"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;-><init>(Landroid/view/MotionEvent;Landroid/graphics/PointF;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->motionEvent:Landroid/view/MotionEvent;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->motionEvent:Landroid/view/MotionEvent;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->downPos:Landroid/graphics/PointF;

    iget-object p1, p1, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->downPos:Landroid/graphics/PointF;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getDownPos()Landroid/graphics/PointF;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->downPos:Landroid/graphics/PointF;

    return-object p0
.end method

.method public final getMotionEvent()Landroid/view/MotionEvent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->motionEvent:Landroid/view/MotionEvent;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->motionEvent:Landroid/view/MotionEvent;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->downPos:Landroid/graphics/PointF;

    invoke-virtual {p0}, Landroid/graphics/PointF;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->motionEvent:Landroid/view/MotionEvent;

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$ActionDownOnHomeQuickSwitching;->downPos:Landroid/graphics/PointF;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ActionDownOnHomeQuickSwitching(motionEvent="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", downPos="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
