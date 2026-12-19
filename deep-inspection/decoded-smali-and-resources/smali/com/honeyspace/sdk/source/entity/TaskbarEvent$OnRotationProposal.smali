.class public final Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/entity/TaskbarEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/entity/TaskbarEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "OnRotationProposal"
.end annotation


# instance fields
.field private final isValid:Z

.field private final rotation:I


# direct methods
.method public constructor <init>(IZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->rotation:I

    iput-boolean p2, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->isValid:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;IZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget p1, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->rotation:I

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-boolean p2, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->isValid:Z

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->copy(IZ)Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->rotation:I

    return p0
.end method

.method public final component2()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->isValid:Z

    return p0
.end method

.method public final copy(IZ)Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;
    .locals 0

    new-instance p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;-><init>(IZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->rotation:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->rotation:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->isValid:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->isValid:Z

    if-eq p0, p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getRotation()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->rotation:I

    return p0
.end method

.method public hashCode()I
    .locals 1

    iget v0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->rotation:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->isValid:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    :cond_0
    add-int/2addr v0, p0

    return v0
.end method

.method public final isValid()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->isValid:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget v0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->rotation:I

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$OnRotationProposal;->isValid:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "OnRotationProposal(rotation="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", isValid="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
