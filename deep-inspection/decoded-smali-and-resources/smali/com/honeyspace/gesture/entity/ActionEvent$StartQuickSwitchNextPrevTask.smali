.class public final Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;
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
    name = "StartQuickSwitchNextPrevTask"
.end annotation


# instance fields
.field private final direction:Z

.field private final displaySize:Landroid/graphics/Point;

.field private final runningTaskId:I


# direct methods
.method public constructor <init>(ZLandroid/graphics/Point;I)V
    .locals 1

    const-string v0, "displaySize"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->direction:Z

    iput-object p2, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->displaySize:Landroid/graphics/Point;

    iput p3, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->runningTaskId:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;ZLandroid/graphics/Point;IILjava/lang/Object;)Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-boolean p1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->direction:Z

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->displaySize:Landroid/graphics/Point;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget p3, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->runningTaskId:I

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->copy(ZLandroid/graphics/Point;I)Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->direction:Z

    return p0
.end method

.method public final component2()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->displaySize:Landroid/graphics/Point;

    return-object p0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->runningTaskId:I

    return p0
.end method

.method public final copy(ZLandroid/graphics/Point;I)Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;
    .locals 0

    const-string p0, "displaySize"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;-><init>(ZLandroid/graphics/Point;I)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;

    iget-boolean v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->direction:Z

    iget-boolean v3, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->direction:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->displaySize:Landroid/graphics/Point;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->displaySize:Landroid/graphics/Point;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->runningTaskId:I

    iget p1, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->runningTaskId:I

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getDirection()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->direction:Z

    return p0
.end method

.method public final getDisplaySize()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->displaySize:Landroid/graphics/Point;

    return-object p0
.end method

.method public final getRunningTaskId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->runningTaskId:I

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget-boolean v0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->direction:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :cond_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->displaySize:Landroid/graphics/Point;

    invoke-virtual {v1}, Landroid/graphics/Point;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->runningTaskId:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-boolean v0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->direction:Z

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->displaySize:Landroid/graphics/Point;

    iget p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartQuickSwitchNextPrevTask;->runningTaskId:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "StartQuickSwitchNextPrevTask(direction="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", displaySize="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", runningTaskId="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-static {v2, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->l(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
