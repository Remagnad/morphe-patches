.class public final Lu4/x0;
.super Lu4/p;
.source "SourceFile"


# instance fields
.field public final A:Lmm/j;

.field public final s:Lu4/q;

.field public final t:Landroid/os/Bundle;

.field public u:I

.field public v:I

.field public w:I

.field public x:I

.field public y:I

.field public z:Z


# direct methods
.method public constructor <init>(Lu4/n;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "refsSupplier"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lu4/p;-><init>(Lu4/q;Landroid/os/Bundle;)V

    iput-object p1, p0, Lu4/x0;->s:Lu4/q;

    iput-object p2, p0, Lu4/x0;->t:Landroid/os/Bundle;

    const/4 p1, -0x1

    iput p1, p0, Lu4/x0;->u:I

    iput p1, p0, Lu4/x0;->v:I

    iput p1, p0, Lu4/x0;->w:I

    const/4 p1, 0x1

    iput p1, p0, Lu4/x0;->x:I

    iput p1, p0, Lu4/x0;->y:I

    new-instance p2, Lg1/y;

    const/16 v0, 0xd

    invoke-direct {p2, v0, p0}, Lg1/y;-><init>(ILjava/lang/Object;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lu4/x0;->A:Lmm/j;

    const-string p2, "make_empty_position"

    iput-object p2, p0, Lu4/p;->j:Ljava/lang/String;

    iput p1, p0, Lu4/p;->n:I

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 14

    const/4 v0, -0x4

    iget-object v1, p0, Lu4/x0;->t:Landroid/os/Bundle;

    if-nez v1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lu4/p;->j()Z

    move-result v2

    if-nez v2, :cond_1

    return v0

    :cond_1
    const-string v2, "page"

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lu4/x0;->u:I

    if-ne v2, v3, :cond_2

    return v0

    :cond_2
    const-string v2, "coordination_position"

    const-class v3, Landroid/graphics/Point;

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Point;

    if-nez v2, :cond_3

    const-string v1, "size is null"

    invoke-virtual {p0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    return v0

    :cond_3
    iget v4, v2, Landroid/graphics/Point;->x:I

    iput v4, p0, Lu4/x0;->v:I

    iget v2, v2, Landroid/graphics/Point;->y:I

    iput v2, p0, Lu4/x0;->w:I

    const/16 v5, -0x64

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ne v4, v5, :cond_4

    if-ne v2, v5, :cond_4

    move v2, v7

    goto :goto_0

    :cond_4
    move v2, v6

    :goto_0
    iput-boolean v2, p0, Lu4/x0;->z:Z

    const-string v2, "coordination_size"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Point;

    if-eqz v1, :cond_5

    iget v2, v1, Landroid/graphics/Point;->x:I

    sub-int/2addr v2, v7

    iput v2, p0, Lu4/x0;->x:I

    iget v2, v1, Landroid/graphics/Point;->y:I

    sub-int/2addr v2, v7

    iput v2, p0, Lu4/x0;->y:I

    iget-object v2, p0, Lu4/x0;->A:Lmm/j;

    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/honeyspace/ui/common/GridOccupancy;

    iget v9, p0, Lu4/x0;->v:I

    iget v10, p0, Lu4/x0;->w:I

    iget v11, v1, Landroid/graphics/Point;->x:I

    iget v12, v1, Landroid/graphics/Point;->y:I

    const/4 v13, 0x1

    invoke-virtual/range {v8 .. v13}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    :cond_5
    iget-boolean v1, p0, Lu4/x0;->z:Z

    if-nez v1, :cond_7

    iget v1, p0, Lu4/x0;->x:I

    if-ltz v1, :cond_6

    iget v2, p0, Lu4/x0;->v:I

    add-int/2addr v2, v1

    invoke-virtual {p0}, Lu4/p;->g()I

    move-result v1

    if-ge v2, v1, :cond_6

    iget v1, p0, Lu4/x0;->y:I

    if-ltz v1, :cond_6

    iget v2, p0, Lu4/x0;->w:I

    add-int/2addr v2, v1

    invoke-virtual {p0}, Lu4/p;->h()I

    move-result v1

    if-ge v2, v1, :cond_6

    goto :goto_1

    :cond_6
    move v7, v6

    :goto_1
    if-nez v7, :cond_7

    const-string v1, "not valid position to remove items"

    invoke-virtual {p0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    return v0

    :cond_7
    iget v0, p0, Lu4/x0;->u:I

    iget v1, p0, Lu4/x0;->v:I

    iget v2, p0, Lu4/x0;->w:I

    iget v3, p0, Lu4/x0;->x:I

    iget v4, p0, Lu4/x0;->y:I

    const-string v5, "checkParams : "

    const-string v7, " "

    const-string v8, ", "

    invoke-static {v5, v0, v7, v1, v8}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " - "

    invoke-static {v0, v2, v1, v3, v8}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lu4/p;->k(Ljava/lang/String;)V

    return v6
.end method

.method public final l()V
    .locals 13

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lu4/x0;->s:Lu4/q;

    check-cast v1, Lu4/n;

    invoke-virtual {v1}, Lu4/n;->f()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lu4/p;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-interface {v2, v3, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lnm/m;->I0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    if-eqz v3, :cond_9

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v3

    iget-object v4, p0, Lu4/p;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-interface {v2, v3, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget v5, p0, Lu4/x0;->u:I

    const/16 v6, -0x64

    if-eq v5, v6, :cond_1

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v5

    iget v6, p0, Lu4/x0;->u:I

    if-ne v5, v6, :cond_0

    :cond_1
    sget-object v5, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v4

    invoke-interface {v2, v5, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v4

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lcom/honeyspace/sdk/database/entity/ItemData;

    iget-boolean v8, p0, Lu4/x0;->z:Z

    const/4 v9, 0x1

    if-eqz v8, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanX()I

    move-result v8

    if-gt v8, v9, :cond_5

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanY()I

    move-result v8

    if-le v8, v9, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionX()I

    move-result v8

    iget v10, p0, Lu4/x0;->v:I

    if-lt v8, v10, :cond_6

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionX()I

    move-result v8

    iget v10, p0, Lu4/x0;->v:I

    iget v11, p0, Lu4/x0;->x:I

    add-int/2addr v10, v11

    if-gt v8, v10, :cond_6

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionY()I

    move-result v8

    iget v10, p0, Lu4/x0;->w:I

    if-lt v8, v10, :cond_6

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionY()I

    move-result v7

    iget v8, p0, Lu4/x0;->w:I

    iget v10, p0, Lu4/x0;->y:I

    add-int/2addr v8, v10

    if-gt v7, v8, :cond_6

    goto :goto_2

    :cond_5
    :goto_1
    iget-object v8, p0, Lu4/x0;->A:Lmm/j;

    invoke-virtual {v8}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/ui/common/GridOccupancy;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionX()I

    move-result v10

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getPositionY()I

    move-result v11

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanX()I

    move-result v12

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getSpanY()I

    move-result v7

    invoke-virtual {v8, v10, v11, v12, v7}, Lcom/honeyspace/ui/common/GridOccupancy;->isOccupied(IIII)Z

    move-result v7

    if-eqz v7, :cond_6

    goto :goto_2

    :cond_6
    const/4 v9, 0x0

    :goto_2
    if-eqz v9, :cond_2

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_7
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    const-string v6, "by external method"

    invoke-interface {v2, v5, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v6

    sget-object v7, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v6, v7, :cond_8

    sget-object v6, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v5

    invoke-interface {v2, v6, v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ContainerType;I)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemData;

    const-string v7, "by external method (folder)"

    invoke-interface {v2, v6, v7}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_9
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_a

    const/4 v0, -0x3

    iput v0, p0, Lu4/p;->l:I

    return-void

    :cond_a
    invoke-virtual {p0}, Lu4/p;->i()Z

    move-result v2

    if-eqz v2, :cond_b

    const-string v0, "skip to send event to view"

    invoke-virtual {p0, v0}, Lu4/p;->k(Ljava/lang/String;)V

    return-void

    :cond_b
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    invoke-static {v0}, Lnm/m;->V0(Ljava/util/List;)[I

    move-result-object v0

    const-string v2, "IdList"

    invoke-virtual {p0, v2, v0}, Landroid/os/BaseBundle;->putIntArray(Ljava/lang/String;[I)V

    invoke-virtual {v1}, Lu4/n;->d()Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/ExternalMethodEventSource;->getEvent()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/sdk/source/ExternalMethodEvent;

    sget-object v2, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->WORKSPACE:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    sget-object v3, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->REMOVE_SHORTCUT:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    invoke-direct {v1, v2, v3, p0}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;-><init>(Lcom/honeyspace/sdk/source/ExternalMethodTarget;Lcom/honeyspace/sdk/source/ExternalMethodActionType;Landroid/os/Bundle;)V

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableSharedFlow;->tryEmit(Ljava/lang/Object;)Z

    return-void
.end method
