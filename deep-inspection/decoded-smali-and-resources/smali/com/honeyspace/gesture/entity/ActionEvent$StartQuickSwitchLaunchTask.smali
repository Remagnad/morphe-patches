.class public final Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;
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
    name = "StartQuickSwitchLaunchTask"
.end annotation


# instance fields
.field private final motionEvent:Landroid/view/MotionEvent;

.field private final moveLeash:Z

.field private final velocity:F


# direct methods
.method public constructor <init>(FLandroid/view/MotionEvent;Z)V
    .locals 1

    const-string v0, "motionEvent"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->velocity:F

    .line 3
    iput-object p2, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->motionEvent:Landroid/view/MotionEvent;

    .line 4
    iput-boolean p3, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->moveLeash:Z

    return-void
.end method

.method public synthetic constructor <init>(FLandroid/view/MotionEvent;ZILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x1

    .line 5
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;-><init>(FLandroid/view/MotionEvent;Z)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;FLandroid/view/MotionEvent;ZILjava/lang/Object;)Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget p1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->velocity:F

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->motionEvent:Landroid/view/MotionEvent;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-boolean p3, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->moveLeash:Z

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->copy(FLandroid/view/MotionEvent;Z)Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->velocity:F

    return p0
.end method

.method public final component2()Landroid/view/MotionEvent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->motionEvent:Landroid/view/MotionEvent;

    return-object p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->moveLeash:Z

    return p0
.end method

.method public final copy(FLandroid/view/MotionEvent;Z)Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;
    .locals 0

    const-string p0, "motionEvent"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;-><init>(FLandroid/view/MotionEvent;Z)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;

    iget v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->velocity:F

    iget v3, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->velocity:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->motionEvent:Landroid/view/MotionEvent;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->motionEvent:Landroid/view/MotionEvent;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->moveLeash:Z

    iget-boolean p1, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->moveLeash:Z

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getMotionEvent()Landroid/view/MotionEvent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->motionEvent:Landroid/view/MotionEvent;

    return-object p0
.end method

.method public final getMoveLeash()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->moveLeash:Z

    return p0
.end method

.method public final getVelocity()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->velocity:F

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget v0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->velocity:F

    invoke-static {v0}, Ljava/lang/Float;->hashCode(F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->motionEvent:Landroid/view/MotionEvent;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->moveLeash:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    :cond_0
    add-int/2addr v1, p0

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget v0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->velocity:F

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->motionEvent:Landroid/view/MotionEvent;

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchLaunchTask;->moveLeash:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "StartQuickSwitchLaunchTask(velocity="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", motionEvent="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", moveLeash="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-static {v2, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->n(Ljava/lang/StringBuilder;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
