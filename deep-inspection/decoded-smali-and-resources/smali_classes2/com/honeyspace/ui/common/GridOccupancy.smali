.class public final Lcom/honeyspace/ui/common/GridOccupancy;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private cells:[[Z

.field private countX:I

.field private countY:I

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(II)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "GridOccupancy"

    iput-object v0, p0, Lcom/honeyspace/ui/common/GridOccupancy;->tag:Ljava/lang/String;

    iput p1, p0, Lcom/honeyspace/ui/common/GridOccupancy;->countX:I

    iput p2, p0, Lcom/honeyspace/ui/common/GridOccupancy;->countY:I

    new-array v0, p1, [[Z

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p1, :cond_1

    new-array v3, p2, [Z

    move v4, v1

    :goto_1
    if-ge v4, p2, :cond_0

    aput-boolean v1, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_0
    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    iput-object v0, p0, Lcom/honeyspace/ui/common/GridOccupancy;->cells:[[Z

    return-void
.end method

.method public static synthetic findVacantCell$default(Lcom/honeyspace/ui/common/GridOccupancy;[IIIILjava/lang/Object;)Z
    .locals 1

    and-int/lit8 p5, p4, 0x2

    const/4 v0, 0x1

    if-eqz p5, :cond_0

    move p2, v0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    move p3, v0

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/GridOccupancy;->findVacantCell([III)Z

    move-result p0

    return p0
.end method

.method public static synthetic isOccupied$default(Lcom/honeyspace/ui/common/GridOccupancy;IIIIILjava/lang/Object;)Z
    .locals 1

    and-int/lit8 p6, p5, 0x4

    const/4 v0, 0x1

    if-eqz p6, :cond_0

    move p3, v0

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    move p4, v0

    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/GridOccupancy;->isOccupied(IIII)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final clear()V
    .locals 6

    const/4 v1, 0x0

    const/4 v2, 0x0

    iget v3, p0, Lcom/honeyspace/ui/common/GridOccupancy;->countX:I

    iget v4, p0, Lcom/honeyspace/ui/common/GridOccupancy;->countY:I

    const/4 v5, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    return-void
.end method

.method public final copyTo(Lcom/honeyspace/ui/common/GridOccupancy;)V
    .locals 7

    const-string v0, "dest"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lcom/honeyspace/ui/common/GridOccupancy;->countX:I

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    iget v3, p0, Lcom/honeyspace/ui/common/GridOccupancy;->countY:I

    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_0

    iget-object v5, p1, Lcom/honeyspace/ui/common/GridOccupancy;->cells:[[Z

    aget-object v5, v5, v2

    iget-object v6, p0, Lcom/honeyspace/ui/common/GridOccupancy;->cells:[[Z

    aget-object v6, v6, v2

    aget-boolean v6, v6, v4

    aput-boolean v6, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final findVacantCell([III)Z
    .locals 9

    const-string v0, "vacantOut"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    add-int v2, v1, p3

    iget v3, p0, Lcom/honeyspace/ui/common/GridOccupancy;->countY:I

    if-gt v2, v3, :cond_5

    move v3, v0

    :goto_1
    add-int v4, v3, p2

    iget v5, p0, Lcom/honeyspace/ui/common/GridOccupancy;->countX:I

    if-gt v4, v5, :cond_4

    iget-object v5, p0, Lcom/honeyspace/ui/common/GridOccupancy;->cells:[[Z

    aget-object v5, v5, v3

    aget-boolean v5, v5, v1

    const/4 v6, 0x1

    xor-int/2addr v5, v6

    move v7, v3

    :goto_2
    if-ge v7, v4, :cond_2

    move v8, v1

    :goto_3
    if-ge v8, v2, :cond_1

    if-eqz v5, :cond_0

    iget-object v5, p0, Lcom/honeyspace/ui/common/GridOccupancy;->cells:[[Z

    aget-object v5, v5, v7

    aget-boolean v5, v5, v8

    if-nez v5, :cond_0

    move v5, v6

    goto :goto_4

    :cond_0
    move v5, v0

    :goto_4
    if-eqz v5, :cond_2

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_2
    if-eqz v5, :cond_3

    aput v3, p1, v0

    aput v1, p1, v6

    return v6

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return v0
.end method

.method public final getCells()[[Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/GridOccupancy;->cells:[[Z

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/GridOccupancy;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final isOccupied(IIII)Z
    .locals 4

    const/4 v0, 0x1

    if-ltz p1, :cond_8

    if-gez p2, :cond_0

    goto :goto_5

    :cond_0
    iget v1, p0, Lcom/honeyspace/ui/common/GridOccupancy;->countX:I

    add-int/2addr p3, p1

    add-int/lit8 v2, p3, -0x1

    const/4 v3, 0x0

    if-ltz v2, :cond_1

    if-ge v2, v1, :cond_1

    move v1, v0

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    if-eqz v1, :cond_7

    iget v1, p0, Lcom/honeyspace/ui/common/GridOccupancy;->countY:I

    add-int/2addr p4, p2

    add-int/lit8 v2, p4, -0x1

    if-ltz v2, :cond_2

    if-ge v2, v1, :cond_2

    move v1, v0

    goto :goto_1

    :cond_2
    move v1, v3

    :goto_1
    if-nez v1, :cond_3

    goto :goto_4

    :cond_3
    :goto_2
    if-ge p1, p3, :cond_6

    move v1, p2

    :goto_3
    if-ge v1, p4, :cond_5

    iget-object v2, p0, Lcom/honeyspace/ui/common/GridOccupancy;->cells:[[Z

    aget-object v2, v2, p1

    aget-boolean v2, v2, v1

    if-eqz v2, :cond_4

    return v0

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_5
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_6
    return v3

    :cond_7
    :goto_4
    return v0

    :cond_8
    :goto_5
    const-string v1, "invalid value cellX="

    const-string v2, ", cellY="

    const-string v3, ", spanX="

    invoke-static {v1, p1, v2, p2, v3}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", spanY="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v0
.end method

.method public final markCells(IIIIZ)V
    .locals 3

    if-ltz p1, :cond_2

    if-gez p2, :cond_0

    goto :goto_2

    :cond_0
    move v0, p1

    :goto_0
    add-int v1, p1, p3

    if-ge v0, v1, :cond_2

    .line 1
    iget v1, p0, Lcom/honeyspace/ui/common/GridOccupancy;->countX:I

    if-ge v0, v1, :cond_2

    move v1, p2

    :goto_1
    add-int v2, p2, p4

    if-ge v1, v2, :cond_1

    .line 2
    iget v2, p0, Lcom/honeyspace/ui/common/GridOccupancy;->countY:I

    if-ge v1, v2, :cond_1

    .line 3
    iget-object v2, p0, Lcom/honeyspace/ui/common/GridOccupancy;->cells:[[Z

    aget-object v2, v2, v0

    aput-boolean p5, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    return-void
.end method

.method public final markCells(Landroid/graphics/Rect;Z)V
    .locals 7

    const-string v0, "r"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    iget v2, p1, Landroid/graphics/Rect;->left:I

    iget v3, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v5

    move-object v1, p0

    move v6, p2

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    return-void
.end method

.method public final markCells(Lcom/honeyspace/sdk/database/entity/ItemData;Z)V
    .locals 7

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    if-eq v0, v1, :cond_0

    .line 7
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/ItemType;->SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    if-eq v0, v1, :cond_0

    .line 8
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/ItemType;->PAIR_APPS:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    .line 9
    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setSpanX(I)V

    .line 10
    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->setSpanY(I)V

    .line 11
    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionX()I

    move-result v2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionY()I

    move-result v3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanX()I

    move-result v4

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanY()I

    move-result v5

    move-object v1, p0

    move v6, p2

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    return-void
.end method

.method public final markCells(Lcom/honeyspace/ui/common/CellAndSpan;Z)V
    .locals 7

    const-string v0, "cell"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellX()I

    move-result v2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellAndSpan;->getCellY()I

    move-result v3

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanX()I

    move-result v4

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellAndSpan;->getSpanY()I

    move-result v5

    move-object v1, p0

    move v6, p2

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    return-void
.end method

.method public final setCells([[Z)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/GridOccupancy;->cells:[[Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget v0, p0, Lcom/honeyspace/ui/common/GridOccupancy;->countX:I

    iget p0, p0, Lcom/honeyspace/ui/common/GridOccupancy;->countY:I

    const-string v1, "Grid_"

    const-string v2, "x"

    invoke-static {v1, v0, v2, p0}, Landroid/support/v4/media/e;->m(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
