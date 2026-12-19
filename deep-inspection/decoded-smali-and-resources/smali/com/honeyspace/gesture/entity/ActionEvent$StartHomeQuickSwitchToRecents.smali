.class public final Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;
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
    name = "StartHomeQuickSwitchToRecents"
.end annotation


# instance fields
.field private final displaySize:Landroid/graphics/Point;

.field private final taskId:I


# direct methods
.method public constructor <init>(ILandroid/graphics/Point;)V
    .locals 1

    const-string v0, "displaySize"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;->taskId:I

    iput-object p2, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;->displaySize:Landroid/graphics/Point;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;ILandroid/graphics/Point;ILjava/lang/Object;)Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget p1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;->taskId:I

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;->displaySize:Landroid/graphics/Point;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;->copy(ILandroid/graphics/Point;)Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;->taskId:I

    return p0
.end method

.method public final component2()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;->displaySize:Landroid/graphics/Point;

    return-object p0
.end method

.method public final copy(ILandroid/graphics/Point;)Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;
    .locals 0

    const-string p0, "displaySize"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;-><init>(ILandroid/graphics/Point;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;

    iget v1, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;->taskId:I

    iget v3, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;->taskId:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;->displaySize:Landroid/graphics/Point;

    iget-object p1, p1, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;->displaySize:Landroid/graphics/Point;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getDisplaySize()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;->displaySize:Landroid/graphics/Point;

    return-object p0
.end method

.method public final getTaskId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;->taskId:I

    return p0
.end method

.method public hashCode()I
    .locals 1

    iget v0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;->taskId:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;->displaySize:Landroid/graphics/Point;

    invoke-virtual {p0}, Landroid/graphics/Point;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget v0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;->taskId:I

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/ActionEvent$StartHomeQuickSwitchToRecents;->displaySize:Landroid/graphics/Point;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "StartHomeQuickSwitchToRecents(taskId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", displaySize="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
