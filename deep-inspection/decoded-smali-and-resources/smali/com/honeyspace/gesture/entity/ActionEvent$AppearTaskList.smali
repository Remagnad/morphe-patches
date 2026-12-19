.class public final Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;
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
    name = "AppearTaskList"
.end annotation


# instance fields
.field private final isAnimate:Z

.field private final motionEvent:Landroid/view/MotionEvent;


# direct methods
.method public constructor <init>(ZLandroid/view/MotionEvent;)V
    .locals 1

    const-string v0, "motionEvent"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->isAnimate:Z

    iput-object p2, p0, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->motionEvent:Landroid/view/MotionEvent;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;ZLandroid/view/MotionEvent;ILjava/lang/Object;)Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-boolean p1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->isAnimate:Z

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->motionEvent:Landroid/view/MotionEvent;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->copy(ZLandroid/view/MotionEvent;)Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->isAnimate:Z

    return p0
.end method

.method public final component2()Landroid/view/MotionEvent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->motionEvent:Landroid/view/MotionEvent;

    return-object p0
.end method

.method public final copy(ZLandroid/view/MotionEvent;)Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;
    .locals 0

    const-string p0, "motionEvent"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;-><init>(ZLandroid/view/MotionEvent;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;

    iget-boolean v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->isAnimate:Z

    iget-boolean v3, p1, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->isAnimate:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->motionEvent:Landroid/view/MotionEvent;

    iget-object p1, p1, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->motionEvent:Landroid/view/MotionEvent;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getMotionEvent()Landroid/view/MotionEvent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->motionEvent:Landroid/view/MotionEvent;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->isAnimate:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :cond_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->motionEvent:Landroid/view/MotionEvent;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final isAnimate()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->isAnimate:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->isAnimate:Z

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$AppearTaskList;->motionEvent:Landroid/view/MotionEvent;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AppearTaskList(isAnimate="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", motionEvent="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
