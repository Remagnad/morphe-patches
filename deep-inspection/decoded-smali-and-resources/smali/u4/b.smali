.class public final Lu4/b;
.super Lu4/p;
.source "SourceFile"


# instance fields
.field public final s:Lu4/q;

.field public final t:Landroid/os/Bundle;

.field public u:Ljava/lang/String;

.field public v:I

.field public w:I

.field public x:I

.field public final y:Ljava/util/ArrayList;

.field public final z:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lu4/n;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "refsSupplier"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lu4/p;-><init>(Lu4/q;Landroid/os/Bundle;)V

    iput-object p1, p0, Lu4/b;->s:Lu4/q;

    iput-object p2, p0, Lu4/b;->t:Landroid/os/Bundle;

    const-string p1, ""

    iput-object p1, p0, Lu4/b;->u:Ljava/lang/String;

    const/16 p1, -0x3e7

    iput p1, p0, Lu4/b;->v:I

    const/4 p1, -0x1

    iput p1, p0, Lu4/b;->w:I

    iput p1, p0, Lu4/b;->x:I

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lu4/b;->y:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lu4/b;->z:Ljava/util/ArrayList;

    const-string p1, "add_shortcut"

    iput-object p1, p0, Lu4/p;->j:Ljava/lang/String;

    const/4 p1, 0x1

    iput p1, p0, Lu4/p;->n:I

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 16

    move-object/from16 v0, p0

    const/4 v1, -0x4

    iget-object v2, v0, Lu4/b;->t:Landroid/os/Bundle;

    if-nez v2, :cond_0

    return v1

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lu4/p;->j()Z

    move-result v3

    if-nez v3, :cond_1

    return v1

    :cond_1
    const-string v3, "label"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "param.getString(KEY_LABEL, \"\")"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v4, v0, Lu4/b;->u:Ljava/lang/String;

    const-string v4, "itemcount"

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    const/4 v6, 0x2

    if-ge v4, v6, :cond_2

    return v1

    :cond_2
    iget-object v7, v0, Lu4/b;->y:Ljava/util/ArrayList;

    const/4 v8, 0x1

    if-gt v8, v4, :cond_8

    move v9, v8

    :goto_0
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "folder_child"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v10

    if-nez v10, :cond_3

    return v1

    :cond_3
    sget-object v11, Lcom/honeyspace/sdk/database/field/ItemType;->Companion:Lcom/honeyspace/sdk/database/field/ItemType$Companion;

    sget-object v12, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v12

    const-string v13, "type"

    invoke-virtual {v10, v13, v12}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "child.getString(KEY_ITEM_TYPE, ItemType.APP.value)"

    invoke-static {v12, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11, v12}, Lcom/honeyspace/sdk/database/field/ItemType$Companion;->getType(Ljava/lang/String;)Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v11

    sget-object v12, Lu4/a;->a:[I

    invoke-virtual {v11}, Ljava/lang/Enum;->ordinal()I

    move-result v13

    aget v12, v12, v13

    const-string v13, " - "

    const-string v14, " "

    if-eq v12, v8, :cond_6

    if-eq v12, v6, :cond_4

    return v1

    :cond_4
    invoke-virtual {v10, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v15, "intent"

    invoke-virtual {v10, v15}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v6, "icon"

    const-class v8, Landroid/graphics/Bitmap;

    invoke-virtual {v10, v6, v8}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Bitmap;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ", "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lu4/p;->k(Ljava/lang/String;)V

    if-eqz v12, :cond_5

    if-eqz v15, :cond_5

    if-nez v6, :cond_7

    :cond_5
    return v1

    :cond_6
    const-string v6, "component"

    const-class v8, Landroid/content/ComponentName;

    invoke-virtual {v10, v6, v8}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/ComponentName;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lu4/p;->k(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Lu4/p;->a(Landroid/content/ComponentName;)I

    move-result v6

    if-eqz v6, :cond_7

    return v6

    :cond_7
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eq v9, v4, :cond_8

    add-int/lit8 v9, v9, 0x1

    const/4 v6, 0x2

    const/4 v8, 0x1

    goto/16 :goto_0

    :cond_8
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eq v4, v3, :cond_9

    return v1

    :cond_9
    const-string v3, "add_to_empty_position"

    invoke-virtual {v2, v3, v5}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_a

    const/4 v3, 0x1

    iput-boolean v3, v0, Lu4/p;->r:Z

    return v5

    :cond_a
    const-string v3, "page"

    const/16 v4, -0x3e7

    invoke-virtual {v2, v3, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lu4/b;->v:I

    if-ltz v3, :cond_11

    const/4 v6, 0x5

    if-le v3, v6, :cond_b

    goto :goto_2

    :cond_b
    const-string v3, "coordination_position"

    const-class v6, Landroid/graphics/Point;

    invoke-virtual {v2, v3, v6}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Point;

    iget v3, v0, Lu4/b;->v:I

    if-eq v3, v4, :cond_c

    if-eqz v2, :cond_c

    iget v3, v2, Landroid/graphics/Point;->x:I

    iput v3, v0, Lu4/b;->w:I

    iget v2, v2, Landroid/graphics/Point;->y:I

    iput v2, v0, Lu4/b;->x:I

    :cond_c
    iget v2, v0, Lu4/b;->w:I

    if-ltz v2, :cond_10

    iget v3, v0, Lu4/b;->x:I

    if-gez v3, :cond_d

    goto :goto_1

    :cond_d
    invoke-virtual/range {p0 .. p0}, Lu4/p;->g()I

    move-result v1

    if-ge v2, v1, :cond_e

    iget v1, v0, Lu4/b;->x:I

    invoke-virtual/range {p0 .. p0}, Lu4/p;->h()I

    move-result v2

    if-lt v1, v2, :cond_f

    :cond_e
    const-string v1, "request position exceed current grid. so add to empty position"

    invoke-virtual {v0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    const/4 v1, -0x1

    iput v1, v0, Lu4/b;->w:I

    iput v1, v0, Lu4/b;->x:I

    const/4 v1, 0x1

    iput-boolean v1, v0, Lu4/p;->r:Z

    :cond_f
    return v5

    :cond_10
    :goto_1
    const-string v2, "request position is not valid"

    invoke-virtual {v0, v2}, Lu4/p;->k(Ljava/lang/String;)V

    return v1

    :cond_11
    :goto_2
    const-string v2, "exceed page request."

    invoke-virtual {v0, v2}, Lu4/p;->k(Ljava/lang/String;)V

    return v1
.end method

.method public final l()V
    .locals 66

    move-object/from16 v0, p0

    iget-object v1, v0, Lu4/b;->s:Lu4/q;

    check-cast v1, Lu4/n;

    invoke-virtual {v1}, Lu4/n;->f()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget v4, v0, Lu4/b;->v:I

    iget-object v5, v0, Lu4/p;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v0, v4, v5, v3}, Lu4/p;->f(ILcom/honeyspace/sdk/database/field/DisplayType;Ljava/util/ArrayList;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v4

    if-nez v4, :cond_0

    const-string v1, "page is not exist"

    invoke-virtual {v0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    const/4 v1, -0x2

    iput v1, v0, Lu4/p;->l:I

    return-void

    :cond_0
    new-instance v9, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object v5, v9

    invoke-interface {v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v6

    sget-object v7, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    iget-object v8, v0, Lu4/b;->u:Ljava/lang/String;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    iget v10, v0, Lu4/b;->w:I

    move/from16 v24, v10

    iget v10, v0, Lu4/b;->x:I

    move/from16 v25, v10

    sget-object v26, Lcom/honeyspace/sdk/database/field/ContainerType;->ITEM_GROUP:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v27

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const v33, 0x7c3fff8

    const/16 v34, 0x0

    const/4 v10, 0x0

    move-object/from16 v35, v9

    move-object v9, v10

    const/4 v10, 0x0

    invoke-direct/range {v5 .. v34}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    iget-object v5, v0, Lu4/b;->y:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    :goto_0
    move/from16 v53, v6

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    iget-object v7, v0, Lu4/b;->z:Ljava/util/ArrayList;

    const/4 v8, 0x1

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/os/Bundle;

    sget-object v9, Lcom/honeyspace/sdk/database/field/ItemType;->Companion:Lcom/honeyspace/sdk/database/field/ItemType$Companion;

    sget-object v10, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v10

    const-string v11, "type"

    invoke-virtual {v6, v11, v10}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "it.getString(KEY_ITEM_TYPE, ItemType.APP.value)"

    invoke-static {v10, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9, v10}, Lcom/honeyspace/sdk/database/field/ItemType$Companion;->getType(Ljava/lang/String;)Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v38

    sget-object v9, Lu4/a;->a:[I

    invoke-virtual/range {v38 .. v38}, Ljava/lang/Enum;->ordinal()I

    move-result v10

    aget v9, v9, v10

    const/4 v10, 0x0

    if-eq v9, v8, :cond_2

    const/4 v8, 0x2

    if-eq v9, v8, :cond_1

    goto :goto_1

    :cond_1
    const-string v8, "label"

    invoke-virtual {v6, v8}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "intent"

    invoke-virtual {v6, v9}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v11, "icon"

    const-class v12, Landroid/graphics/Bitmap;

    invoke-virtual {v6, v11, v12}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Bitmap;

    move-object/from16 v43, v6

    move-object/from16 v39, v8

    move-object/from16 v40, v9

    move-object v6, v10

    goto :goto_2

    :cond_2
    const-string v8, "component"

    const-class v9, Landroid/content/ComponentName;

    invoke-virtual {v6, v8, v9}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/ComponentName;

    move-object/from16 v39, v10

    move-object/from16 v40, v39

    move-object/from16 v43, v40

    :goto_2
    invoke-interface {v2}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v37

    if-eqz v6, :cond_3

    invoke-virtual {v6}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v41, v6

    goto :goto_3

    :cond_3
    move-object/from16 v41, v10

    :goto_3
    add-int/lit8 v6, v53, 0x1

    sget-object v57, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    invoke-virtual/range {v35 .. v35}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v58

    new-instance v8, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v36, v8

    const/16 v42, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    const/16 v52, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x0

    const/16 v56, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x0

    const v64, 0x7ceffa0

    const/16 v65, 0x0

    invoke-direct/range {v36 .. v65}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;IILkotlin/jvm/internal/f;)V

    invoke-interface {v2, v8}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-virtual {v8}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_4
    move-object/from16 v6, v35

    invoke-interface {v2, v6}, Lcom/honeyspace/sdk/database/HoneyDataSource;->insertItem(Lcom/honeyspace/sdk/database/entity/ItemData;)V

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v2

    iput v2, v0, Lu4/p;->o:I

    invoke-static {v7}, Lnm/m;->V0(Ljava/util/List;)[I

    move-result-object v2

    iget-object v5, v0, Lu4/p;->p:Landroid/os/Bundle;

    const-string v7, "folder_child_id"

    invoke-virtual {v5, v7, v2}, Landroid/os/BaseBundle;->putIntArray(Ljava/lang/String;[I)V

    invoke-virtual/range {p0 .. p0}, Lu4/p;->i()Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v1, "skip to send event to view"

    invoke-virtual {v0, v1}, Lu4/p;->k(Ljava/lang/String;)V

    return-void

    :cond_5
    invoke-virtual {v1}, Lu4/n;->d()Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/ExternalMethodEventSource;->getEvent()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/source/ExternalMethodTarget;->WORKSPACE:Lcom/honeyspace/sdk/source/ExternalMethodTarget;

    sget-object v5, Lcom/honeyspace/sdk/source/ExternalMethodActionType;->ADD_ITEM:Lcom/honeyspace/sdk/source/ExternalMethodActionType;

    new-instance v7, Landroid/os/Bundle;

    invoke-direct {v7}, Landroid/os/Bundle;-><init>()V

    const-string v9, "itemId"

    invoke-virtual {v6}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result v6

    invoke-virtual {v7, v9, v6}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v6, "containerId"

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v9

    invoke-virtual {v7, v6, v9}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v6, "pageRank"

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v4

    invoke-virtual {v7, v6, v4}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v4, "positionX"

    iget v6, v0, Lu4/b;->w:I

    invoke-virtual {v7, v4, v6}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v4, "positionY"

    iget v0, v0, Lu4/b;->x:I

    invoke-virtual {v7, v4, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v8

    if-eqz v0, :cond_6

    invoke-static {v3}, Lnm/m;->V0(Ljava/util/List;)[I

    move-result-object v0

    const-string v3, "addedPage"

    invoke-virtual {v7, v3, v0}, Landroid/os/BaseBundle;->putIntArray(Ljava/lang/String;[I)V

    :cond_6
    new-instance v0, Lcom/honeyspace/sdk/source/ExternalMethodEvent;

    invoke-direct {v0, v2, v5, v7}, Lcom/honeyspace/sdk/source/ExternalMethodEvent;-><init>(Lcom/honeyspace/sdk/source/ExternalMethodTarget;Lcom/honeyspace/sdk/source/ExternalMethodActionType;Landroid/os/Bundle;)V

    invoke-interface {v1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->tryEmit(Ljava/lang/Object;)Z

    return-void
.end method
