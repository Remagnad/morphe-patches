.class public final Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;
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
    name = "TaskMoveAnimation"
.end annotation


# instance fields
.field private final motionEvent:Landroid/view/MotionEvent;


# direct methods
.method public constructor <init>(Landroid/view/MotionEvent;)V
    .locals 1

    const-string v0, "motionEvent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;Landroid/view/MotionEvent;ILjava/lang/Object;)Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;->copy(Landroid/view/MotionEvent;)Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/view/MotionEvent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    return-object p0
.end method

.method public final copy(Landroid/view/MotionEvent;)Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;
    .locals 0

    const-string p0, "motionEvent"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;-><init>(Landroid/view/MotionEvent;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    iget-object p1, p1, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final getMotionEvent()Landroid/view/MotionEvent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$TaskMoveAnimation;->motionEvent:Landroid/view/MotionEvent;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TaskMoveAnimation(motionEvent="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
