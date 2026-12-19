.class public final Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;
.super Lcom/honeyspace/sdk/source/entity/GestureEvent;
.source "SourceFile"


# instance fields
.field private final isToggle:Z

.field private final targetTaskAdapterPosition:I


# direct methods
.method public constructor <init>(ZI)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/sdk/source/entity/GestureEvent;-><init>(Lkotlin/jvm/internal/f;)V

    iput-boolean p1, p0, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->isToggle:Z

    iput p2, p0, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->targetTaskAdapterPosition:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;ZIILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-boolean p1, p0, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->isToggle:Z

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget p2, p0, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->targetTaskAdapterPosition:I

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->copy(ZI)Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->isToggle:Z

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->targetTaskAdapterPosition:I

    return p0
.end method

.method public final copy(ZI)Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;
    .locals 0

    new-instance p0, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;-><init>(ZI)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->isToggle:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->isToggle:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget p0, p0, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->targetTaskAdapterPosition:I

    iget p1, p1, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->targetTaskAdapterPosition:I

    if-eq p0, p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getTargetTaskAdapterPosition()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->targetTaskAdapterPosition:I

    return p0
.end method

.method public hashCode()I
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->isToggle:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :cond_0
    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->targetTaskAdapterPosition:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final isToggle()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->isToggle:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->isToggle:Z

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/RequestTaskViewPositions;->targetTaskAdapterPosition:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "RequestTaskViewPositions(isToggle="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", targetTaskAdapterPosition="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
