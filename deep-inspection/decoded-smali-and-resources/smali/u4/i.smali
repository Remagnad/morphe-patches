.class public final Lu4/i;
.super Lu4/p;
.source "SourceFile"


# instance fields
.field public A:Ljava/lang/String;

.field public B:Landroid/graphics/Bitmap;

.field public C:I

.field public D:I

.field public final s:Lu4/q;

.field public final t:Landroid/os/Bundle;

.field public u:I

.field public v:I

.field public w:I

.field public x:Lcom/honeyspace/sdk/database/field/ItemType;

.field public y:Landroid/content/ComponentName;

.field public z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lu4/n;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "refsSupplier"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lu4/p;-><init>(Lu4/q;Landroid/os/Bundle;)V

    iput-object p1, p0, Lu4/i;->s:Lu4/q;

    iput-object p2, p0, Lu4/i;->t:Landroid/os/Bundle;

    const/16 p1, -0x3e7

    iput p1, p0, Lu4/i;->u:I

    const/4 p1, -0x1

    iput p1, p0, Lu4/i;->v:I

    iput p1, p0, Lu4/i;->w:I

    sget-object p2, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    iput-object p2, p0, Lu4/i;->x:Lcom/honeyspace/sdk/database/field/ItemType;

    iput p1, p0, Lu4/i;->C:I

    iput p1, p0, Lu4/i;->D:I

    const-string p1, "add_shortcut"

    iput-object p1, p0, Lu4/p;->j:Ljava/lang/String;

    const/4 p1, 0x1

    iput p1, p0, Lu4/p;->n:I

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 9

    const/4 v0, -0x4

    iget-object v1, p0, Lu4/i;->t:Landroid/os/Bundle;

    if-nez v1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Lu4/p;->j()Z

    move-result v2

    if-nez v2, :cond_1

    return v0

    :cond_1
    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->Companion:Lcom/honeyspace/sdk/database/field/ItemType$Companion;

    sget-object v3, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v3

    const-string v4, "type"

    invoke-virtual {v1, v4, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "param.getString(KEY_ITEM_TYPE, ItemType.APP.value)"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lcom/honeyspace/sdk/database/field/ItemType$Companion;->getType(Ljava/lang/String;)Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v2

    iput-object v2, p0, Lu4/i;->x:Lcom/honeyspace/sdk/database/field/ItemType;

    sget-object v3, Lu4/h;->a:[I

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v2, v3, v2

    const-string v3, " - "

    const/4 v4, 0x1

    if-eq v2, v4, :cond_4

    const/4 v5, 0x2

    if-eq v2, v5, :cond_2

    goto/16 :goto_0

    :cond_2
    const-string v2, "label"

    invoke-virtual {v1, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lu4/i;->z:Ljava/lang/String;

    const-string v2, "intent"

    invoke-virtual {v1, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lu4/i;->A:Ljava/lang/String;

    const-string v2, "icon"

    const-class v5, Landroid/graphics/Bitmap;

    invoke-virtual {v1, v2, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    iput-object v2, p0, Lu4/i;->B:Landroid/graphics/Bitmap;

    iget-object v5, p0, Lu4/i;->x:Lcom/honeyspace/sdk/database/field/ItemType;

    iget-object v6, p0, Lu4/i;->z:Ljava/lang/String;

    iget-object v7, p0, Lu4/i;->A:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lu4/p;->k(Ljava/lang/String;)V

    iget-object v2, p0, Lu4/i;->z:Ljava/lang/String;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lu4/i;->A:Ljava/lang/String;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lu4/i;->B:Landroid/graphics/Bitmap;

    if-nez v2, :cond_5

    :cond_3
    return v0

    :cond_4
    const-string v2, "component"

    const-class v5, Landroid/content/ComponentName;

    invoke-virtual {v1, v2, v5}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ComponentName;

    iput-object v2, p0, Lu4/i;->y:Landroid/content/ComponentName;

    iget-object v5, p0, Lu4/i;->x:Lcom/honeyspace/sdk/database/field/ItemType;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lu4/p;->k(Ljava/lang/String;)V

    iget-object v2, p0, Lu4/i;->y:Landroid/content/ComponentName;

    invoke-virtual {p0, v2}, Lu4/p;->a(Landroid/content/ComponentName;)I

    move-result v2

    if-eqz v2, :cond_5

    return v2

    :cond_5
    :goto_0
    const-string v2, "replace_id"

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lu4/i;->D:I

    const-string v2, "target_folder_id"

    invoke-virtual {v1, v2, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lu4/i;->C:I

    iget v2, p0, Lu4/i;->D:I

    iget-object v5, p0, Lu4/i;->s:Lu4/q;

    const/4 v6, -0x3

    if-eq v2, v3, :cond_9

    move-object v2, v5

    check-cast v2, Lu4/n;

    invoke-virtual {v2}, Lu4/n;->f()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v2

    iget v7, p0, Lu4/i;->D:I

    invoke-interface {v2, v7}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v2

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerType()Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v7

    sget-object v8, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    if-ne v7, v8, :cond_7

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result v2

    iget v7, p0, Lu4/i;->C:I

    if-eq v2, v7, :cond_6

    goto :goto_1

    :cond_6
    sget-object v2, Lmm/n;->a:Lmm/n;

    goto :goto_2

    :cond_7
    :goto_1
    iget v0, p0, Lu4/i;->D:I

    iget v1, p0, Lu4/i;->C:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "replace item is not folder child "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lu4/p;->k(Ljava/lang/String;)V

    return v6

    :cond_8
    const/4 v2, 0x0

    :goto_2
    if-nez v2, :cond_9

    return v6

    :cond_9
    iget v2, p0, Lu4/i;->C:I

    const/4 v7, 0x0

    if-eq v2, v3, :cond_b

    check-cast v5, Lu4/n;

    invoke-virtual {v5}, Lu4/n;->f()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v0

    iget v1, p0, Lu4/i;->C:I

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v0, v1, :cond_a

    return v7

    :cond_a
    iget v0, p0, Lu4/i;->C:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "target folder not found "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lu4/p;->k(Ljava/lang/String;)V

    return v6

    :cond_b
    const-string v2, "add_to_last_position"

    invoke-virtual {v1, v2, v7}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_c

    iput-boolean v4, p0, Lu4/p;->q:Z

    return v7

    :cond_c
    const-string v2, "add_to_empty_position"

    invoke-virtual {v1, v2, v7}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_d

    iput-boolean v4, p0, Lu4/p;->r:Z

    return v7

    :cond_d
    const-string v2, "page"

    const/16 v5, -0x3e7

    invoke-virtual {v1, v2, v5}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lu4/i;->u:I

    if-ltz v2, :cond_14

    const/4 v6, 0x5

    if-le v2, v6, :cond_e

    goto :goto_4

    :cond_e
    const-string v2, "coordination_position"

    const-class v6, Landroid/graphics/Point;

    invoke-virtual {v1, v2, v6}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Point;

    iget v2, p0, Lu4/i;->u:I

    if-eq v2, v5, :cond_f

    if-eqz v1, :cond_f

    iget v2, v1, Landroid/graphics/Point;->x:I

    iput v2, p0, Lu4/i;->v:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    iput v1, p0, Lu4/i;->w:I

    :cond_f
    iget v1, p0, Lu4/i;->v:I

    if-ltz v1, :cond_13

    iget v2, p0, Lu4/i;->w:I

    if-gez v2, :cond_10

    goto :goto_3

    :cond_10
    invoke-virtual {p0}, Lu4/p;->g()I

    move-result v0

    if-ge v1, v0, :cond_11

    iget v0, p0, Lu4/i;->w:I

    invoke-virtual {p0}, Lu4/p;->h()I

    move-result v1

    if-lt v0, v1, :cond_12

    :cond_11
    const-string v0, "request position exceed current grid. so add to empty position"

    invoke-virtual {p0, v0}, Lu4/p;->k(Ljava/lang/String;)V

    iput v3, p0, Lu4/i;->v:I

    iput v3, p0, Lu4/i;->w:I

    iput-boolean v4, p0, Lu4/p;->r:Z

    :cond_12
    iget p0, p0, Lu4/p;->l:I

    return p0

    :cond_13
    :goto_3
    const-string v1, "request position is not valid"

    invoke-virtual {p0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    return v0

    :cond_14
    :goto_4
    const-string v1, "exceed page request."

    invoke-virtual {p0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    return v0
.end method

.method public final c()Landroid/os/Bundle;
    .locals 0

    invoke-super {p0}, Lu4/p;->c()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public final get()Ljava/lang/Object;
    .locals 0

    invoke-super {p0}, Lu4/p;->c()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public final l()V
    .locals 40

    move-object/from16 v0, p0

    iget-object v1, v0, Lu4/i;->s:Lu4/q;

    check-cast v1, Lu4/n;

    invoke-virtual {v1}, Lu4/n;->f()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v2

    iget v3, v0, Lu4/i;->C:I

    const/4 v4, 0x1

    const/4 v5, -0x1

    if-eq v3, v5, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x0

    if-eqz v3, :cond_1

    move-object v8, v7

    goto :goto_1

    :cond_1
    iget v8, v0, Lu4/i;->u:I

    iget-object v9, v0, Lu4/p;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v0, v8, v9, v6}, Lu4/p;->f(ILcom/honeyspace/sdk/database/field/DisplayType;Ljava/util/ArrayList;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v8

    :goto_1
    if-nez v3, :cond_2

    if-nez v8, :cond_2

    const-string v1, "page is not exist"

    invoke-virtual {v0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    const/4 v1, -0x2

    iput v1, v0, Lu4/p;->l:I

    return-void

    :cond_2
    if-eqz v3, :cond_3

    sget-object v9, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    goto :goto_2

    :cond_3
    sget-object v9, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    :goto_2
    move-object/from16 v31, v9

    if-eqz v3, :cond_4

    iget v9, v0, Lu4/i;->C:I

    goto :goto_3

    :cond_4
    if-eqz v8, :cond_5

    invoke-virtual {v8}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v9

    goto :goto_3

    :cond_5
    move v9, v5

    :goto_3
    invoke-interface {v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v11

    iget-object v12, v0, Lu4/i;->x:Lcom/honeyspace/sdk/database/field/ItemType;

    iget-object v10, v0, Lu4/i;->y:Landroid/content/ComponentName;

    if-eqz v10, :cond_6

    invoke-virtual {v10}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v7

    :cond_6
    move-object v15, v7

    iget-object v13, v0, Lu4/i;->z:Ljava/lang/String;

    iget-object v14, v0, Lu4/i;->A:Ljava/lang/String;

    iget-object v7, v0, Lu4/i;->B:Landroid/graphics/Bitmap;

    move-object/from16 v17, v7

    iget v7, v0, Lu4/i;->v:I

    move/from16 v29, v7

    iget v7, v0, Lu4/i;->w:I

    move/from16 v30, v7

    new-instance v7, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v10, v7

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const v38, 0x7c3ffa0

    const/16 v39, 0x0

    move/from16 v32, v9

    invoke-direct/range {v10 .. v39}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    invoke-interface {v2, v7}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v10

    iput v10, v0, Lu4/p;->o:I

    invoke-virtual/range {p0 .. p0}, Lu4/p;->i()Z

    move-result v10

    if-eqz v10, :cond_8

    const-string v1, "skip to send event to view"

    invoke-virtual {v0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    if-eqz v3, :cond_7

    iget v0, v0, Lu4/i;->D:I

    if-eq v0, v5, :cond_7

    invoke-interface {v2, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getRank()I

    move-result v1

    invoke-virtual {v7, v1}, Lcom/honeyspace/sdk/database/entity/ItemData;->setRank(I)V

    invoke-interface {v2, v7}, Lcom/honeyspace/sdk/database/HoneyDataSource;->updateItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    const-string v1, "external method - replace without view event"

    invoke-interface {v2, v0, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    :cond_7
    return-void

    :cond_8
    invoke-virtual {v1}, Lu4/n;->d()Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/ExternalMethodEventSource;->getEvent()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v1

    if-eqz v3, :cond_9

    sget-object v2, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->FOLDER:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    goto :goto_4

    :cond_9
    sget-object v2, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->WORKSPACE:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    :goto_4
    if-eqz v3, :cond_a

    iget v3, v0, Lu4/i;->D:I

    if-eq v3, v5, :cond_a

    sget-object v3, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->REPLACE_ITEM:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    goto :goto_5

    :cond_a
    sget-object v3, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->ADD_ITEM:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    :goto_5
    new-instance v10, Landroid/os/Bundle;

    invoke-direct {v10}, Landroid/os/Bundle;-><init>()V

    const-string v11, "itemId"

    invoke-virtual {v7}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v7

    invoke-virtual {v10, v11, v7}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v7, "containerId"

    invoke-virtual {v10, v7, v9}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    if-eqz v8, :cond_b

    invoke-virtual {v8}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v5

    :cond_b
    const-string v7, "pageRank"

    invoke-virtual {v10, v7, v5}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v5, "positionX"

    iget v7, v0, Lu4/i;->v:I

    invoke-virtual {v10, v5, v7}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v5, "positionY"

    iget v7, v0, Lu4/i;->w:I

    invoke-virtual {v10, v5, v7}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v5, "folderId"

    iget v7, v0, Lu4/i;->C:I

    invoke-virtual {v10, v5, v7}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v5, "replaceId"

    iget v0, v0, Lu4/i;->D:I

    invoke-virtual {v10, v5, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v4

    if-eqz v0, :cond_c

    invoke-static {v6}, Lnm/m;->V0(Ljava/util/List;)[I

    move-result-object v0

    const-string v4, "addedPage"

    invoke-virtual {v10, v4, v0}, Landroid/os/BaseBundle;->putIntArray(Ljava/lang/String;[I)V

    :cond_c
    new-instance v0, Lcom/honeyspace/sdk/source/ExternalMethodEvent;

    invoke-direct {v0, v2, v3, v10}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;-><init>(Lcom/honeyspace/sdk/source/ExternalMethodTarget;Lcom/honeyspace/sdk/source/ExternalMethodActionType;Landroid/os/Bundle;)V

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->tryEmit(Ljava/lang/Object;)Z

    return-void
.end method
