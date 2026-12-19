.class public final Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private containerId:I

.field private containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

.field private final displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

.field private final id:I

.field private final itemId:I

.field private positionX:I

.field private positionY:I

.field private rank:I


# direct methods
.method public constructor <init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIII)V
    .locals 1

    const-string v0, "displayType"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "containerType"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->id:I

    .line 3
    iput p2, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->itemId:I

    .line 4
    iput-object p3, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    .line 5
    iput-object p4, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

    .line 6
    iput p5, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->containerId:I

    .line 7
    iput p6, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionX:I

    .line 8
    iput p7, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionY:I

    .line 9
    iput p8, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->rank:I

    return-void
.end method

.method public synthetic constructor <init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILkotlin/jvm/internal/f;)V
    .locals 11

    move/from16 v0, p9

    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_0

    .line 10
    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    move-object v5, v1

    goto :goto_0

    :cond_0
    move-object v5, p3

    :goto_0
    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_1

    .line 11
    sget-object v1, Lcom/honeyspace/sdk/database/field/ContainerType;->UNDEFINED:Lcom/honeyspace/sdk/database/field/ContainerType;

    move-object v6, v1

    goto :goto_1

    :cond_1
    move-object v6, p4

    :goto_1
    and-int/lit8 v1, v0, 0x10

    const/4 v2, -0x1

    if-eqz v1, :cond_2

    move v7, v2

    goto :goto_2

    :cond_2
    move/from16 v7, p5

    :goto_2
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_3

    move v8, v2

    goto :goto_3

    :cond_3
    move/from16 v8, p6

    :goto_3
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_4

    move v9, v2

    goto :goto_4

    :cond_4
    move/from16 v9, p7

    :goto_4
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_5

    move v10, v2

    goto :goto_5

    :cond_5
    move/from16 v10, p8

    :goto_5
    move-object v2, p0

    move v3, p1

    move v4, p2

    .line 12
    invoke-direct/range {v2 .. v10}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIII)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIIIILjava/lang/Object;)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;
    .locals 9

    move-object v0, p0

    move/from16 v1, p9

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget v2, v0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->id:I

    goto :goto_0

    :cond_0
    move v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget v3, v0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->itemId:I

    goto :goto_1

    :cond_1
    move v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    goto :goto_2

    :cond_2
    move-object v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-object v5, v0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

    goto :goto_3

    :cond_3
    move-object v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget v6, v0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->containerId:I

    goto :goto_4

    :cond_4
    move v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget v7, v0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionX:I

    goto :goto_5

    :cond_5
    move v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget v8, v0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionY:I

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_7

    iget v1, v0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->rank:I

    goto :goto_7

    :cond_7
    move/from16 v1, p8

    :goto_7
    move p1, v2

    move p2, v3

    move-object p3, v4

    move-object p4, v5

    move p5, v6

    move p6, v7

    move/from16 p7, v8

    move/from16 p8, v1

    invoke-virtual/range {p0 .. p8}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->copy(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIII)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->id:I

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->itemId:I

    return p0
.end method

.method public final component3()Lcom/honeyspace/sdk/database/field/DisplayType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    return-object p0
.end method

.method public final component4()Lcom/honeyspace/sdk/database/field/ContainerType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

    return-object p0
.end method

.method public final component5()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->containerId:I

    return p0
.end method

.method public final component6()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionX:I

    return p0
.end method

.method public final component7()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionY:I

    return p0
.end method

.method public final component8()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->rank:I

    return p0
.end method

.method public final copy(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIII)Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;
    .locals 10

    const-string v0, "displayType"

    move-object v4, p3

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "containerType"

    move-object v5, p4

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-object v1, v0

    move v2, p1

    move v3, p2

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-direct/range {v1 .. v9}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIII)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->id:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->id:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->itemId:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->itemId:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->containerId:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->containerId:I

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionX:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionX:I

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionY:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionY:I

    if-eq v1, v3, :cond_8

    return v2

    :cond_8
    iget p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->rank:I

    iget p1, p1, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->rank:I

    if-eq p0, p1, :cond_9

    return v2

    :cond_9
    return v0
.end method

.method public final getContainerId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->containerId:I

    return p0
.end method

.method public final getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

    return-object p0
.end method

.method public final getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    return-object p0
.end method

.method public final getId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->id:I

    return p0
.end method

.method public final getItemId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->itemId:I

    return p0
.end method

.method public final getPositionX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionX:I

    return p0
.end method

.method public final getPositionY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionY:I

    return p0
.end method

.method public final getRank()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->rank:I

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->itemId:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->displayType:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->containerId:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionX:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionY:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->rank:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final setContainerId(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->containerId:I

    return-void
.end method

.method public final setContainerType(Lcom/honeyspace/sdk/database/field/ContainerType;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

    return-void
.end method

.method public final setPosition(II)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionX:I

    iput p2, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionY:I

    return-void
.end method

.method public final setPositionX(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionX:I

    return-void
.end method

.method public final setPositionY(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionY:I

    return-void
.end method

.method public final setRank(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->rank:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget v0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->id:I

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->itemId:I

    iget-object v2, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->containerType:Lcom/honeyspace/sdk/database/field/ContainerType;

    iget v3, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->containerId:I

    iget v4, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionX:I

    iget v5, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->positionY:I

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->rank:I

    const-string v6, "id="

    const-string v7, ", refId="

    const-string v8, ", containerType="

    invoke-static {v6, v0, v7, v1, v8}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", containerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", x="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", y="

    const-string v2, ", rank="

    invoke-static {v0, v4, v1, v5, v2}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
