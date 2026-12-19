.class public final Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final changeWorkspaceNeeded:Z

.field private final childItemId:I

.field private final displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

.field private final folderItemId:I

.field private final toBeSet:Ljava/lang/String;

.field private final value:I


# direct methods
.method public constructor <init>(IZIILjava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)V
    .locals 1

    const-string v0, "displayType"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->value:I

    .line 3
    iput-boolean p2, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->changeWorkspaceNeeded:Z

    .line 4
    iput p3, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->folderItemId:I

    .line 5
    iput p4, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->childItemId:I

    .line 6
    iput-object p5, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->toBeSet:Ljava/lang/String;

    .line 7
    iput-object p6, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    return-void
.end method

.method public synthetic constructor <init>(IZIILjava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;ILkotlin/jvm/internal/f;)V
    .locals 9

    and-int/lit8 v0, p7, 0x4

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    move v5, v1

    goto :goto_0

    :cond_0
    move v5, p3

    :goto_0
    and-int/lit8 v0, p7, 0x8

    if-eqz v0, :cond_1

    move v6, v1

    goto :goto_1

    :cond_1
    move v6, p4

    :goto_1
    and-int/lit8 v0, p7, 0x10

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    move-object v7, v0

    goto :goto_2

    :cond_2
    move-object v7, p5

    :goto_2
    and-int/lit8 v0, p7, 0x20

    if-eqz v0, :cond_3

    .line 8
    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    move-object v8, v0

    goto :goto_3

    :cond_3
    move-object v8, p6

    :goto_3
    move-object v2, p0

    move v3, p1

    move v4, p2

    .line 9
    invoke-direct/range {v2 .. v8}, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;-><init>(IZIILjava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;IZIILjava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget p1, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->value:I

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-boolean p2, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->changeWorkspaceNeeded:Z

    :cond_1
    move p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->folderItemId:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->childItemId:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->toBeSet:Ljava/lang/String;

    :cond_4
    move-object v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget-object p6, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    :cond_5
    move-object v3, p6

    move-object p2, p0

    move p3, p1

    move p4, p8

    move p5, v0

    move p6, v1

    move-object p7, v2

    move-object p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->copy(IZIILjava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->value:I

    return p0
.end method

.method public final component2()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->changeWorkspaceNeeded:Z

    return p0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->folderItemId:I

    return p0
.end method

.method public final component4()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->childItemId:I

    return p0
.end method

.method public final component5()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->toBeSet:Ljava/lang/String;

    return-object p0
.end method

.method public final component6()Lcom/honeyspace/sdk/database/field/DisplayType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    return-object p0
.end method

.method public final copy(IZIILjava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;
    .locals 7

    const-string p0, "displayType"

    invoke-static {p6, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;-><init>(IZIILjava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->value:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->value:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->changeWorkspaceNeeded:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->changeWorkspaceNeeded:Z

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->folderItemId:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->folderItemId:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->childItemId:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->childItemId:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->toBeSet:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->toBeSet:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object p1, p1, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-eq p0, p1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getChangeWorkspaceNeeded()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->changeWorkspaceNeeded:Z

    return p0
.end method

.method public final getChildItemId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->childItemId:I

    return p0
.end method

.method public final getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    return-object p0
.end method

.method public final getFolderItemId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->folderItemId:I

    return p0
.end method

.method public final getToBeSet()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->toBeSet:Ljava/lang/String;

    return-object p0
.end method

.method public final getValue()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->value:I

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->value:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->changeWorkspaceNeeded:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    :cond_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->folderItemId:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->childItemId:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->toBeSet:Ljava/lang/String;

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget v0, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->value:I

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->changeWorkspaceNeeded:Z

    iget v2, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->folderItemId:I

    iget v3, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->childItemId:I

    iget-object v4, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->toBeSet:Ljava/lang/String;

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/ChangeDialerEventData;->displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "ChangeDialerEventData(value="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", changeWorkspaceNeeded="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", folderItemId="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", childItemId="

    const-string v1, ", toBeSet="

    invoke-static {v5, v2, v0, v3, v1}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", displayType="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
