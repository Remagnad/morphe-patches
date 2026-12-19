.class public final Lu4/f;
.super Lu4/p;
.source "SourceFile"


# instance fields
.field public final s:Lu4/q;

.field public final t:Landroid/os/Bundle;

.field public u:I

.field public final v:Ljava/util/ArrayList;

.field public final w:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lu4/n;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "refsSupplier"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lu4/p;-><init>(Lu4/q;Landroid/os/Bundle;)V

    iput-object p1, p0, Lu4/f;->s:Lu4/q;

    iput-object p2, p0, Lu4/f;->t:Landroid/os/Bundle;

    const/16 p1, -0x3e7

    iput p1, p0, Lu4/f;->u:I

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lu4/f;->v:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lu4/f;->w:Ljava/util/ArrayList;

    const-string p1, "add_icon_to_home"

    iput-object p1, p0, Lu4/p;->j:Ljava/lang/String;

    const/4 p1, 0x1

    iput p1, p0, Lu4/p;->n:I

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 13

    const/4 v0, -0x4

    iget-object v1, p0, Lu4/f;->t:Landroid/os/Bundle;

    if-nez v1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lu4/p;->j()Z

    move-result v2

    if-nez v2, :cond_1

    return v0

    :cond_1
    const-string v2, "page"

    const/16 v3, -0x3e7

    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lu4/f;->u:I

    if-ltz v2, :cond_a

    iget-object v3, p0, Lu4/f;->s:Lu4/q;

    check-cast v3, Lu4/n;

    invoke-virtual {v3}, Lu4/n;->f()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v4

    sget-object v5, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lu4/p;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-interface {v4, v5, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lnm/m;->I0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Lu4/n;->f()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v3

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v4

    iget-object v6, p0, Lu4/p;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-interface {v3, v4, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    goto :goto_0

    :cond_2
    move v3, v5

    :goto_0
    if-lt v2, v3, :cond_3

    goto/16 :goto_6

    :cond_3
    const-string v0, "item"

    const-class v2, Ljava/util/ArrayList;

    invoke-virtual {v1, v0, v2}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    if-eqz v0, :cond_9

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Ljava/util/HashMap;

    if-eqz v3, :cond_4

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_5
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/HashMap;

    const-string v2, "null cannot be cast to non-null type java.util.HashMap<kotlin.String, kotlin.Any>{ kotlin.collections.TypeAliasesKt.HashMap<kotlin.String, kotlin.Any> }"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "itemType"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const-string v2, "point"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type android.graphics.Point"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/graphics/Point;

    const/4 v3, 0x1

    if-ne v7, v3, :cond_6

    const-string v4, "folderName"

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    const-string v6, "null cannot be cast to non-null type kotlin.String"

    invoke-static {v4, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/String;

    goto :goto_3

    :cond_6
    const-string v4, ""

    :goto_3
    move-object v10, v4

    if-nez v7, :cond_7

    const-string v4, "component"

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    const-string v6, "null cannot be cast to non-null type android.content.ComponentName"

    invoke-static {v4, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Landroid/content/ComponentName;

    goto :goto_4

    :cond_7
    const/4 v4, 0x0

    :goto_4
    move-object v11, v4

    if-ne v7, v3, :cond_8

    const-string v3, "contents"

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v3, "null cannot be cast to non-null type java.util.ArrayList<android.content.ComponentName>{ kotlin.collections.TypeAliasesKt.ArrayList<android.content.ComponentName> }"

    invoke-static {v1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/util/ArrayList;

    goto :goto_5

    :cond_8
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :goto_5
    move-object v12, v1

    iget-object v1, p0, Lu4/f;->w:Ljava/util/ArrayList;

    new-instance v3, Lu4/e;

    iget v8, v2, Landroid/graphics/Point;->x:I

    iget v9, v2, Landroid/graphics/Point;->y:I

    move-object v6, v3

    invoke-direct/range {v6 .. v12}, Lu4/e;-><init>(IIILjava/lang/String;Landroid/content/ComponentName;Ljava/util/ArrayList;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_9
    return v5

    :cond_a
    :goto_6
    const-string v1, "exceed page request."

    invoke-virtual {p0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    return v0
.end method

.method public final c()Landroid/os/Bundle;
    .locals 3

    invoke-super {p0}, Lu4/p;->c()Landroid/os/Bundle;

    move-result-object v0

    iget v1, p0, Lu4/p;->l:I

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    iget-object p0, p0, Lu4/f;->v:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_1

    const-string v1, "invocation_result"

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "failed_list"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    :cond_1
    return-object v0
.end method

.method public final bridge synthetic get()Ljava/lang/Object;
    .locals 0

    invoke-virtual {p0}, Lu4/f;->c()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public final l()V
    .locals 50

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lu4/p;->g()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lu4/p;->h()I

    move-result v2

    new-instance v10, Lcom/honeyspace/ui/common/GridOccupancy;

    invoke-direct {v10, v1, v2}, Lcom/honeyspace/ui/common/GridOccupancy;-><init>(II)V

    iget-object v1, v0, Lu4/f;->s:Lu4/q;

    check-cast v1, Lu4/n;

    invoke-virtual {v1}, Lu4/n;->f()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lu4/p;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-interface {v2, v3, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lnm/m;->I0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-eqz v2, :cond_6

    invoke-virtual {v1}, Lu4/n;->f()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v3

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v2

    iget-object v4, v0, Lu4/p;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-interface {v3, v2, v4}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v4

    iget v5, v0, Lu4/f;->u:I

    if-ne v4, v5, :cond_1

    move v4, v12

    goto :goto_0

    :cond_1
    move v4, v11

    :goto_0
    if-eqz v4, :cond_0

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v2

    invoke-virtual {v1}, Lu4/n;->f()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getAllHoneyData()Ljava/util/List;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v7

    if-ne v2, v7, :cond_3

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v6

    sget-object v7, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne v6, v7, :cond_3

    move v6, v12

    goto :goto_2

    :cond_3
    move v6, v11

    :goto_2
    if-eqz v6, :cond_2

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v10, v3, v12}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(Lcom/honeyspace/sdk/database/entity/ItemData;Z)V

    goto :goto_3

    :cond_5
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "Collection contains no element matching the predicate."

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    iget-object v2, v0, Lu4/f;->w:Ljava/util/ArrayList;

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :cond_7
    :goto_4
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    move-object v3, v15

    check-cast v3, Lu4/e;

    iget v4, v3, Lu4/e;->b:I

    iget v5, v3, Lu4/e;->c:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0xc

    const/4 v9, 0x0

    move-object v3, v10

    invoke-static/range {v3 .. v9}, Lcom/honeyspace/ui/common/GridOccupancy;->isOccupied$default(Lcom/honeyspace/ui/common/GridOccupancy;IIIIILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {v13, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_8
    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lu4/e;

    iput-boolean v11, v4, Lu4/e;->g:Z

    iget-object v5, v0, Lu4/f;->v:Ljava/util/ArrayList;

    iget v6, v4, Lu4/e;->a:I

    if-nez v6, :cond_9

    iget-object v6, v4, Lu4/e;->e:Landroid/content/ComponentName;

    if-eqz v6, :cond_a

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_9
    iget-object v6, v4, Lu4/e;->f:Ljava/util/ArrayList;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_a
    :goto_6
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "can\'t add item cellX : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v6, v4, Lu4/e;->b:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " cellY : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v4, Lu4/e;->c:I

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lu4/p;->k(Ljava/lang/String;)V

    goto :goto_5

    :cond_b
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_c
    :goto_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lu4/e;

    iget-boolean v7, v6, Lu4/e;->g:Z

    if-eqz v7, :cond_d

    iget v6, v6, Lu4/e;->a:I

    if-nez v6, :cond_d

    move v6, v12

    goto :goto_8

    :cond_d
    move v6, v11

    :goto_8
    if-eqz v6, :cond_c

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_e
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v6, "addedPage"

    const-string v7, "skip to send event to view"

    const-string v8, "positionY"

    const-string v9, "positionX"

    const-string v10, "pageRank"

    const-string v13, "containerId"

    const-string v14, "itemId"

    const-string v15, "page is not exist"

    if-eqz v4, :cond_13

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lu4/e;

    invoke-virtual {v1}, Lu4/n;->f()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v11

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    iget v5, v0, Lu4/f;->u:I

    move-object/from16 v17, v3

    iget-object v3, v0, Lu4/p;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v0, v5, v3, v12}, Lu4/p;->f(ILcom/honeyspace/sdk/database/field/DisplayType;Ljava/util/ArrayList;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v3

    if-nez v3, :cond_f

    invoke-virtual {v0, v15}, Lu4/p;->k(Ljava/lang/String;)V

    const/4 v3, -0x2

    iput v3, v0, Lu4/p;->l:I

    goto/16 :goto_b

    :cond_f
    new-instance v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-interface {v11}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v19

    sget-object v20, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v48, v15

    iget-object v15, v4, Lu4/e;->e:Landroid/content/ComponentName;

    if-eqz v15, :cond_10

    invoke-virtual {v15}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v15

    goto :goto_a

    :cond_10
    const/4 v15, 0x0

    :goto_a
    move-object/from16 v23, v15

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    iget v15, v4, Lu4/e;->b:I

    move/from16 v37, v15

    iget v15, v4, Lu4/e;->c:I

    move/from16 v38, v15

    sget-object v39, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v40

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const v46, 0x7c3ffec

    const/16 v47, 0x0

    move-object/from16 v18, v5

    invoke-direct/range {v18 .. v47}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    invoke-interface {v11, v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v11

    iput v11, v0, Lu4/p;->o:I

    invoke-virtual/range {p0 .. p0}, Lu4/p;->i()Z

    move-result v11

    if-eqz v11, :cond_11

    invoke-virtual {v0, v7}, Lu4/p;->k(Ljava/lang/String;)V

    goto :goto_c

    :cond_11
    invoke-virtual {v1}, Lu4/n;->d()Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/ExternalMethodEventSource;->getEvent()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v7

    sget-object v11, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->WORKSPACE:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    sget-object v15, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->ADD_ITEM:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v5

    invoke-virtual {v0, v14, v5}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v5

    invoke-virtual {v0, v13, v5}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v3

    invoke-virtual {v0, v10, v3}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget v3, v4, Lu4/e;->b:I

    invoke-virtual {v0, v9, v3}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget v3, v4, Lu4/e;->c:I

    invoke-virtual {v0, v8, v3}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    const/4 v4, 0x1

    xor-int/2addr v3, v4

    if-eqz v3, :cond_12

    invoke-static {v12}, Lnm/m;->V0(Ljava/util/List;)[I

    move-result-object v3

    invoke-virtual {v0, v6, v3}, Landroid/os/BaseBundle;->putIntArray(Ljava/lang/String;[I)V

    :cond_12
    new-instance v3, Lcom/honeyspace/sdk/source/ExternalMethodEvent;

    invoke-direct {v3, v11, v15, v0}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;-><init>(Lcom/honeyspace/sdk/source/ExternalMethodTarget;Lcom/honeyspace/sdk/source/ExternalMethodActionType;Landroid/os/Bundle;)V

    invoke-interface {v7, v3}, Lkotlinx/coroutines/flow/MutableSharedFlow;->tryEmit(Ljava/lang/Object;)Z

    const/4 v11, 0x0

    move-object/from16 v0, p0

    move-object/from16 v3, v17

    const/4 v12, 0x1

    goto/16 :goto_9

    :cond_13
    :goto_b
    move-object/from16 v48, v15

    :goto_c
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_14
    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_16

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lu4/e;

    iget-boolean v5, v4, Lu4/e;->g:Z

    if-eqz v5, :cond_15

    iget v4, v4, Lu4/e;->a:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_15

    const/4 v4, 0x1

    goto :goto_e

    :cond_15
    const/4 v4, 0x0

    :goto_e
    if-eqz v4, :cond_14

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_16
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lu4/e;

    invoke-virtual {v1}, Lu4/n;->f()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v5, p0

    iget v11, v5, Lu4/f;->u:I

    iget-object v12, v5, Lu4/p;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v5, v11, v12, v4}, Lu4/p;->f(ILcom/honeyspace/sdk/database/field/DisplayType;Ljava/util/ArrayList;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v11

    if-nez v11, :cond_17

    move-object/from16 v12, v48

    invoke-virtual {v5, v12}, Lu4/p;->k(Ljava/lang/String;)V

    const/4 v15, -0x2

    iput v15, v5, Lu4/p;->l:I

    goto/16 :goto_11

    :cond_17
    move-object/from16 v12, v48

    new-instance v15, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v16, v15

    invoke-interface {v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v17

    sget-object v18, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    move-object/from16 v47, v0

    iget-object v0, v2, Lu4/e;->d:Ljava/lang/String;

    move-object/from16 v19, v0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    iget v0, v2, Lu4/e;->b:I

    move/from16 v35, v0

    iget v0, v2, Lu4/e;->c:I

    move/from16 v36, v0

    sget-object v37, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v38

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const v44, 0x7c3fff8

    const/16 v45, 0x0

    invoke-direct/range {v16 .. v45}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v0, v2, Lu4/e;->f:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/16 v33, 0x0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v21, v16

    check-cast v21, Landroid/content/ComponentName;

    move-object/from16 v48, v0

    new-instance v0, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v16, v0

    invoke-interface {v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v17

    sget-object v18, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-virtual/range {v21 .. v21}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v21

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    add-int/lit8 v49, v33, 0x1

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    sget-object v37, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v15}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v38

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const v44, 0x7ceffec

    const/16 v45, 0x0

    invoke-direct/range {v16 .. v45}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    invoke-interface {v3, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    move-object/from16 v0, v48

    move/from16 v33, v49

    goto :goto_10

    :cond_18
    invoke-interface {v3, v15}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-virtual {v15}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v0

    iput v0, v5, Lu4/p;->o:I

    invoke-virtual/range {p0 .. p0}, Lu4/p;->i()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-virtual {v5, v7}, Lu4/p;->k(Ljava/lang/String;)V

    goto :goto_11

    :cond_19
    invoke-virtual {v1}, Lu4/n;->d()Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/ExternalMethodEventSource;->getEvent()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    sget-object v3, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->WORKSPACE:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    move-object/from16 v16, v1

    sget-object v1, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->ADD_ITEM:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v15}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v15

    invoke-virtual {v5, v14, v15}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v15

    invoke-virtual {v5, v13, v15}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v11

    invoke-virtual {v5, v10, v11}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget v11, v2, Lu4/e;->b:I

    invoke-virtual {v5, v9, v11}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget v2, v2, Lu4/e;->c:I

    invoke-virtual {v5, v8, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v11, 0x1

    xor-int/2addr v2, v11

    if-eqz v2, :cond_1a

    invoke-static {v4}, Lnm/m;->V0(Ljava/util/List;)[I

    move-result-object v2

    invoke-virtual {v5, v6, v2}, Landroid/os/BaseBundle;->putIntArray(Ljava/lang/String;[I)V

    :cond_1a
    new-instance v2, Lcom/honeyspace/sdk/source/ExternalMethodEvent;

    invoke-direct {v2, v3, v1, v5}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;-><init>(Lcom/honeyspace/sdk/source/ExternalMethodTarget;Lcom/honeyspace/sdk/source/ExternalMethodActionType;Landroid/os/Bundle;)V

    invoke-interface {v0, v2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->tryEmit(Ljava/lang/Object;)Z

    move-object/from16 v48, v12

    move-object/from16 v1, v16

    move-object/from16 v0, v47

    goto/16 :goto_f

    :cond_1b
    :goto_11
    return-void
.end method
